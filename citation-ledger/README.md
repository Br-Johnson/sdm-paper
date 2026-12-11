# Citation ledger

This folder records a claim-by-claim check of the manuscript's citations: the main text, Table 1, Box 1 and the appendices. Each claim was checked against the passage in its source that supports it. The check ran on 2026-12-10 against commit d0ab986. The quotes were checked again against commit cb331c0, which gives the paper its new title, "Practical Data Stewardship for Fisheries: Lessons from Salmon". An agent resolved the sources and wrote the verdicts, and no person has checked them yet. A person should review every verdict other than "supported" before acting on it.

## Files

- `claims.csv`: one row for each cited claim in the main text (C01–C42) and for each uncited claim that needs a source (U01–U13). Each row gives the section, the exact manuscript text, the citation keys, the verdict and the proposed fix.
- `evidence.csv`: the supporting passage for each claim and key (25 words or fewer), with its page or section and how much of the source was read.
- `appendix-claims.csv`: the Table 1 claims (T1-…) and the Appendix 1–2 claims (A1-…, A2-…), each checked against the page it links.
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
| Main text, cited (C01–C42, and U11 since commit 77477c0) | 31 | 8 | 1 | 3 | – |
| Main text, uncited (the other 12 U rows) | – | – | – | – | 12 |
| Table 1 (15) | 15 | 0 | 0 | 0 | – |
| Appendix 1 (70) | 50 | 9 | 4 | 7 | – |
| Appendix 2 (21) | 20 | 0 | 1 | 0 | – |

- All 161 manuscript quotes occur in the current text (1 differs only in punctuation).
- All 163 quoted source passages occur in the cached source texts (22 only after punctuation and spacing are normalized).
- Box 1 has no citations.
- The OKF bundle passes `okf-check.py` with the commons schema (9 cards, 0 errors).
- `ledger_check.py --from-card` passes 7 cards and fails 2 (Appendix 1 and Appendix 2). The failures are 9 sources that have no passage to quote:
  - 7 sources that could not be opened: ISO 9241-210, the ISO 19115 page, the NOAA handbook, FWS 274 FW 1, and the three broken links in problem 18;
  - the gbif.org and ror.org home pages, which block scripts. The GBIF and ROR APIs confirmed both organizations.

## Limitations you can fix

The agent could not read every source. Each row says what was read and what you can do. Save each PDF in `~/Downloads` with the file name given, then tell the agent. It copies the files into `private/` and checks the claims again.

**Sources read only in part, or not read**

| Source | What was read | Claims | What you can do |
|---|---|---|---|
| Volk et al. 2014 | Abstract only. Closed at Springer, and the NOAA repository has no copy. | C21 (partly supported) | Save the PDF as `volk2014.pdf`. Katie Barnas, a coauthor of this paper, appears to be one of its authors, so ask her. |
| Montenegro 2019 | Abstract only. Closed at Emerald. | C34 (partly supported) | Save the PDF as `montenegro2019.pdf`. |
| Jennings et al. 2023 | The Nature page, which may be partial. Closed. | C24 | Save the PDF as `jennings2023a.pdf`. |
| Price and Moore 2026 | Abstract only. Closed at the publisher. | C01 (other sources support it) | Low priority: save the PDF as `price_moore_2026_policy_to_practice.pdf`. |
| Plotkin 2014 | Not read (a book) | C29, C39 | Give the agent the pages from a library copy, or replace the book (problem 14). |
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

- C13: a source, or your own knowledge, for "no formal plan existed for sustaining or updating the dataset".
- U09: a source for "landslides caused by deforestation", or drop the example.
- A1-2.2a: the Salmon Data Library view counts for the Zenodo comparison.
- A1-6.3b, A1-6.5a and A1-6.5b: confirm that these are your own recommendations.
- Data and Code Availability: archive a release and give its DOI (problem 13).

**The literature search**

- The search used OpenAlex, Crossref and DataCite only. The agent has no access to Web of Science, Scopus or Google Scholar. A manual search of the NOAA repository found a salmon data paper that the search had missed (Katz et al. 2019, *Ecosphere*). Run a Web of Science or Scopus search and export the results as RIS or CSV, so that the agent can screen them.
- Grey literature is under-covered: DFO research documents, NPAFC bulletins, PSC technical reports and agency data strategies. Ask your coauthors which reports a reviewer would expect to see.
- The agent read 8 of the top 10 candidates, and Katz et al. 2019, in full (see the last section). Michener and Jones 2012 is free on eScholarship, but the site blocks scripts: save it as `michener_jones_2012.pdf`, or ask Matt Jones. The other 31 candidates were judged from abstracts, and 2 of them from titles only. 26 of the 31 are open access, so the agent can read them in full. The other 5 are closed: Broman and Woo 2018, Poisot et al. 2019, Hughes et al. 2017, Mueter et al. 2002 and Dorner et al. 2008.

