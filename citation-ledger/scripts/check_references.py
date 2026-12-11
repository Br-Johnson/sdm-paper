#!/usr/bin/env python3
"""Check every entry of references.bib against its registry record.

For each entry with a DOI, the DOI handle is resolved at doi.org, then the
record is read from Crossref and, where Crossref does not hold the DOI, from
DataCite. Authors, year, title, journal, volume, issue and pages are compared
with the bib entry. Entries without a DOI get an HTTP check of their URL.
The result is written to reference-check.json beside this folder's README.

Raw registry responses are cached in private/meta/ and fetched pages in
private/pages/ (both git-ignored), so a rerun reads the cache; pass --refresh
to fetch again.

Run from anywhere (pandoc and curl must be on PATH):
    python3 -I citation-ledger/scripts/check_references.py [--refresh]
"""
from __future__ import annotations

import argparse
import html
import json
import re
import subprocess
import sys
import tempfile
import time
import unicodedata
import urllib.parse
from datetime import date
from pathlib import Path

HERE = Path(__file__).resolve().parent
LEDGER = HERE.parent
ROOT = LEDGER.parent
CACHE = LEDGER / "private" / "meta"
PAGES = LEDGER / "private" / "pages"
OUT = LEDGER / "reference-check.json"
UA = "sdm-paper-citation-check/1.0 (manuscript citation ledger)"
PAUSE = 0.5


def fetch_once(url: str, accept: str):
    """One GET with curl, which follows redirects. Python's own HTTP client lost
    bytes through the sandbox proxy used for the first run; curl did not."""
    with tempfile.NamedTemporaryFile() as tmp:
        cmd = ["curl", "-sS", "-L", "--max-time", "120", "-A", UA, "-H", f"Accept: {accept}",
               "-o", tmp.name, "-w", "%{http_code} %{url_effective} %{content_type}", url]
        p = subprocess.run(cmd, capture_output=True, text=True)
        if p.returncode != 0:  # network or TLS failure: record it, never hide it
            return f"error: curl exit {p.returncode}: {p.stderr.strip()}"[:200], url, "", b""
        code, final, *ctype = p.stdout.split(" ", 2)
        return int(code), final, (ctype[0] if ctype else ""), Path(tmp.name).read_bytes()


def fetch(url: str, accept: str = "application/json", tries: int = 3):
    """(status, final_url, content_type, body). Retries network errors, 429 and 5xx."""
    for attempt in range(tries):
        result = fetch_once(url, accept)
        status = result[0]
        if not (isinstance(status, str) and status.startswith("error")) and status not in (429, 500, 502, 503, 504):
            return result
        time.sleep(2 * (attempt + 1))
    return result


def cached_json(name: str, url: str, refresh: bool):
    """Registry JSON; every answer is cached, but only definitive answers (200, 404) are reused."""
    path = CACHE / name
    if path.exists() and not refresh:
        data = json.loads(path.read_text(encoding="utf-8"))
        if data["status"] in (200, 404):
            return data["status"], data.get("body")
    status, _, _, body = fetch(url)
    time.sleep(PAUSE)
    parsed = json.loads(body) if status == 200 and body else None
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps({"url": url, "status": status, "body": parsed}, indent=1), encoding="utf-8")
    return status, parsed


def norm(text) -> str:
    text = html.unescape(re.sub(r"<[^>]+>", " ", str(text or "")))
    text = unicodedata.normalize("NFKD", text)
    text = "".join(c for c in text if not unicodedata.combining(c))
    text = re.sub(r"[‐-―-]", " ", text)
    return re.sub(r"\s+", " ", re.sub(r"[^a-z0-9 ]", " ", text.lower())).strip()


def year_of(parts) -> int | None:
    try:
        return int(parts["date-parts"][0][0])
    except (KeyError, IndexError, TypeError, ValueError):
        return None


def bib_entries():
    raw = subprocess.run(["pandoc", str(ROOT / "references.bib"), "-t", "csljson"],
                         check=True, capture_output=True, text=True).stdout
    return json.loads(raw)


