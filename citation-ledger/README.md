# Citation ledger

This folder records a claim-by-claim check of the manuscript's citations: the main text, Table 1, Box 1 and the appendices. Each claim was checked against the passage in its source that supports it. The check ran on 2026-12-10 against commit d0ab986. The quotes were checked again against commit 5d7d9c8, which applied nine of the fixes below. On 2026-12-10 the ledger was synced again with commits 116fb37, 6ce55e0, f87714e and 69d2f01, and with three sentences from the dataset-lineage session that Brett accepted. An agent resolved the sources and wrote the verdicts, and no person has checked them yet. A person should review every verdict other than "supported" before acting on it.

Commit 724618e renamed the parts of the manuscript: Appendix 1 is now Supplement S1, Appendix 2 (the training road map) is now the Appendix, and Appendix 3 is now Supplement S2. Commit b711ffc moved the two supplements to `supplements/supplement-s1-real-world-examples.qmd` and `supplements/supplement-s2-getting-started-checklist.qmd`; the Appendix stays in `appendices/appendix-2-training-roadmap.qmd`. Row IDs keep their old prefixes: A1-… rows belong to Supplement S1 and A2-… rows to the Appendix. Problems written before the rename keep the old names.

## Files

- `claims.csv`: one row for each cited claim in the main text (C01–C56; C36 and C37 left the text in commit 116fb37, and C52 in commit 4e1889d; C20 moved to `appendix-claims.csv`) and for each uncited claim that needs a source or a check (U01–U26; U10 left the text in commit 116fb37; U11, U14 and U15 are supported without a citation of their own; U16 is cited since commit d0f9277; U17–U26 cover the figures' alt text and the new sentences on Figure 2 and in Code Availability, checked against the repository's own data and lineage files). Each row gives the section, the exact manuscript text, the citation keys, the verdict and the proposed fix.
- `evidence.csv`: the supporting passage for each claim and key (25 words or fewer), with its page or section and how much of the source was read.
- `appendix-claims.csv`: the Table 1 claims (T1-…), the Supplement S1 claims (A1-…) and the Appendix claims (A2-…), each checked against the page it links. C20 is here too, because the main text now links its source instead of citing it.
- `references.csv`: one row for each `references.bib` entry. It gives whether the entry is cited, its DOI and registry record, metadata that differs from the registry, how much of the source was read, and the APA problem with its fix. `reference-check.json` is the raw registry output.
- `literature-gaps.csv`: 42 papers that the manuscript does not cite but could, ranked as should cite (11), consider (17) and optional (14). Katz et al. 2019 (rank 42) was found later by a manual search. Each row gives the sentence the paper fits, its DOI and the evidence for it.
- `okf/`: the same ledger as an OKF bundle, in the Salmon Knowledge Commons format: one card for each manuscript section, plus `ledger.json`. `scripts/build_bundle.py` writes this folder, so do not edit it by hand.
- `private/` (git-ignored): source PDFs, full texts and fetched pages. Keep it out of the public repository.

## How to update

1. Edit the CSV rows when a claim moves or changes, when you read a new source, or when a verdict changes. Find each claim by its section and quoted text, because line numbers change.
2. To refresh `reference-check.json`, run `python3 citation-ledger/scripts/check_references.py`. It needs network access to doi.org, Crossref and DataCite.
3. To check and rebuild, run `python3 citation-ledger/scripts/build_bundle.py`. It checks that:
   - each manuscript quote still occurs in the text;
   - each citation key is in `references.bib`;
   - each source passage occurs in its source text (only when `private/` exists).

   It then prints the counts, rewrites `okf/`, and runs the commons checks from a `salmon-knowledge-commons` checkout in the same parent folder. It runs them with uv, or with `--python` and a Python that has pyyaml and jsonschema.
4. Add a dated line at the top of `okf/log.md`.

## Counts

| Claims | Supported | Partly supported | Not supported | Not checked | Needs a citation |
|---|---|---|---|---|---|
| Main text (51 C rows, including C20, and 23 U rows) | 74 | 0 | 0 | 2 | – |
| Main text, uncited (U04 and U13) | – | – | – | – | 2 |
| Table 1 (18) | 18 | 0 | 0 | 0 | – |
| Supplement S1 (72 A1 rows, plus C41 and C42) | 68 | 0 | 0 | 6 | – |
| Appendix (25 A2 rows) | 25 | 0 | 0 | 0 | – |