## Critical: the reference limit

*Fisheries* allows a Perspective no more than 40 references (General Instructions, "Feature and Perspective"). The manuscript cites 39: 36 in the main text and 3 only in Appendix 1. Each fix below that adds a reference therefore needs a swap or a removal. These options keep the count the same:

- **Swaps.** Replace a web page with a peer-reviewed source in the same place: Lin et al. 2020 (TRUST) for `coretrustseal_2022_requirements`, O'Brien et al. 2024 for `LocalContexts2025`, and Mons et al. 2017 for `gofair_a12_auth`.
- **Removals.** Change these web pages and standards to in-text URLs: `streamnet_cap_about` or `streamnet_funding` (they are in the same sentence), `iso9241_210_2019` and `streamnet_des_2024_1` (both only in Appendix 1), and `noauthor_fraser_2025`.
- **Ask the editor.** Ask whether references in supplementary material count toward the 40.

## Problems, most serious first

Each item gives the claim ID, the exact text and the fix. The full fix wording is in `claims.csv` or `appendix-claims.csv`.

**Claims that their sources do not fully support**

1. **C05 (Case Study).** Text: "found common trends in declining productivity across the North American range of Sockeye Salmon" [@peterman2012].
   - Problem: productivity declined from Washington to the Yakutat Peninsula. In most of central and western Alaska it "generally either increased or remained stable" (full text, Results and discussion; TR10 p. 2).
   - Fix: "…found declining productivity from Washington through British Columbia and Southeast Alaska to the Yakutat Peninsula, but not in central and western Alaska".
2. **C23.** Text: "how data are managed is as important as the data themselves" [@wilkinson2016; @diack2024].
   - Problem: neither source says this.
   - Fix: "good data management is the key conduit to discovery [@wilkinson2016], and data management practices have not permeated deeply into salmon research culture [@diack2024]".
3. **C21.** Text: "systemic lack of support for data stewardship in natural resources management" [@volk2014; @diack2024].
   - Problem (Volk et al.: abstract only): Volk et al. report problems with data sharing (unclear requests, poor documentation), not a lack of institutional support. Diack et al. support the salmon part.
4. **C40 (Discussion).** Text: "institutionalizing data stewardship roles ensures long-term capacity for data governance, quality control, and interoperability" [@roche2020].
   - Problem: Roche et al. describe Canada's Data Strategy Roadmap and a Chief Data Steward. They do not discuss quality control or interoperability.
   - Fix: limit the claim to governance and capacity, and drop "ensures".
5. **C13 (Challenge 3).** Text: "no formal plan existed for sustaining or updating the dataset" [@peterman2011].
   - Problem: TR10 recommends a formal working group (pp. 4, 66), but it does not say that no plan existed.
6. **C31.** Text: "complex jurisdictional and cultural boundaries" [@ward_surveyjoin_2025].
   - Problem: Ward et al. discuss jurisdiction, not culture.
   - Fix: drop "and cultural", or add a source for it.
7. **C34.** Text: "enforce access restrictions via repository user roles" [@LocalContexts2025; @montenegro2019].
   - Problem (Montenegro: abstract only): both sources support recording rights in metadata. Neither discusses user roles.
   - Fix: present the user-roles part as the authors' recommendation.
8. **C27 (Consequences of Poor Data Stewardship).** Text: "large-scale adaptive management urgently needed".
   - Problem: both sources were read in full, and neither says this. Bull et al. call for immediate action and stronger links between data, models and policies (p. 1445), but they never use the word "adaptive". Marmorek et al. 2011 only ask whether "rigorous adaptive management approaches" are feasible (p. 107).
   - Fix: drop "adaptive" ("…large-scale management responses urgently needed…"), which Bull et al. support, or cite a source that makes this call.
9. **C26 (Lack of Institutional Support).** Text: "these principles can seemingly be at odds with each other where implementing both presents an inherent challenge" [@tattersall_2025_ids_open_data].
   - Problem (now read in full): Tattersall et al. tie FAIR to open data and CARE to Indigenous data sovereignty, and they describe "possible tensions" between the two (abstract). That supports "seemingly at odds". But they also say that both "can be implemented iteratively" (p. 2667), so "an inherent challenge" overstates the source.
   - Fix: "…these principles can seemingly be at odds with each other, and implementing both takes deliberate effort". Tattersall et al. also support the next sentence, on trust (p. 2664), so cite them there too. Cannon et al. 2024 describe the same tension (see the papers to consider, item 3).