def cited_keys(keys: set[str]) -> dict[str, list[str]]:
    """Which bib keys the manuscript cites, and in which files."""
    files = [ROOT / "index.qmd"] + sorted((ROOT / "appendices").glob("*.qmd"))
    found: dict[str, list[str]] = {}
    for f in files:
        text = f.read_text(encoding="utf-8")
        for m in re.finditer(r"(?<![\w.])-?@([A-Za-z0-9_][\w:.#$%&+?<>~/-]*)", text):
            key = m.group(1).rstrip(".:;,")
            if key in keys:
                found.setdefault(key, [])
                if f.relative_to(ROOT).as_posix() not in found[key]:
                    found[key].append(f.relative_to(ROOT).as_posix())
    return found


def names(people, family_key="family", literal_keys=("literal", "name")) -> list[str]:
    out = []
    for p in people or []:
        fam = p.get(family_key) or next((p.get(k) for k in literal_keys if p.get(k)), "")
        out.append(norm(fam))
    return out


def crossref_view(msg: dict) -> dict:
    def y(field):
        return year_of(msg.get(field)) if msg.get(field) else None
    return {
        "registry": "crossref",
        "type": msg.get("type"),
        "title": ": ".join(filter(None, [" ".join(msg.get("title") or []), " ".join(msg.get("subtitle") or [])])),
        "container": " ".join(msg.get("container-title") or []),
        "authors": names(msg.get("author"), "family", ("name",)),
        "author_count": len(msg.get("author") or []),
        "year_issued": y("issued"),
        "year_print": y("published-print"),
        "year_online": y("published-online"),
        "volume": msg.get("volume"),
        "issue": msg.get("issue"),
        "page": msg.get("page") or msg.get("article-number"),
        "publisher": msg.get("publisher"),
        "license": [lic.get("URL") for lic in msg.get("license") or []],
        "has_abstract": bool(msg.get("abstract")),
        "update_to": [u.get("type") + ":" + u.get("DOI", "") for u in msg.get("update-to") or []],
        "relation": sorted((msg.get("relation") or {}).keys()),
    }


def datacite_view(attrs: dict) -> dict:
    issued = next((d.get("date") for d in attrs.get("dates") or [] if d.get("dateType") == "Issued"), None)
    return {
        "registry": "datacite",
        "type": (attrs.get("types") or {}).get("resourceTypeGeneral"),
        "title": " ".join(t.get("title", "") for t in (attrs.get("titles") or [])[:1]),
        "container": (attrs.get("container") or {}).get("title") or "",
        "authors": [norm(c.get("familyName") or c.get("name")) for c in attrs.get("creators") or []],
        "author_count": len(attrs.get("creators") or []),
        "year_issued": int(str(issued)[:4]) if issued else attrs.get("publicationYear"),
        "year_print": None,
        "year_online": None,
        "publication_year": attrs.get("publicationYear"),
        "volume": None,
        "issue": None,
        "page": None,
        "publisher": attrs.get("publisher") if isinstance(attrs.get("publisher"), str)
        else (attrs.get("publisher") or {}).get("name"),
        "license": [r.get("rightsUri") or r.get("rights") for r in attrs.get("rightsList") or []],
        "has_abstract": any(d.get("descriptionType") == "Abstract" for d in attrs.get("descriptions") or []),
        "version": attrs.get("version"),
        "related": [f"{r.get('relationType')}:{r.get('relatedIdentifier')}"
                    for r in attrs.get("relatedIdentifiers") or []][:20],
    }