- All 193 manuscript quotes occur in the text at commit 30dfdde (1 differs only in punctuation).
- All 212 quoted source passages occur in the cached source texts (20 only after punctuation and spacing are normalized).
- Not checked in the main text: C19 (Groot and Margolis, not read) and C20 (the Fraser River Panel application blocks scripts).
- Closed on 2026-12-12: A1-2.2a now says the Zenodo example illustrates "how established public data infrastructure can make a dataset discoverable and reused".
- U04 is general knowledge and needs no citation. U13, the DataCite audit, needs the Zenodo release DOI (A1).
- Box 1 has no citations.
- The OKF bundle passes `okf-check.py` with the commons schema (9 cards, 0 errors).
- `ledger_check.py --from-card` passes 6 cards and fails 3 (Supplement S1, the Appendix and "The data stewardship challenge"). Each failure is a source with no passage to quote:
  - pages that could not be opened: ISO 9241-210, the ISO 19115 page, the NOAA handbook and FWS 274 FW 1;
  - pages that block scripts: the gbif.org and ror.org home pages (the GBIF and ROR APIs confirmed both organizations) and the Fraser River Panel application (C20).

## Limitations you can fix

The agent could not read every source. Each row says what was read and what you can do. Save each PDF in `~/Downloads` with the file name given, then tell the agent. It copies the files into `private/` and checks the claims again.

**Sources read only in part, or not read**

| Source | What was read | Claims | What you can do |
|---|---|---|---|
| Jennings et al. 2023 | The Nature page, which may be partial. Closed. | C24 | Nothing: on 2026-12-10 Brett chose to fix C24 with Carroll et al. 2020 instead of getting this PDF. |
| Price and Moore 2026 | Abstract only. Closed at the publisher. | C01 (other sources support it) | Low priority: save the PDF as `price_moore_2026_policy_to_practice.pdf`. |
| Plotkin 2014 | Not read (a book) | C29, C39 | Give the agent the pages from a library copy, or replace the book (problem 14). |
| Evans 2004 | Not read (a book). Checked against the author's free *Domain-Driven Design Reference* (2015), which summarizes the book's patterns. | C46 | Nothing: the summary supports the claim. |
| Groot and Margolis 1991 | Title only (a book) | C19 | Low risk: accept it, or give the pages. |
| ISO 9241-210:2019 | Title only (a paywalled standard) | C42 | Accept it, or make it an in-text URL (see the reference limit). |
| NRC 2007 | Pages 41–42 only, as page images | C29 | Nothing: these pages hold the definition that C29 adapts. |
| PSC Fraser in-season app | Not read. The app's browser refused tool access to psc1.shinyapps.io. | C20 | Allow that site for tool access in the app's browser, or tell the agent which agencies' data the app brings together. |

If you have library access to journals, sign in to it in the app's browser. The agent can then read the closed papers there. It never types passwords.

**Appendix pages that block scripts.** Save each page as a PDF in `~/Downloads`, or check the quoted text yourself:

- A1-1.1c, the NOAA Data Management Handbook: `a1-1-1c_noaa_handbook.pdf`;
- A1-1.4b, FWS policy 274 FW 1: `a1-1-4b_fws_274fw1.pdf`;
- A1-4.1-L1, the ISO 19115 page: `a1-4-1_iso19115.pdf`.

**Facts that only the authors can give**

- A1-2.2a: the Salmon Data Library view counts for the Zenodo comparison.
- A1-6.3b, A1-6.5a and A1-6.5b: confirm that these are your own recommendations.
- Data and Code Availability: archive a release and give its DOI (problem 13).

**The literature search**

- The search used OpenAlex, Crossref and DataCite only. The agent has no access to Web of Science, Scopus or Google Scholar. A manual search of the NOAA repository found a salmon data paper that the search had missed (Katz et al. 2019, *Ecosphere*). Run a Web of Science or Scopus search and export the results as RIS or CSV, so that the agent can screen them.
- Grey literature is under-covered: DFO research documents, NPAFC bulletins, PSC technical reports and agency data strategies. Ask your coauthors which reports a reviewer would expect to see.
- The agent read 9 of the top 10 candidates, and Katz et al. 2019, in full (see the last section). Only Mons 2018, a closed book, was not read. The other 31 candidates were judged from abstracts, and 2 of them from titles only. 26 of the 31 are open access, so the agent can read them in full. The other 5 are closed: Broman and Woo 2018, Poisot et al. 2019, Hughes et al. 2017, Mueter et al. 2002 and Dorner et al. 2008.

