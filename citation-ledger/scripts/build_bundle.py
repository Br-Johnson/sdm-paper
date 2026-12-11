#!/usr/bin/env python3
"""Check the citation ledger against the manuscript and its sources, then build the OKF bundle.

Run from anywhere, with Python 3.9 or later and no packages:

    python3 citation-ledger/scripts/build_bundle.py [--commons PATH] [--python PATH] [--no-tools] [--date YYYY-MM-DD]

It reads, in citation-ledger/: claims.csv and evidence.csv (main-text claims and their source
passages), appendix-claims.csv (Table 1 and appendix claims, checked against the pages they
link), references.csv and reference-check.json (registry results). From the manuscript it reads
index.qmd, appendices/*.qmd, supplements/*.qmd and references.bib, and never writes them.

Checks, printed to the terminal:
  1. every manuscript quote still occurs in index.qmd, appendices/*.qmd or supplements/*.qmd;
  2. every citation key in claims.csv and evidence.csv is in references.bib;
  3. if citation-ledger/private/ exists (it is git-ignored), every quoted source passage occurs
     in the cached source text;
  4. counts of claims by verdict.

Then it writes okf/: index.md, log.md (only if absent), concepts/<card>.md (one card per
manuscript section) and ledger.json (one row per source and card). With a checkout of
salmon-knowledge-commons (default: a sibling folder) and uv, it runs that checkout's
ledger_table.py (writes each card's "## Citation ledger" table), okf-check.py with the commons
schema, and ledger_check.py --from-card. Exit status 1 if check 1 or 2 fails or okf-check fails.
"""
import argparse
import csv
import json
import re
import subprocess
import sys
import tempfile
import unicodedata
from collections import Counter, OrderedDict, defaultdict
from pathlib import Path

LEDGER = Path(__file__).resolve().parent.parent
REPO = LEDGER.parent
OKF = LEDGER / "okf"
PRIVATE = LEDGER / "private"

CARDS = OrderedDict([
    ("introduction", ("Introduction", "the Introduction of index.qmd")),
    ("case-study", ("Case study", "the case study in index.qmd (\"Case Study: Updating a Sockeye Salmon Productivity Synthesis\", its three challenges and its lessons)")),
    ("data-stewardship-challenge", ("The data stewardship challenge", "\"The Data Stewardship Challenge\" in index.qmd (fragmented data landscapes and lack of institutional support)")),
    ("consequences", ("Consequences of poor data stewardship", "\"Consequences of Poor Data Stewardship\" in index.qmd")),
    ("coordinated-data-stewardship", ("Coordinated data stewardship", "\"Coordinated Data Stewardship\" in index.qmd (framework for action, the role of salmon data stewards and Box 1)")),
    ("discussion", ("Discussion", "the Discussion of index.qmd")),
    ("table-1", ("Table 1", "Table 1 of index.qmd (the best practices), checked against the pages it links")),
    ("supplement-s1", ("Supplement S1", "Supplement S1, the real-world examples (supplements/supplement-s1-real-world-examples.qmd; Appendix 1 before commit 724618e), checked against the pages it links")),
    ("appendix", ("Appendix", "the Appendix, the training road map (appendices/appendix-2-training-roadmap.qmd; Appendix 2 before commit 724618e), checked against the pages it links")),
    ("supplement-s2", ("Supplement S2", "Supplement S2, the getting-started checklist (supplements/supplement-s2-getting-started-checklist.qmd; Appendix 3 before commit 724618e)")),
])