**Wrong or missing citations**

10. **C24.** CARE is cited to Carroll et al. 2019, which only announces the principles.
    - Fix: cite [@carroll2020], which is already in the bib, with [@jennings2023a].
11. **C37 (Discussion).** Text: "as noted by reports to the Cohen Commission".
    - Problem: Marmorek et al. 2011, now read in full, support the claim (p. 15 and the Executive Summary). But "reports" is plural, and only one report is cited.
    - Fix: add [@peterman2011] (Cohen Commission Technical Report 10, p. 67), or write "a report".
12. **Uncited factual claims.** These fixes use sources that are already in the bib:
    - U01: [@diack2024], p. 63;
    - U03: [@peterman2011], p. 16;
    - U05 and U07: [@pacificsalmonassess2026];

    These claims need a new source:
    - U02: "ad hoc responsibilities rather than core management functions". Mons 2018 or Wendelborn et al. 2023 could fit;
    - U06: "the original data contributors often lacked incentives…". TR10 does not say this. Gomes et al. 2022 (read in full) supports only the closing clause, "conditions that persist in many data environments today". Present the first part as the authors' view, or find a source for it;
    - U08: "largely funded through project-based grants". Mons 2020 could fit;
    - U09: "landslides caused by deforestation". No candidate was found;
    - U10: "often not accounted for". TR10 p. 67 shows the effort in one case;
    - U12: "diffuse and undervalued". Gomes et al. 2022, Hampton et al. 2017 or Mons 2018 could fit.

    U04 is general knowledge, so a citation is optional. U13, the DataCite audit, is the authors' own analysis, and its figures match the repository data. U11 is done: commit 77477c0 cites Ward et al. and drops the other examples.
13. **Data Availability and Code Availability.** Both say that the data and code are "included in this repository" but give no URL or DOI, so a reader of the article cannot find them. The journal asks authors to "indicate how they may be accessed" (General Instructions, "Data Availability").
    - Fix: archive a release (for example, on Zenodo) and cite it. This adds one reference.
14. **C39.** Plotkin 2014 (not read), a book about corporate data governance, supports "the emergence of the data steward as a professional role".
    - Fix: a research-data source fits better, for example Mons 2018.

**Table 1 and the appendices: wrong facts and broken links**

15. **A1-6.1a.** Text: "All data accessible through the NPAFC data catalog are licensed under Creative Commons Attribution 4.0".
    - Problem: 87 of 89 datasets have this licence. The other 2 are CC0.
    - Fix: "Nearly all…".
16. **A1-6.4a and A1-6.4b.**
    - Problem: "Highlights of the 2022 International Year of the Salmon Pan-Pacific Winter Expedition" is the title of one article in NPAFC Bulletin 7, not the title of the Bulletin. Also, "began citing datasets" is not shown.
    - Fix: replace the sentence with the wording in the CSV.
17. **A1-4.3d.** Text: "The Fish Passage Center has defined metadata that can be used across" ODFW and WDFW.
    - Problem: the Fish Passage Center publishes one metadata document for its compiled counts.
18. **Broken links.**
    - A1-5.2a and A1-6.2a: the NPAFC dataset link with `?local=en` returns HTTP 404. Drop `?local=en`.
    - A1-5.3c (`bookdown.org/salmonwatersheds/1_nuseds_collation/`) returns HTTP 403. Use the GitHub Pages copy.
    - A2-02 (`gida-global.org/care`) returns HTTP 404. Use `gida-global.org/careprinciples`.
19. **Wording fixes for partly supported rows:**
    - A1-1.2a (the NWIFC site);
    - A1-1.4a (InPort roles);
    - A1-2.1a (the OBIS dataset);
    - A1-2.3a (DFO hosting guidance);
    - A1-4.1a (the PSF submission form);
    - A1-6.4c (the concept DOI against version 3).

**Metadata and APA 7** (details in `references.csv`)

20. **`ward_surveyjoin_2025`.** It cites the bioRxiv preprint, but the paper is now published.
    - Fix: cite PeerJ 13, e19964, https://doi.org/10.7717/peerj.19964.
21. **Missing parts of references:**
    - Montenegro 2019: the subtitle is missing (": The TK labels as a tool to promote Indigenous data sovereignty");
    - Diack et al. 2024: pages 61–76;
    - Johnson et al. 2024: pages 51–60;
    - Inman et al. 2021: Article 26;
    - Carroll et al. 2020: Article 43;
    - Carroll et al. 2021: 8(1), Article 108.