## Critical: the reference limit

*Fisheries* allows a Perspective no more than 40 references (General Instructions, "Feature and Perspective"). Since commit 57fc597 the manuscript cites 38: 36 in the main text and 2 only in Appendix 1 (ISO 9241-210 and the StreamNet DES). Commit 4e1889d added Conway 1968 and Studer et al. 1998 and dropped Kleppmann 2017, which made 39. On 2026-12-12 Supplement S1 stopped citing ISO 9241-210 (now named in the text) and the StreamNet DES (now a link), at Brett's request, so the manuscript cites 37, all in the main text. The Zenodo release DOI (A1) will make 38, with two slots free. By the main session's count after commit 7979f80, the main text has 4,233 words and the case study 1,193. The recommended maximum for the main text is 4,500.

- Closed on 2026-12-12: no reference is cited only in the supplements or the Appendix, so the editor's answer no longer changes the count.

## Proposal: drop and add (2026-12-10)

The paper cites 39 of the 40 allowed references, and the Data Availability DOI needs the last slot. So each new source needs a drop. The agent scored each cited reference by the claims it supports, whether it is the only support, and how much of it was read.

**Status.** Brett accepted D1–D6 and A0, A2–A7 on 2026-12-10. Commit 57fc597 applied them, and the ledger rows match. A1 waits for Brett's Zenodo release. The Cannon et al. 2024 author names in that script match the publisher's own author metadata (checked on the FACETS article page, 2026-12-10).

**Drop or replace.** These add little, because another source in the same place already supports the claim.

| # | Reference | Where | Why it adds little | Change | Slots |
|---|---|---|---|---|---|
| D1 | Price and Moore 2026 | C01 (1 of 5 sources) | Read as abstract only. Atkinson et al. 2025 makes the same point and was read in full. | Delete the key. | −1 |
| D2 | Inman et al. 2021 | C01 (1 of 5 sources) | Only its title supports the claim. | Delete the key. | −1 |
| D3 | Plotkin 2014 | C29 (1 of 3), C39 (only source) | Not read. A corporate data-governance book. Peng et al. 2018, already cited and read in full, defines data, technology and scientific steward roles and itself cites Plotkin. | C29: delete the key. C39: cite [@peng2018]. | −1 |
| D4 | GO FAIR A1.2 page | C33 (1 of 2) | A web page. Landi et al. 2020, read in full, covers authentication, authorization and machine-readable access conditions. | Delete the key, or swap it for Mons et al. 2017 (0). | −1 |
| D5 | Local Contexts 2025 | C34 (1 of 2) | Montenegro 2019 now supports both parts of the sentence. | Optional: delete the key, or keep it as the tool's home. | −1 |
| D6 | StreamNet CAP page | C17 (only source) | The StreamNet funding page (C18, same sentence) names the CAP Data Exchange Standard team, the state and tribal partners and the "adult spawner abundance and productivity" indicators. | Optional: cite only [@streamnet_funding], and write "productivity" for "recruits per spawner". | −1 |