SECTION_CARD = {
    "Introduction": "introduction",
    "Case Study": "case-study", "Challenge 1": "case-study", "Challenge 2": "case-study",
    "Challenge 3": "case-study", "Lessons": "case-study",
    "Fragmented Data Landscapes": "data-stewardship-challenge",
    "Lack of Institutional Support": "data-stewardship-challenge",
    "Consequences of Poor Data Stewardship": "consequences",
    "Coordinated Data Stewardship": "coordinated-data-stewardship",
    "Framework for Action": "coordinated-data-stewardship",
    "The Role of Salmon Data Stewards": "coordinated-data-stewardship",
    "The Role of Data Stewards": "coordinated-data-stewardship",
    "Box 1": "coordinated-data-stewardship",
    "Discussion": "discussion",
    "Code Availability": "discussion",
}

GAP_NOTE = ("This card records how one manuscript's claims were checked against their sources. "
            "It is a record about a paper, not a domain concept, so no ontology term applies "
            "and none should be minted.")


# ------------------------------------------------------------------ text helpers

CHARMAP = {"‘": "'", "’": "'", "“": '"', "”": '"', "–": "-", "—": "-",
           "−": "-", " ": " ", "­": "", "…": "..."}


def norm(text):
    """Lower case, one space, plain quotes and dashes, line-end hyphenation joined."""
    t = unicodedata.normalize("NFKC", str(text or ""))
    for a, b in CHARMAP.items():
        t = t.replace(a, b)
    t = re.sub(r"(\w)-\s*\n\s*(\w)", r"\1\2", t)
    t = t.replace("---", "-").replace("--", "-")
    return re.sub(r"\s+", " ", t).strip().lower()


def alnum(text):
    return re.sub(r"[^a-z0-9]", "", norm(text))


def flatten_md(text):
    """Manuscript text with grid-table cells joined per column, links reduced to their text,
    and emphasis marks, escapes and citations' brackets left in place or removed."""
    out, cols = [], None
    for line in text.split("\n"):
        s = line.rstrip()
        if re.match(r"^\s*\+[-=:+]+\+\s*$", s):
            if cols:
                out.extend(cols)
            cols = None
            continue
        st = s.strip()
        if st.startswith("|") and st.endswith("|") and len(st) > 1:
            cells = st[1:-1].split("|")
            if cols is None or len(cols) != len(cells):
                if cols:
                    out.extend(cols)
                cols = [""] * len(cells)
            for i, c in enumerate(cells):
                cols[i] += " " + c.strip()
            continue
        if cols:
            out.extend(cols)
            cols = None
        out.append(s)
    if cols:
        out.extend(cols)
    t = "\n".join(out)
    t = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", t)
    return t.replace("**", "").replace("*", "").replace("\\", "")


def strip_citations(text):
    return re.sub(r"\s*\[[^\]]*@[^\]]*\]", "", text)


def slug(text):
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", str(text).lower())).strip("-")


def q(text):
    """A YAML double-quoted scalar."""
    return json.dumps(str(text), ensure_ascii=False)


def inline(text):
    """Text safe inside a Markdown list item and inside double quotes."""
    t = re.sub(r"\s+", " ", str(text or "")).strip().replace("---", "\u2014")
    return t.replace('"', "'").replace("[^", "[ ^")


def verdict_class(v):
    v = str(v or "").split(":")[0].strip().lower()
    return re.sub(r"\s*\(.*\)$", "", v) or "not checked"


# ------------------------------------------------------------------ inputs

def read_csv(name):
    with (LEDGER / name).open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def parse_bib(text):
    entries = {}
    for m in re.finditer(r"@(\w+)\s*\{\s*([^,\s]+)\s*,", text):
        typ, key = m.group(1).lower(), m.group(2)
        if typ in ("comment", "string", "preamble"):
            continue
        i, depth, j = m.end(), 1, m.end()
        while j < len(text) and depth:
            depth += {"{": 1, "}": -1}.get(text[j], 0)
            j += 1
        entries[key] = parse_fields(text[i:j - 1], typ)
    return entries