22. **Format problems:**
    - Groot and Margolis: mark them as editors ("(Eds.)"), and drop the Google Books URL and "Pages: 602";
    - GO FAIR: remove "Web page." and update the URL to www.gofair.foundation. The page has no date, so it needs a retrieval date, but the access date is in a bib note, which does not render. Move the date to `urldate`;
    - Roche et al.: capitalize the word after the colon;
    - `pacificsalmonassess2026`: the author is a GitHub organization handle, and the repository has no release. Name a commit, or add a retrieval date. Its `urldate` does not render, because `apa.csl` prints a retrieval date only for an entry with no date.
23. **Fragile URLs:**
    - the Marmorek URL returns HTTP 500, and Peterman and Dorner 2011 points to a third-party copy. Library and Archives Canada keeps both reports, and `references.csv` gives the URLs;
    - Earth Economics points to a PSC "preview_files" address.
24. **Uncited bib entries.** 12 entries in `references.bib` are not cited, so they do not render. Some fit a gap, but each one costs a reference slot:
    - `fnigc_ocap_2022`: the CARE sentence;
    - `data_citation_synthesis_group_2014_jddcp` and `cousijn2018`: Table 1, "Encourage dataset citation".

## Papers the manuscript should consider citing

From `literature-gaps.csv`, which gives the passage for each. Every DOI resolved at Crossref or DataCite. The agent read 9 of these 11 in full. Coauthors of this paper appear among the authors of four of them, which a reviewer may notice: Connors et al. 2026 (Peacock, Hertz and Carturan), Katz et al. 2019 (Barnas), and Michener and Jones 2012 and Hampton et al. 2017 (Jones). Check that the names are the same people. Change the titles to sentence case before you use them.

1. **Michener and Jones 2012** (not read; see "The literature search"). For the domain-specific conventions in Fragmented Data Landscapes. Four of the paper's own references cite it.
2. **Gomes et al. 2022** (read). For the end of the Challenge 3 sentence: "conditions that persist in many data environments today". It does not support the claim about Peterman's contributors, so put the citation at the end of the sentence.
3. **Cannon et al. 2024** (read). For the CARE sentence ("CARE principles are particularly salient in salmon data contexts…"): add it to the two sources there. It also describes the tension between open data and data sovereignty (C26), and First Nations' distrust of DFO when DFO withheld data (the sentence on trust). It covers British Columbia only.
4. **Roche et al. 2015** (read; partly fits). It shows that 64% of studies archived their data in a way that prevented reuse. That supports "usable", but not "findable", in "data that are not findable or usable…". It fits better the sentence on biologists who act as "*de facto* data stewards without training".
5. **Lin et al. 2020** (read). For "route suitable datasets through trusted repositories" (Framework for Action). It can replace `coretrustseal_2022_requirements` in Appendix 1 ("requires more than file hosting"), because it names CoreTrustSeal as one certification route.
6. **Yenni et al. 2019** (read). For the Best Practice 5 remedy in Challenge 2 (versioned releases). Caveat: each release gets a Zenodo DOI, but analysts do not get the data through an API. It also fits Appendix 1 sections 5.3 and 5.5 and Table 1 row 5.
7. **Mons 2018** (a closed book; not read). For C39.
8. **Hampton et al. 2017** (read). For "support and upskill biologists" (Discussion) and the Appendix 2 training roadmap. It does not discuss a data-steward role.
9. **Robinson-Garcia et al. 2017** (read, the accepted manuscript on arXiv). For "These counts are a partial trace…" (Framework for Action): many DataCite records lack values in many fields. Cite it for the kind of gap, not for current figures, because its records are from 2016.
10. **K. Connors et al. 2026** (read; partly fits). For "a systemic lack of support", it is about access to DFO data more than support for stewardship work. It fits the first Fragmented Data Landscapes paragraph fully: key DFO datasets are spread across many portals, under inconsistent policies.
11. **Katz et al. 2019** (read; found by a manual search). For "**Deep interoperability** demands precise definitions…" (Framework for Action), which has no citation now. The same 49,619 salmon habitat-restoration records gave different answers under three classifications. It also fits the first Fragmented Data Landscapes paragraph. Caveat: these are restoration project records, not fish data.

The paper already covers CARE and Indigenous data sovereignty, FAIR basics, the decline in monitoring, and the rebuilds of the stock-recruitment dataset well.