**Keep, although used once:** Groot and Margolis 1991 (the standard salmon life-history book; not read, low risk), the PSC Fraser app (the only treaty-commission example; Brett should confirm what it combines), Evans 2004 (Brett's new framing; supported), Connors et al. 2020, Roche et al. 2020, Earth Economics 2021 (fix its URL), Volk et al. 2014 and Ween et al. 2013.

**Appendix only.** Done on 2026-12-12: Supplement S1 names ISO 9241-210 in the text without a reference (not read) and links the StreamNet DES page instead of citing `streamnet_des_2024_1`. CoreTrustSeal was already swapped for Lin et al. 2020 (A6).

**Add.** First the fixes that cost no slot, then new sources in order of need.

| # | Source | Where | Why | Slots |
|---|---|---|---|---|
| A0 | Already in the bib | U01 [@diack2024]; U03 [@peterman2011]; U05 and U07 [@pacificsalmonassess2026]; C39 [@peng2018] (D3) | Each source supports the claim (see `claims.csv`). | 0 |
| A1 | A Zenodo release of this repository | Data Availability, Code Availability, U13 (the DataCite audit) | The journal asks how readers can get the data. One DOI covers all three. | +1 |
| A2 | Katz et al. 2019 | "**Deep interoperability** demands precise definitions…" (no citation now) | Salmon evidence: the same records gave different answers under three classifications. | +1 |
| A3 | Michener and Jones 2012 | "Each uses its own domain-specific conventions, workflows, standards, and metadata…" (no citation now) | The standard source on heterogeneous ecological data (p. 86; Box 3, p. 91). Evans 2004 supports only the next sentence. | +1 |
| A4 | Cannon et al. 2024 | "CARE principles are particularly salient in salmon data contexts…" (C25) | The only peer-reviewed paper found on Indigenous data sovereignty for salmon data. British Columbia only, so add it to the two sources there. | +1 |
| A5 | K. Connors et al. 2026 | The first Fragmented Data Landscapes paragraph | Key DFO salmon datasets are spread across many portals under inconsistent policies (Section 4.4). A 2026 *CJFAS* paper on this topic that reviewers may know. | +1 |
| A6 | Lin et al. 2020 (TRUST) | "route suitable datasets through trusted repositories" (Framework for Action), and Appendix 1 in place of CoreTrustSeal | The canonical source for trustworthy repositories. | 0 (swap) |
| A7 | Gomes et al. 2022 | The end of the U06 sentence: "conditions that persist in many data environments today" | Few career incentives to share data and code (Section 4c). It does not support the claim about Peterman's contributors. | +1 |

**The count.** After D1–D6 and A2–A7 the paper cited 38 references. Commit 4e1889d made it 39, and the 2026-12-12 supplement change made it 37. With A1 it cites 38, and two slots stay free.

**Uncited claims: proposed sources and wording (2026-12-10).** Each fix uses a source that is in the bib after the accepted edits, so none adds a reference. Brett accepted all five on 2026-12-10, and commit a4fc223 applied them. U02, U06, U08, U09 and U12 are now supported.

| Claim | Now | Proposal | Support |
|---|---|---|---|
| U02 (Introduction) | "…with critical tasks often treated as ad hoc responsibilities rather than core management functions." | Keep the wording. Add [@diack2024; @volk2014] at the end. | Diack et al. 2024, p. 63: poor funding and staffing make data management an added burden on those who collect data. Volk et al. 2014, p. 890: in large programs, data roles among team members are often worked out ad hoc. |
| U06 (Challenge 3) | "Moreover, the original data contributors often lacked incentives, support, or recognition for their efforts---conditions that persist in many data environments today [@gomes2022]." | "Moreover, the agency biologists who supplied the source series were credited only in acknowledgments (Best Practice 6), and data contributors still often lack incentives and recognition for sharing data [@volk2014; @gomes2022]." | C45 (Peterman and Dorner 2012, Acknowledgements). Volk et al. 2014, p. 887: respondents named lack of credit for provided data, in citation and in job performance. Gomes et al. 2022, Lack of incentives: few career incentives to share data and code. No source says that Peterman's contributors lacked incentives, so the proposal says only what C45 shows. |
| U08 (Lack of Institutional Support) | "First, salmon data collection is largely funded through project-based grants that are limited in scope and duration, leaving little incentive…" | "First, salmon data collection often depends on episodic, project-based funding [@connors2026; @volk2014], leaving little incentive…" | K. Connors et al. 2026, Section 4 (Discussion, paragraph 5): Wild Salmon Policy work gets "pulse injections" of funding and stays episodic. Volk et al. 2014, p. 889: long-term datasets must survive changes in project funding, objectives and personnel. No source says "largely … grants". Option (+1): Inman et al. 2021 (dropped by D2) names short-term funding cycles in community-based salmon monitoring. |
| U09 (Consequences) | "…where local factors (e.g., landslides caused by deforestation) and global factors (e.g., climate change) increasingly act…" | "…where local factors, such as the 2019 Big Bar landslide on the Fraser River [@eartheconomics2021], and global factors, such as climate change, increasingly act…" | Earth Economics 2021, p. 16: the Big Bar landslide reduced spawning access and raised extinction risk for two-thirds of Fraser River salmon. No source found ties a salmon-relevant landslide to deforestation, so the cause goes. |
| U12 (Discussion) | "Historically, the work of managing, documenting, and maintaining data has been diffuse and undervalued---often falling to biologists without support, training, or recognition." | Keep the wording. Add [@volk2014; @gomes2022] at the end. | Volk et al. 2014: data roles worked out ad hoc (p. 890), lack of credit (p. 887), and natural resource courses that barely prepare students for data management (p. 892). Gomes et al. 2022, Scooping: data collection gets less credit than new analyses. |

U04 ("A 'year' field can mean…") is general knowledge and needs no citation.

**Notes.**

- Self-citation: coauthors of this paper wrote A2 (Barnas), A3 (Jones) and A5 (Peacock, Hertz and Carturan). Check the other names.
- The appendix links to the salmon ontology repositories should stay links. If they become reference entries with Zenodo DOIs, each one uses a slot.
- The citations add about 4 words each. The main text has 4,233 of the recommended 4,500 words (commit 7979f80).

## Proposed on 2026-12-11 (not adopted)

Commit 4e1889d grounded the same points with Conway 1968 and Studer et al. 1998 instead (rows C53–C55 and U16), so none of B1–B4 was added.

| Item | Verdict | Basis |
|---|---|---|
| B1 Conant and Ashby 1970 | Supported. "be a model" is right: it is the paper's title. The second clause is the authors' inference. | Crossref metadata match (IJSS 1(2), 89–97). |
| B2 Meadows 2008 | Supported. Information flows (6), rules (5) and self-organization (4) are in the upper half of the 12. | Meadows's 1999 essay (Donella Meadows Project) has the same 12-item list. Chapter 6 is pp. 145–165 by a search result; confirm in print. |
| B3 Gruber 1993 | Supported. Definitions pair human-readable text with formal axioms, which supports "people and software". | Author copy (KSL 92-71, revised 1993), Introduction, pp. 199–200. |
| B4 Ostrom 1990 | Needs a change. The long-enduring cases are mountain commons (Switzerland, Japan) and irrigation systems (Spain, Philippines), not fisheries. Principle 8 applies to resources that are parts of larger systems. | Cambridge Core chapter summaries of chapters 3 and 5. The design principles were not read in the book. |
| C1–C3 | No support is lost: each claim rests on the linked page. | Ledger rows C20, A1 ISO and StreamNet rows. |
| C4 | Supported: Peng et al. 2018 quote the NRC 2007 definition. | Peng et al., Introduction. |

## Problems, most serious first

Each item gives the claim ID, the exact text and the fix. The full fix wording is in `claims.csv` or `appendix-claims.csv`.

**Fixed in the manuscript**

Commits 9419459 and 5d7d9c8 applied these fixes. The ledger now marks each claim supported. The numbers stay the same, so that the other items keep their numbers.

1. **C05 (Case Study).** The declines now run "from Washington through British Columbia and Southeast Alaska to the Yakutat Peninsula, but not in central and western Alaska", as the full text says.
2. **C23.** Now "not yet deeply embedded in the culture of salmon research and conservation" [@diack2024] and "the key route to discovery and reuse" [@wilkinson2016].
3. **C21.** Now "requests are unclear and documentation is poor" [@volk2014]. The full text, now read, supports this (abstract, p. 883).
   - Optional: the full text also supports a sentence closer to the heading "Lack of Institutional Support". Survey respondents named "lack of resources, agency politics" as obstacles, and the authors say that natural resource coursework prepares students poorly for data management (p. 892).
4. **C40 (Discussion).** Now the Data Strategy Roadmap sentence [@roche2020], which the source supports (PDF pp. 13–14).
5. **C13 (Challenge 3).** The claim that no plan existed is gone. TR10 Recommendation 2 supports the rest (pp. 4, 66).
6. **C31.** "and cultural" is gone.
7. **C34.** Since commit 116fb37 the citations follow "documenting consent constraints and access levels in metadata". Montenegro, read in full, supports both parts: TK Labels are digital tags added as metadata (p. 739), and the Mukurtu CMS lets communities set privacy settings and levels of access (p. 731).
8. **C27.** "adaptive" and the Marmorek citation are gone.
9. **C26.** Now "they can be implemented iteratively", as the source says (p. 2667). The trust sentence now cites Tattersall et al. too (new row C43, supported, p. 2664).

**Added or changed on 2026-12-11**

- **C56 (Case Study, Figure 1 caption).** New figure of the dataset's versions (commit 20f84c8), redrawn in commit 8a6aa17 with a panel of the best practices in place in each version. Supported: each cited key is the version it marks, and each mark comes from a row of `dataset-lineage/timeline.csv` or `edges.csv`.
- **U17, U18 and U24–U26 (Figure 1, practice panel and alt text).** Supported. On 2026-12-12 the 26 marks were judged again against Table 1's quick-start steps, so one step (such as EML alone) no longer counts as in place; only practices 2 and 5 were ever in place, in KNB and on Zenodo. Each mark's reason is a comment in the figure script, and the rows now follow Table 1 with practice 1 at the top. The link from Connors et al. (2020) to the GitHub version is now confirmed by a value-by-value comparison (`dataset-lineage/checks/`). The DFO owner comes from the Open Government Portal record, the working-group recommendation from Peterman and Dorner 2011 (Recommendation 2), and the current GitHub facts from its README and API, read on 2026-12-11. Commit 2c244af dropped "only" from the governance sentence (U24). For the current version's governance mark, Brett chose "formal agency owner" (commit 30dfdde): the mark stays "not found", with the label "No charter or formal agency owner", because the GitHub organization's profile says Fisheries and Oceans Canada but no document names an owner (U26).
- **U19–U22 (Discussion, Figure 2 panel C).** Supported by `data/datacite_salmon_visibility_summary.csv`. Since 2026-12-12 the counts are datasets, with versions counted once (3,166 datasets from 4,259 DOI records): 814 of 2,543 top-venue datasets (32%) have no rights or license statement; KNB (447) and EDI (289) give 736 of them (90%); 829 (33%) carry a ROR ID; 1,640 of 3,166 (52%) name no creator institution. The caption and alt text match the summary and the script.
- **U23 (Code Availability).** Supported: the lineage script and `dataset-lineage/` are in the repository.

- **C53 (Fragmented Data Landscapes).** New sentence on Conway's law [@conway1968] (commit 4e1889d). Supported: Conway's thesis (Conclusion, p. 31). "tend to" is weaker than his "constrained to", which fits his own hedge on p. 30. The citation has no page numbers, which APA allows for a paraphrase.
- **U16 (Coordinated Data Stewardship).** New sentence, an inference from C53; commit d0f9277 added [@conway1968], with no page numbers. Supported: Conway makes the same argument (pp. 28–29).
- **C54 and C55 (Framework for Action).** New ontology definition [@studer1998, p. 184]. The quote matches word for word in the authors' copy in the KIT repository (Section 6.1). The page 184 comes from an OCR copy of the published article. "Shared" means "consensual knowledge … accepted by a group", which supports the social-task clause.
- **C52** left the text (commit 4e1889d removed the Kleppmann sentence). **C20** now rests on an in-text link to the Fraser River Panel application, not a citation. The entries `kleppmann2017` and `noauthor_fraser_2025` stay in `references.bib` but are not cited.
- **T1-18.** Fixed in commit 4c5d66b: "Ontology Mappings", as the linked page says.

**Added or changed on 2026-12-10**

- **C44 (Challenge 2).** New sentence: neither the 2011 report nor the 2012 paper "points to a public copy of the 64-stock dataset". Supported: neither source has a deposit, archive or on-request statement.
- **C45 (Challenge 3).** New sentence: Peterman and Dorner "could credit the data providers only in their acknowledgments" and a table note. Supported (Acknowledgements; the Supplemental Table S1 note).
- **C46 (Fragmented Data Landscapes).** New sentence on bounded contexts [@evans2004], from commit 6ce55e0. Supported by the author's own summary of the book.
- Challenge 2 now says the team rebuilt the dataset "each time requesting new or revised source series". No citation change.
- **C29** moved to the first sentence of the Introduction (commit 116fb37). Supported: the definition sums up the NRC (2007) scope, and Peng et al. 2018 supports the governance part. Plotkin 2014 was not read.
- **C34** moved to "documenting consent constraints and access levels in metadata" (commit 116fb37). Supported by Montenegro 2019 (pp. 731, 739); Local Contexts 2025 supports the Labels.
- **U14 (Case Study).** New sentence: "They compiled this version for the Cohen Commission, Canada's federal inquiry…" (commit 6ce55e0). Supported by TR10, which the previous sentence cites (title page; Introduction: the Commissioner was appointed under the Inquiries Act). Optional: repeat [@peterman2011].
- **U15 (Discussion).** New sentence on the RDA Salmon Ontology Development Working Group (commit 69d2f01). Supported by the pages that the appendices link: a Recognised and Endorsed RDA Working Group; ontology 0.0.3, Salmon Data Package profile v0.3, metasalmon 0.5.0, workshop pre-alpha.

**Wrong or missing citations**

10. **C24.** Fixed in commit 6ce55e0: CARE now cites [@carroll2020; @jennings2023a]. Commit f87714e moved Appendix 2 to Carroll et al. 2020 too, so Carroll et al. 2019 is no longer cited.
11. **C37 (Discussion).** Closed: commit 116fb37 removed the paragraph.
12. **Uncited factual claims.** Closed. Commit 57fc597 cites sources for U01 (Diack, p. 62), U03 (TR10, p. 16), U05 and U07 (the GitHub compilation). Commit a4fc223 applied the fixes for U02, U06, U08, U09 and U12. U04 is general knowledge. U13, the DataCite audit, is the authors' own analysis; its figures match the repository data, and the Zenodo DOI (problem 13) will let readers check them. U11 is done (commit 77477c0). U10 left the text in commit 116fb37.
13. **Data Availability and Code Availability.** Both say that the data and code are "included in this repository" but give no URL or DOI, so a reader of the article cannot find them. The journal asks authors to "indicate how they may be accessed" (General Instructions, "Data Availability").
    - Fix: archive a release (for example, on Zenodo) and cite it. This adds one reference.
14. **C39.** Closed: commit 57fc597 cites Peng et al. 2018 in place of Plotkin 2014 (D3). Peng et al. define the data steward role and the knowledge it needs (Table 3).

**Table 1 and the appendices: wrong facts and broken links**

15–19 are closed. Commit b9eb393 applied the proposed wording for each row (A1-1.2a, A1-1.4a, A1-2.1a, A1-2.3a, A1-4.1a, A1-4.3d, A1-5.2a, A1-5.3c, A1-6.1a, A1-6.2a, A1-6.4a–c, A1-7.1b, A2-02 and A2-25), and the ledger marks each one supported. A2-04 needed no change. The same commit also added the Yukon Chinook Zenodo example (A1-5.3e, supported) and the IYS dataset DOI (A1-6.4b), linked A2-01 and A2-21 straight to their redirect targets, and marked the Salmon Domain Ontology, the Salmon Data Package and metasalmon "in development".

- Closed on 2026-12-12: **A1-2.2a.** Brett accepted the proposed wording: "…, illustrating how established public data infrastructure can make a dataset discoverable and reused."
- Closed: **T1-18.** Commit 4c5d66b changed "Ontological" to "Ontology", as the linked SSSOM page has it.

**Metadata and APA 7** (details in `references.csv`)

Commits ee6aa0a and f8ed21a applied 20, 21, 22 and 25 in full, and 23 in part. The reference check was run again afterwards: the only differences left are format-only ("Article 43" against the registry's "43"), and the DataCite records for the two NPAFC articles have no pages.

20. **`ward_surveyjoin_2025`.** Closed: the bib cites PeerJ 13, Article e19964.
21. **Missing parts of references.** Closed: the Montenegro subtitle, the Diack and Johnson page ranges and the Carroll article numbers are in. Pandoc maps no bib field to the CSL article number, so the article numbers are in `pages = {Article N}`.
22. **Format problems.**
    - Groot and Margolis: closed. They are editors, and the URL and page count are gone. The Open Library record matches.
    - `pacificsalmonassess2026`: closed in commit f8ed21a, which replaces a8de5d8. The URL pins commit 2cacba4 (2026-08-31), the head of main when the ledger checked it on 2026-12-10, so U05 and U07 hold at the cited commit. The year is 2026, and there is no retrieval date, because a pinned commit does not change. The author stays the GitHub organization name, as the repository shows it.
23. **Fragile URLs.**
    - Marmorek et al. 2011 and Peterman and Dorner 2011: closed. Both point to the Library and Archives Canada copies. curl cannot check them (a self-signed certificate in the chain), so the appendix review session opened both in the app's browser: each is a PDF of the right report.
    - Still open: Earth Economics points to a PSC "preview_files" address. No stable URL is known.
24. **Uncited bib entries.** 20 of the 59 entries in `references.bib` are not cited, so they do not render. Commit 57fc597 added 7 of them, and Inman 2021 and GO FAIR are among those. Some fit a gap, but each one costs a reference slot:
    - `fnigc_ocap_2022`: the CARE sentence;
    - `data_citation_synthesis_group_2014_jddcp` and `cousijn2018`: Table 1, "Encourage dataset citation".
25. **Lowercased proper nouns.** Closed: braces protect the proper nouns in all 8 titles, and Roche et al. 2020 has a capital after the colon. Quarto's own pandoc (3.6.3) already kept the capitals; the braces protect the titles from a later pandoc (3.11 lowercases them). With pandoc 3.11, Wilkinson et al. 2016 renders "The FAIR guiding principles…", which is correct APA sentence case.


## Papers the manuscript should consider citing

From `literature-gaps.csv`, which gives the passage for each. Commit 57fc597 added items 1, 2, 3, 5, 10 and 11 (Michener and Jones, Gomes et al., Cannon et al., Lin et al., K. Connors et al. and Katz et al.). Every DOI resolved at Crossref or DataCite. The agent read 10 of these 11 in full. Only Mons 2018 was not read. Coauthors of this paper appear among the authors of four of them, which a reviewer may notice: Connors et al. 2026 (Peacock, Hertz and Carturan), Katz et al. 2019 (Barnas), and Michener and Jones 2012 and Hampton et al. 2017 (Jones). The second author of Michener and Jones 2012 is Matthew B. Jones of NCEAS. Check the other names. Change the titles to sentence case before you use them.

1. **Michener and Jones 2012** (read, the author copy on eScholarship). For "Each uses its own domain-specific conventions, workflows, standards, and metadata…" (Fragmented Data Landscapes), which has no citation now. It says that ecological data differ partly because of "a lack of standard protocols for acquiring, organizing and describing data" and cultural differences across disciplines (p. 86). It also says that disciplines have "very different cultures with respect to data sharing, development and adoption of standards" (Box 3, p. 91). Four of the paper's own references cite it. Caveat: it is about ecology in general.
2. **Gomes et al. 2022** (read). For the end of the Challenge 3 sentence: "conditions that persist in many data environments today". It does not support the claim about Peterman's contributors, so put the citation at the end of the sentence.
3. **Cannon et al. 2024** (read). For the CARE sentence ("CARE principles are particularly salient in salmon data contexts…"): add it to the two sources there. It also describes the tension between open data and data sovereignty (C26), and First Nations' distrust of DFO when DFO withheld data (the sentence on trust). It covers British Columbia only.
4. **Roche et al. 2015** (read; partly fits). It shows that 64% of studies archived their data in a way that prevented reuse. That supports "usable", but not "findable", in "data that are not findable or usable…". It fits better the sentence on biologists who act as "*de facto* data stewards without training".
5. **Lin et al. 2020** (read). For "route suitable datasets through trusted repositories" (Framework for Action). It can replace `coretrustseal_2022_requirements` in Appendix 1 ("requires more than file hosting"), because it names CoreTrustSeal as one certification route.
6. **Yenni et al. 2019** (read). For the Best Practice 5 remedy in Challenge 2 (versioned releases). Caveat: each release gets a Zenodo DOI, but analysts do not get the data through an API. It also fits Appendix 1 sections 5.3 and 5.5 and Table 1 row 5.
7. **Mons 2018** (a closed book; not read). For C39.
8. **Hampton et al. 2017** (read). For "support and upskill biologists" (Discussion) and the Appendix 2 training roadmap. It does not discuss a data-steward role.
9. **Robinson-Garcia et al. 2017** (read, the accepted manuscript on arXiv). For "These counts are a partial trace…" (Framework for Action): many DataCite records lack values in many fields. Cite it for the kind of gap, not for current figures, because its records are from 2016.
10. **K. Connors et al. 2026** (read; partly fits). For the Lack of Institutional Support paragraph, it is about access to DFO data more than support for stewardship work. It fits the first Fragmented Data Landscapes paragraph fully: key DFO datasets are spread across many portals, under inconsistent policies.
11. **Katz et al. 2019** (read; found by a manual search). For "**Deep interoperability** demands precise definitions…" (Framework for Action), which has no citation now. The same 49,619 salmon habitat-restoration records gave different answers under three classifications. It also fits the first Fragmented Data Landscapes paragraph. Caveat: these are restoration project records, not fish data.

The paper already covers CARE and Indigenous data sovereignty, FAIR basics, the decline in monitoring, and the rebuilds of the stock-recruitment dataset well.