def parse_fields(body, typ):
    fields, raw, i, n = {"type": typ}, {}, 0, len(body)
    head = re.compile(r"\s*,?\s*([A-Za-z][\w-]*)\s*=\s*")
    while i < n:
        m = head.match(body, i)
        if not m:
            break
        name, i = m.group(1).lower(), m.end()
        if i < n and body[i] == "{":
            depth, j = 0, i
            while j < n:
                depth += {"{": 1, "}": -1}.get(body[j], 0)
                if depth == 0:
                    break
                j += 1
            val, i = body[i + 1:j], j + 1
        elif i < n and body[i] == '"':
            j = body.index('"', i + 1)
            val, i = body[i + 1:j], j + 1
        else:
            m2 = re.compile(r"[^,]*").match(body, i)
            val, i = m2.group(0).strip(), m2.end()
        raw[name] = val
        clean_val = re.sub(r"\s+", " ", val.replace("{", "").replace("}", "")).strip()
        if name not in ("url", "doi", "file"):
            clean_val = (clean_val.replace("---", "\u2014").replace("--", "\u2013")
                         .replace("``", "\u201c").replace("''", "\u201d"))
        fields[name] = clean_val
    fields["_raw"] = raw
    return fields


def short_author(entry):
    raw = entry["_raw"].get("author") or entry["_raw"].get("editor") or ""
    names = [x.strip() for x in re.split(r"\s+and\s+", raw.strip()) if x.strip()]
    fams = []
    for nm in names:
        if nm.startswith("{") and nm.endswith("}"):
            fams.append(nm.strip("{}"))
        elif "," in nm:
            fams.append(nm.split(",")[0].replace("{", "").replace("}", "").strip())
        else:
            fams.append(nm.replace("{", "").replace("}", "").split()[-1])
    fams = [f.title() if f.isupper() and len(f) > 3 else f for f in fams]
    if not fams:
        return ""
    if len(fams) == 1:
        return fams[0]
    if len(fams) == 2:
        return f"{fams[0]} and {fams[1]}"
    return f"{fams[0]} et al."


def year_of(entry):
    for k in ("year", "date"):
        v = entry.get(k, "")
        m = re.match(r"^(\d{4}(?:-\d{2}(?:-\d{2})?)?)", v)
        if m:
            return m.group(1)
    return ""


def bib_source(key, entry, ref):
    doi = (ref.get("doi") or entry.get("doi") or "").strip()
    url = (entry.get("url") or "").strip()
    resource = f"https://doi.org/{doi}" if doi else url or f"scope: {entry['type']}, {entry.get('title', key)}"
    src = {"id": slug(key), "resource": resource, "title": entry.get("title") or key}
    au = short_author(entry)
    if au:
        src["author"] = au
    yr = year_of(entry)
    if yr:
        src["published"] = yr
    return src


def source_texts(key):
    names = {"ward_surveyjoin_2025": ["ward_peerj_2025"]}.get(key, []) + [key]
    files = []
    for nm in names:
        files += sorted(p for p in (PRIVATE / "src").glob(f"{nm}*")
                        if p.suffix in (".txt", ".Rmd", ".csv", ".md"))
        files += sorted((PRIVATE / "meta" / "openalex").glob(f"{nm}.abstract.txt"))
        files += sorted((PRIVATE / "meta" / "openalex").glob(f"{nm}.json"))
    return files


def columns(raw):
    """Text of a two-column PDF page read column by column: each line is cut at its first
    run of four or more spaces after some text, and the left parts come before the right."""
    pages = []
    for page in raw.split("\f"):
        left, right = [], []
        for line in page.split("\n"):
            m = re.match(r"^(\s*\S.*?\S)\s{4,}(\S.*)$", line)
            if m:
                left.append(m.group(1))
                right.append(m.group(2))
            else:
                left.append(line)
        pages.append("\n".join(left) + "\n" + "\n".join(right))
    return "\n".join(pages)