def compare(bib: dict, reg: dict) -> list[str]:
    issues = []
    b_auth = names(bib.get("author"))
    if b_auth and reg["authors"]:
        if len(b_auth) != reg["author_count"]:
            issues.append(f"author count: bib {len(b_auth)}, registry {reg['author_count']}")
        for i, (a, r) in enumerate(zip(b_auth, reg["authors"])):
            if a != r and not (a in r or r in a):
                issues.append(f"author {i + 1}: bib '{a}', registry '{r}'")
    elif b_auth and not reg["authors"]:
        issues.append("registry record lists no authors")
    by = year_of(bib.get("issued"))
    years = {reg.get("year_print"), reg.get("year_issued"), reg.get("year_online"), reg.get("publication_year")} - {None}
    ref_year = reg.get("year_print") or reg.get("year_issued")
    if by and ref_year and by != ref_year:
        issues.append(f"year: bib {by}, registry print/issued {ref_year} (all registry years: {sorted(years)})")
    bt, rt = norm(bib.get("title")), norm(reg["title"])
    if bt and rt and bt != rt:
        issues.append(f"title differs: bib '{bib.get('title')}' vs registry '{reg['title']}'")
    bc, rc = norm(bib.get("container-title")), norm(reg["container"])
    if bc and rc and bc != rc:
        issues.append(f"journal differs: bib '{bib.get('container-title')}' vs registry '{reg['container']}'")
    for field, rkey in (("volume", "volume"), ("issue", "issue"), ("page", "page")):
        b, r = str(bib.get(field) or "").replace("--", "-").replace("–", "-"), str(reg.get(rkey) or "")
        r = r.replace("–", "-")
        if b and r and b != r:
            issues.append(f"{field}: bib '{b}', registry '{r}'")
        elif r and not b and bib.get("type") == "article-journal":
            issues.append(f"{field} missing in bib (registry '{r}')")
        elif b and not r and reg["registry"] == "crossref":
            issues.append(f"{field} in bib ('{b}') but not in registry record")
    return issues


def main(refresh: bool) -> int:
    entries = bib_entries()
    keys = {e["id"] for e in entries}
    cited = cited_keys(keys)
    rows = []
    for e in entries:
        key, doi = e["id"], (e.get("DOI") or "").strip()
        row = {"key": key, "cited_in": cited.get(key, []), "bib_type": e.get("type") or "(none)",
               "doi": doi or None, "url": e.get("URL")}
        if doi:
            q = urllib.parse.quote(doi, safe="/()")
            hs, handle = cached_json(f"handle/{key}.json", f"https://doi.org/api/handles/{q}", refresh)
            row["doi_resolves"] = bool(handle and handle.get("responseCode") == 1)
            row["doi_target"] = next((v["data"]["value"] for v in (handle or {}).get("values", [])
                                      if v.get("type") == "URL"), None)
            cs, cr = cached_json(f"crossref/{key}.json", f"https://api.crossref.org/works/{q}", refresh)
            if cs == 200 and cr:
                reg = crossref_view(cr["message"])
            else:
                ds, dc = cached_json(f"datacite/{key}.json", f"https://api.datacite.org/dois/{q}", refresh)
                reg = datacite_view(dc["data"]["attributes"]) if ds == 200 and dc else None
                row["crossref_status"] = cs
                row["datacite_status"] = ds
            row["registry"] = reg
            row["mismatches"] = compare(e, reg) if reg else ["no registry record found"]
        else:
            row["registry"] = None
            row["mismatches"] = []
        if e.get("URL") and not str(e["URL"]).startswith(("http://dx.doi.org", "https://doi.org")):
            meta_path = PAGES / f"{key}.json"
            meta = json.loads(meta_path.read_text(encoding="utf-8")) if meta_path.exists() else {}
            if meta and not refresh and isinstance(meta["status"], int) and meta["status"] < 500:
                st, final = meta["status"], meta["final_url"]
            else:
                st, final, ctype, body = fetch(e["URL"], accept="text/html,application/pdf,*/*")
                time.sleep(PAUSE)
                PAGES.mkdir(parents=True, exist_ok=True)
                if st == 200 and body:  # keep the page: it is evidence for the claim ledger
                    ext = "pdf" if "pdf" in ctype or body[:4] == b"%PDF" else "html"
                    (PAGES / f"{key}.{ext}").write_bytes(body)
                (PAGES / f"{key}.json").write_text(json.dumps(
                    {"url": e["URL"], "status": st, "final_url": final, "content_type": ctype,
                     "fetched": date.today().isoformat()}), encoding="utf-8")
            row["url_status"], row["url_final"] = st, final
        rows.append(row)
    OUT.write_text(json.dumps({"checked_on": date.today().isoformat(), "tool": "check_references.py",
                               "entries": rows}, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    bad = [r["key"] for r in rows if r["mismatches"]]
    print(f"{len(rows)} entries, {sum(1 for r in rows if r['doi'])} with DOIs, "
          f"{len(bad)} with mismatches: {', '.join(bad)}")
    return 0


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--refresh", action="store_true", help="fetch again instead of reading the cache")
    sys.exit(main(ap.parse_args().refresh))