def appendix_text_map():
    log = PRIVATE / "pages" / "appendix" / "_fetch_log.tsv"
    out = {}
    if not log.exists():
        return out
    with log.open(newline="", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            p = PRIVATE / "pages" / "appendix" / "text" / f"{r['key']}.txt"
            if p.exists():
                for u in (r.get("url"), r.get("final_url")):
                    if u:
                        out.setdefault(u.strip(), []).append(p)
    return out


def passage_status(passage, files, cache, split_semicolons=False):
    """'exact', 'loose' (letters and digits only, or read column by column), 'miss', or 'no text'."""
    if not files:
        return "no text"
    texts = []
    for p in files:
        if p not in cache:
            raw = p.read_text(encoding="utf-8", errors="replace")
            raw = re.sub(r"\[(?:https?:|\.{0,2}/)[^\]\s]*\]", "", raw)   # link targets kept by the page-to-text step
            cache[p] = (norm(raw), alnum(raw) + "|" + alnum(columns(raw)))
        texts.append(cache[p])
    sep = r"\s*(?:\.\.\.|…|;)\s*" if split_semicolons else r"\s*(?:\.\.\.|…)\s*"
    parts = [x for x in re.split(sep, passage) if len(x.strip()) > 3]
    worst = "exact"
    for part in parts:
        n, a = norm(part), alnum(part)
        if any(n in t for t, _ in texts):
            continue
        if a and any(a in t for _, t in texts):
            worst = "loose" if worst == "exact" else worst
            continue
        return "miss"
    return worst


# ------------------------------------------------------------------ model

def page_link(row):
    """(URL, role) for an appendix row: the URL it links, or for a page the text only names,
    the URL that was checked instead."""
    raw = row["url"].strip()
    m = re.match(r"^(https?://\S+?)[.,;]?(?:\s|$)", raw)
    if m and "(" not in raw:
        return m.group(1), "linked"
    if m or raw:
        return (row["final_url"].strip() or (m.group(1) if m else "")), "named"
    return "", ""


def page_passage(row):
    """An appendix row's quoted passage, or '' when the field records a blocked page ('n/a ...')."""
    p = row["passage_quote"].strip()
    return "" if re.match(r"^n/a\b", p, re.I) else p


class Claim:
    def __init__(self, cid, card, location, quote, claim, verdict, note):
        self.id, self.card, self.location = cid, card, location
        self.quote, self.claim, self.verdict, self.note = quote, claim, verdict, note
        self.vclass = verdict_class(verdict)
        self.cites = []      # (source id, role, passage, locator)


def card_for(section):
    if section in SECTION_CARD:
        return SECTION_CARD[section]
    if section.startswith("Table 1"):
        return "table-1"
    m = re.match(r"Supplement S(\d)", section)
    if m:
        return f"supplement-s{m.group(1)}"
    if re.match(r"Appendix\b(?! \d)", section):
        return "appendix"
    sys.exit(f"error: no card for section {section!r}; add it to SECTION_CARD")


def url_id(url, taken):
    u = re.sub(r"^https?://(www\.)?", "", url.strip())
    base = slug(u)[:48].strip("-") or "page"
    sid, k = base, 2
    while sid in taken and taken[sid] != url:
        sid, k = f"{base}-{k}", k + 1
    taken[sid] = url
    return sid


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--commons", default=str(REPO.parent / "salmon-knowledge-commons"))
    ap.add_argument("--no-tools", action="store_true", help="skip the commons tools")
    ap.add_argument("--python", help="a Python with pyyaml and jsonschema for the commons tools (default: uv run)")
    ap.add_argument("--date", help="date of the checks (default: reference-check.json checked_on)")
    args = ap.parse_args()

    refcheck = json.loads((LEDGER / "reference-check.json").read_text(encoding="utf-8"))
    date = args.date or refcheck["checked_on"]
    actor = f"claude-code/{date}"
    refs = {e["key"]: e for e in refcheck["entries"]}
    refcsv = {r["key"]: r for r in read_csv("references.csv")}
    bib = parse_bib((REPO / "references.bib").read_text(encoding="utf-8"))
    claims_rows, evidence_rows, appendix_rows = read_csv("claims.csv"), read_csv("evidence.csv"), read_csv("appendix-claims.csv")
    failed = False

    # 1. manuscript anchors
    ms_files = [REPO / "index.qmd"] + sorted((REPO / "appendices").glob("*.qmd")) + sorted((REPO / "supplements").glob("*.qmd"))
    flat = "\n".join(flatten_md(p.read_text(encoding="utf-8")) for p in ms_files)
    hay = (norm(flat), norm(strip_citations(flat)))
    hay_alnum = alnum(strip_citations(flat))
    anchors = Counter()
    misses = []
    for cid, quote in [(r["id"], r["manuscript_quote"]) for r in claims_rows] + \
                      [(r["id"], r["manuscript_text"]) for r in appendix_rows]:
        n = norm(re.sub(r"\s*(?:\.\.\.|…)\s*$", "", quote))
        parts = [x for x in re.split(r"\s*(?:\.\.\.|…)\s*", n) if x]
        if parts and all(any(p in h for h in hay) for p in parts):
            anchors["found"] += 1
        elif parts and all(alnum(p) in hay_alnum for p in parts):
            anchors["found, punctuation differs"] += 1
        else:
            anchors["not found"] += 1
            misses.append(f"  {cid}: {quote[:100]}")
    print("1. Manuscript quotes:", dict(anchors))
    for m in misses:
        print(m)
    if misses:
        failed = True

    # 2. bib keys
    used = {k for r in claims_rows for k in r["keys"].split("; ") if k} | {r["key"] for r in evidence_rows}
    missing = sorted(used - set(bib))
    print("2. Citation keys used:", len(used), "| not in references.bib:", missing or "none")
    if missing:
        failed = True

    # 3. source passages
    cache, pstat, pmiss = {}, Counter(), []
    amap = appendix_text_map()
    if PRIVATE.exists():
        for r in evidence_rows:
            if not r["passage"].strip() or r["evidence"] == "none":
                continue
            s = passage_status(r["passage"], source_texts(r["key"]), cache, r["evidence"] == "metadata")
            pstat[s] += 1
            if s in ("miss", "no text"):
                pmiss.append(f"  {s}: {r['claim_id']} {r['key']}: {r['passage'][:90]}")
        every_page = sorted((PRIVATE / "pages" / "appendix").glob("text*/*.txt"))
        for r in appendix_rows:
            if not page_passage(r):
                continue
            files = amap.get(r["url"].strip(), []) + amap.get(r["final_url"].strip(), [])
            s = passage_status(r["passage_quote"], sorted(set(files)), cache)
            if s in ("miss", "no text"):   # the passage may come from an API record fetched under another name
                s2 = passage_status(r["passage_quote"], every_page, cache)
                s = s2 + ", in another fetched file" if s2 in ("exact", "loose") else s
            pstat[s] += 1
            if s in ("miss", "no text"):
                pmiss.append(f"  {s}: {r['id']}: {r['passage_quote'][:90]}")
        print("3. Source passages:", dict(pstat))
        for m in pmiss:
            print(m)
    else:
        print("3. Source passages: skipped (no citation-ledger/private/ folder)")

    # build the claim model
    claims = []
    ev_by_claim = defaultdict(list)
    for r in evidence_rows:
        ev_by_claim[r["claim_id"]].append(r)
    for r in claims_rows:
        c = Claim(r["id"], card_for(r["section"]), r["section"], r["manuscript_quote"], r["claim"],
                  r["verdict"], r["note_or_fix"])
        keys = [k for k in r["keys"].split("; ") if k]
        seen = set()
        for e in ev_by_claim.get(c.id, []):
            role = "cited" if e["key"] in keys else ("proposed" if c.id.startswith("U") else "other")
            p = e["passage"] if e["evidence"] != "none" else ""
            c.cites.append((("bib", e["key"]), role, p, e["locator"] if p else "", e["evidence"]))
            seen.add(e["key"])
        for k in keys:
            if k not in seen:
                c.cites.append((("bib", k), "cited", "", "", "none"))
        claims.append(c)
    taken = {}
    for r in appendix_rows:
        c = Claim(r["id"], card_for(r["location"]), r["location"], r["manuscript_text"], "",
                  r["verdict"], r["note_or_fix"])
        link, how = page_link(r)
        if link:
            c.cites.append((("web", link, r), how, page_passage(r), r["locator"], ""))
        claims.append(c)

    counts = Counter(c.vclass for c in claims)
    print("4. Verdicts, all claims:", dict(counts))
    for part, pick in (("main text (C, U)", lambda c: c.id[:1] in "CU"),
                       ("Table 1, Appendix and supplements (A, T)", lambda c: c.id[:1] not in "CU")):
        print("   ", part, dict(Counter(c.vclass for c in claims if pick(c))))

    # write the bundle
    (OKF / "concepts").mkdir(parents=True, exist_ok=True)
    for old in (OKF / "concepts").glob("*.md"):
        old.unlink()
    ledger_rows, index_lines = [], []
    by_card = OrderedDict((k, [c for c in claims if c.card == k]) for k in CARDS)
    for card, cclaims in by_card.items():
        if not cclaims:
            continue
        title, scope = CARDS[card]
        sources, facts = OrderedDict(), OrderedDict()   # sid -> source entry / ledger facts
        for c in cclaims:
            for ref, role, passage, locator, evidence in c.cites:
                if ref[0] == "bib":
                    key = ref[1]
                    src = bib_source(key, bib.get(key, {"type": "misc", "_raw": {}}), refs.get(key, {}))
                else:
                    url, row = ref[1], ref[2]
                    what = "linked from" if role == "linked" else "named in"
                    src = {"id": url_id(url, taken), "resource": url,
                           "title": f"Web page {what} the manuscript: " + re.sub(r"^https?://(www\.)?", "", url)[:90]}
                sid = src["id"]
                sources.setdefault(sid, src)
                f = facts.setdefault(sid, {"ref": ref, "rkey": ref[:2], "claims": [], "passages": []})
                f["claims"].append((c.id, c.vclass, role))
                if passage.strip():
                    pl = {"section_or_page": locator or "not recorded", "quote": passage}
                    if pl not in f["passages"]:
                        f["passages"].append(pl)
        body = [f"# Citation check: {title}", "",
                f"How the claims in {scope} were checked against their sources. The manuscript is "
                "\"Practical Data Stewardship for Salmon Biologists\". Claim IDs match "
                "`citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). "
                "Each quote from a source is short and gives its place in the source.", ""]
        cited = [c for c in cclaims if not c.id.startswith("U")]
        uncited = [c for c in cclaims if c.id.startswith("U")]
        for head, group in (("Claims", cited), ("Claims that need a citation", uncited)):
            if not group:
                continue
            body += [f"## {head}", ""]
            for c in group:
                parts = [f"**{c.id}, {c.vclass}.**", f"The paper says: \"{inline(c.quote)}\"."]
                for ref, role, passage, locator, evidence in c.cites:
                    sid = next(s for s, f in facts.items() if f["rkey"] == ref[:2])
                    lead = {"cited": "Source", "linked": "Linked page", "named": "Page checked (named, not linked)",
                            "other": "Other source", "proposed": "Proposed source"}[role]
                    if passage.strip():
                        parts.append(f"{lead}, {inline(locator) or 'place not recorded'}: \"{inline(passage)}\".[^{sid}]")
                    else:
                        parts.append(f"{lead}: no supporting passage recorded.[^{sid}]")
                if c.note.strip():
                    parts.append("Note: " + inline(c.note))
                elif ":" in c.verdict:
                    parts.append("Note: " + inline(c.verdict.split(":", 1)[1]))
                body.append("* " + " ".join(parts))
            body.append("")
        # footnotes and ledger rows
        notes = []
        for sid, f in facts.items():
            src, ref = sources[sid], f["ref"]
            places = "; ".join(OrderedDict.fromkeys(p["section_or_page"] for p in f["passages"]))
            who = src.get("author", "")
            label = f"{who} ({src['published'][:4]}). " if who and src.get("published") else ""
            row = {"source_id": sid, "resource": src["resource"], "citation": f"{label}{src['title']}",
                   "checked_by": actor, "checked_at": date, "cards": [f"{card}.md"],
                   "supports_claims": "; ".join(f"{i} ({v})" for i, v, r in f["claims"] if v in ("supported", "partly supported")),
                   "passages": f["passages"], "passage_located": bool(f["passages"])}
            if ref[0] == "bib":
                key = ref[1]
                e, rc = refs.get(key, {}), refcsv.get(key, {})
                reg = e.get("registry") or {}
                ft = rc.get("fulltext", "")
                got_text = bool(re.match(r"(full text|published|README|KNB|Nature page)", ft))
                if e.get("doi") and e.get("doi_resolves"):
                    status, method = "resolved", f"{reg.get('registry', 'registry')} record; DOI resolves"
                elif str(e.get("url_status")) in ("200", "202"):
                    status, method = "resolved", f"fetch, status={e.get('url_status')}"
                elif got_text:
                    status, method = "resolved", f"fetch of another copy: {ft}"
                else:
                    status, method = "unresolved", f"fetch, status={e.get('url_status') or 'none'}"
                row.update(url=e.get("url") or "", doi=e.get("doi") or "",
                           retrieved_title=re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", reg.get("title") or "")).strip(),
                           resolution_status=status, resolution_method=method,
                           fulltext_obtained=got_text, fulltext_how=ft or "not recorded",
                           note=rc.get("problem_and_fix", ""))
                foot = f"{label}{src['title']}."
            else:
                url, r0 = ref[1], ref[2]
                hs = str(r0.get("http_status", ""))
                via = re.search(r"\(via ([^)]*)\)", r0.get("verdict", ""))
                if hs.startswith(("2", "3")):
                    status, method = "resolved", f"fetch, status={hs}"
                elif via:
                    status, method = "resolved", f"fetch via {via.group(1)}"
                else:
                    status, method = "unresolved", f"fetch, status={hs or 'none'}"
                row.update(url=url, doi="", retrieved_title="", resolution_status=status,
                           resolution_method=method, fulltext_obtained=status == "resolved",
                           fulltext_how="page text" if status == "resolved" else "not obtained",
                           note="")
                foot = f"Web page, {url}."
            foot += f" Checked at: {places}." if places else " No passage located."
            notes.append(f"[^{sid}]: {foot}")
            ledger_rows.append(row)
        # frontmatter
        n = Counter(c.vclass for c in cclaims)
        desc = (f"Citation check of {title}: " + ", ".join(f"{v} {k}" for k, v in n.most_common()) + ".")
        fm = ["---", "type: Reference", f"title: {q('Citation check: ' + title)}", f"description: {q(desc)}",
              "status: draft", "context: data-informatics", "tags: [sdm-paper, citation-check]",
              "generated:", f"  by: {actor}", f"  at: {date}T00:00:00Z", "sources:"]
        for s in sources.values():
            fm += [f"  - id: {s['id']}", f"    resource: {q(s['resource'])}", f"    title: {q(s['title'])}"]
            if s.get("author"):
                fm.append(f"    author: {q(s['author'])}")
            if s.get("published"):
                fm.append(f"    published: {q(s['published'])}")
        fm += ["alignment:", "  gaps:", "    - registry: external", "      status: no-term",
               "      mint_target: do-not-mint", "      state: open", f"      note: {q(GAP_NOTE)}", "---", ""]
        (OKF / "concepts" / f"{card}.md").write_text("\n".join(fm + body + notes) + "\n", encoding="utf-8")
        index_lines.append(f"* [{title}](concepts/{card}.md) — {desc[len('Citation check of ' + title + ': '):]}")

    (OKF / "ledger.json").write_text(json.dumps({
        "producer": actor, "date": date,
        "note": ("Written by citation-ledger/scripts/build_bundle.py from the CSV files in citation-ledger/. "
                 "One row per source and card. Tool-resolved, not human-verified."),
        "ledger_rows": ledger_rows, "negatives": []}, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    (OKF / "index.md").write_text("\n".join([
        "---", 'okf_version: "0.2"', "---", "",
        "# Citation ledger for Practical Data Stewardship for Salmon Biologists", "",
        "Claim-level citation checks for the manuscript in this repository (`index.qmd`, `appendices/` and `supplements/`), "
        "in the Open Knowledge Format used by the Salmon Knowledge Commons. The CSV files in `citation-ledger/` "
        "are the record; `citation-ledger/scripts/build_bundle.py` writes this folder from them. Do not edit it by hand.",
        "", "## Cards", ""] + index_lines + [
        "", "## Ledger", "",
        "* [ledger.json](ledger.json) — one row per source and card: how the source was resolved and which passages were found",
        "* [log.md](log.md) — what changed, newest first", ""]), encoding="utf-8")
    log = OKF / "log.md"
    if not log.exists():
        head = subprocess.run(["git", "-C", str(REPO), "log", "-1", "--format=%h", "--", "index.qmd", "appendices", "supplements"],
                              capture_output=True, text=True).stdout.strip()
        log.write_text("\n".join([
            "# Log", "", f"## {date}", "",
            f"* Built the bundle from the first full check of the manuscript at commit {head}: "
            f"{sum(1 for c in claims if c.id.startswith('C'))} cited claims in the main text, "
            f"{sum(1 for c in claims if c.id[:1] not in 'CU')} claims in Table 1, the Appendix and the supplements checked against "
            f"the pages they link, and {sum(1 for c in claims if c.id.startswith('U'))} uncited claims that need a citation.",
            ""]), encoding="utf-8")
    print(f"Wrote {OKF.relative_to(REPO)}: {len(index_lines)} cards, {len(ledger_rows)} ledger rows")

    # commons tools
    commons = Path(args.commons)
    if args.no_tools:
        return 1 if failed else 0
    if not (commons / "scripts" / "okf-check.py").exists():
        print(f"Commons tools skipped: no salmon-knowledge-commons checkout at {commons}")
        return 1 if failed else 0
    cards = [str(p) for p in sorted((OKF / "concepts").glob("*.md"))]
    py = [args.python] if args.python else ["uv", "run", "-q", "--with", "pyyaml", "--with", "jsonschema", "python"]
    with tempfile.TemporaryDirectory() as tmp:
        steps = [
            ("ledger_table.py", py + ["scripts/ledger/ledger_table.py", "--ledger", str(OKF / "ledger.json"),
                                      "--report", str(Path(tmp) / "report.json")] + cards),
            ("okf-check.py", py + ["scripts/okf-check.py", str(OKF), "--schema", "schema/concept.schema.json"]),
            ("ledger_check.py --from-card", py + ["scripts/ledger/ledger_check.py", "--from-card"] + cards),
        ]
        for name, cmd in steps:
            r = subprocess.run(cmd, cwd=commons, capture_output=True, text=True)
            out = (r.stdout + r.stderr).replace(str(REPO) + "/", "")
            lines = [ln for ln in out.splitlines() if ln.strip()]
            print(f"{name}: exit {r.returncode}")
            for ln in lines:
                print("  " + ln[:220])
            if name == "okf-check.py" and r.returncode != 0:
                failed = True
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
