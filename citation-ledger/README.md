# Citation ledger

This folder records a claim-by-claim check of the manuscript's citations: the main text, Table 1, Box 1 and the appendices. Each claim was checked against the passage in its source that supports it. The check ran on 2026-12-10, against commit d0ab986. An agent resolved the sources and wrote the verdicts, and no person has checked them yet. A person should review every verdict other than "supported" before acting on it.

## Files

- `claims.csv`: one row for each cited claim in the main text (C01–C42) and for each uncited claim that needs a source (U01–U13). Each row gives the section, the exact manuscript text, the citation keys, the verdict and the proposed fix.
- `evidence.csv`: the supporting passage for each claim and key (25 words or fewer), with its page or section and how much of the source was read.
- `appendix-claims.csv`: the Table 1 claims (T1-…) and the Appendix 1–2 claims (A1-…, A2-…), each checked against the page it links.
- `references.csv`: one row for each `references.bib` entry. It gives whether the entry is cited, its DOI and registry record, metadata that differs from the registry, how much of the source was read, and the APA problem with its fix. `reference-check.json` is the raw registry output.
- `literature-gaps.csv`: 41 papers that the manuscript does not cite but could, ranked as should cite (10), consider (17) and optional (14). Each row gives the sentence the paper fits, its DOI and the evidence for it.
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
| Main text, cited (C01–C42) | 27 | 10 | 1 | 4 | – |
| Main text, uncited (U01–U13) | – | – | – | – | 13 |
| Table 1 (15) | 15 | 0 | 0 | 0 | – |
| Appendix 1 (70) | 50 | 9 | 4 | 7 | – |
| Appendix 2 (21) | 20 | 0 | 1 | 0 | – |

- All 161 manuscript quotes occur in the current text (1 differs only in punctuation).
- All 157 quoted source passages occur in the cached source texts (18 only after punctuation and spacing are normalized).
- Box 1 has no citations.
- The OKF bundle passes `okf-check.py` with the commons schema (9 cards, 0 errors).
- `ledger_check.py --from-card` passes 3 cards and fails 6. The failures are 10 sources that have no passage to quote:
  - 8 sources that could not be opened: Marmorek et al. 2011, ISO 9241-210, the ISO 19115 page, the NOAA handbook, FWS 274 FW 1, and the three broken links in problem 19;
  - the gbif.org and ror.org home pages, which block scripts. The GBIF and ROR APIs confirmed both organizations.

## Critical: the reference limit

*Fisheries* allows a Perspective no more than 40 references (General Instructions, "Feature and Perspective"). The manuscript cites 39: 36 in the main text and 3 only in Appendix 1. Each fix below that adds a reference therefore needs a swap or a removal. These options keep the count the same:

- **Swaps.** Replace a web page with a peer-reviewed source in the same place: Lin et al. 2020 (TRUST) for `coretrustseal_2022_requirements`, O'Brien et al. 2024 for `LocalContexts2025`, and Mons et al. 2017 for `gofair_a12_auth`.
- **Removals.** Change these web pages and standards to in-text URLs: `streamnet_cap_about` or `streamnet_funding` (they are in the same sentence), `iso9241_210_2019` and `streamnet_des_2024_1` (both only in Appendix 1), and `noauthor_fraser_2025`.
- **Ask the editor.** Ask whether references in supplementary material count toward the 40.

## Problems, most serious first

Each item gives the claim ID, the exact text and the fix. The full fix wording is in `claims.csv` or `appendix-claims.csv`.

**Claims that their sources do not support**

1. **C05 (Case Study).** Text: "found common trends in declining productivity across the North American range of Sockeye Salmon" [@peterman2012].
   - Problem: productivity declined from Washington to the Yakutat Peninsula. In central and western Alaska it increased (the abstract; TR10 p. 2).
   - Fix: "…found declining productivity from Washington through British Columbia and Southeast Alaska to the Yakutat Peninsula, but not in central and western Alaska".
2. **C26 (Lack of Institutional Support).** Text: "these principles can seemingly be at odds with each other" [@tattersall_2025_ids_open_data].
   - Problem: the source describes a tension between open data and Indigenous data sovereignty, not between FAIR and CARE. The sentence also conflicts with the paper's own point that FAIR does not require openness.
   - Fix: "open-data expectations and Indigenous data sovereignty can pull in different directions".
3. **C23.** Text: "how data are managed is as important as the data themselves" [@wilkinson2016; @diack2024].
   - Problem: neither source says this.
   - Fix: "good data management is the key conduit to discovery [@wilkinson2016], and data management practices have not permeated deeply into salmon research culture [@diack2024]".
4. **C21.** Text: "systemic lack of support for data stewardship in natural resources management" [@volk2014; @diack2024].
   - Problem: Volk et al. report problems with data sharing (unclear requests, poor documentation), not a lack of institutional support. Diack et al. support the salmon part.
5. **C40 (Discussion).** Text: "institutionalizing data stewardship roles ensures long-term capacity for data governance, quality control, and interoperability" [@roche2020].
   - Problem: Roche et al. describe Canada's Data Strategy Roadmap and a Chief Data Steward. They do not discuss quality control or interoperability.
   - Fix: limit the claim to governance and capacity, and drop "ensures".
6. **C13 (Challenge 3).** Text: "no formal plan existed for sustaining or updating the dataset" [@peterman2011].
   - Problem: TR10 recommends a formal working group (pp. 4, 66), but it does not say that no plan existed.
7. **C31.** Text: "complex jurisdictional and cultural boundaries" [@ward_surveyjoin_2025].
   - Problem: Ward et al. discuss jurisdiction, not culture.
   - Fix: drop "and cultural", or add a source for it.
8. **C34.** Text: "enforce access restrictions via repository user roles" [@LocalContexts2025; @montenegro2019].
   - Problem: both sources support recording rights in metadata. Neither discusses user roles.
   - Fix: present the user-roles part as the authors' recommendation.
9. **C27 and C29.** Only part of each claim was checked:
   - C27: Bull et al. (abstract only) do not mention "adaptive management", and Marmorek et al. 2011 could not be read.
   - C29: only Peng et al. could be read. They support the roles part of the definition of data stewardship.
10. **C22.** Text: "repeated calls for coordinated, multi-agency data collection".
    - Problem: Diack et al. make one call, and Marmorek et al. 2011 could not be read.
    - Fix: add [@peterman2011] (p. 66) as a second call.

**Wrong or missing citations**

11. **C24.** CARE is cited to Carroll et al. 2019, which only announces the principles.
    - Fix: cite [@carroll2020], which is already in the bib, with [@jennings2023a].
12. **C37.** Text: "as noted by reports to the Cohen Commission".
    - Problem: only one report is cited (`marmorek2011`). No open copy of it was found, and its URL returns HTTP 500.
    - Fix: add [@peterman2011] (Cohen Commission Technical Report 10, p. 67), or write "a report".
13. **Uncited factual claims.** These fixes use sources that are already in the bib:
    - U01: [@diack2024], p. 63;
    - U03: [@peterman2011], p. 16;
    - U05 and U07: [@pacificsalmonassess2026];
    - U11: [@ward_surveyjoin_2025] for the trawl surveys. The invertebrate and water-quality examples need sources, or remove them.

    These claims need a new source:
    - U02: "ad hoc responsibilities rather than core management functions". Mons 2018 or Wendelborn et al. 2023 could fit;
    - U06: "the original data contributors often lacked incentives…". TR10 does not say this. Gomes et al. 2022 fits;
    - U08: "largely funded through project-based grants". Mons 2020 could fit;
    - U09: "landslides caused by deforestation". No candidate was found;
    - U10: "often not accounted for". TR10 p. 67 shows the effort in one case;
    - U12: "diffuse and undervalued". Gomes et al. 2022, Hampton et al. 2017 or Mons 2018 could fit.

    U04 is general knowledge, so a citation is optional. U13, the DataCite audit, is the authors' own analysis, and its figures match the repository data.
14. **Data Availability and Code Availability.** Both say that the data and code are "included in this repository" but give no URL or DOI, so a reader of the article cannot find them. The journal asks authors to "indicate how they may be accessed" (General Instructions, "Data Availability").
    - Fix: archive a release (for example, on Zenodo) and cite it. This adds one reference.
15. **C39.** Plotkin 2014, a book about corporate data governance, supports "the emergence of the data steward as a professional role".
    - Fix: a research-data source fits better, for example Mons 2018.

**Table 1 and the appendices: wrong facts and broken links**

16. **A1-6.1a.** Text: "All data accessible through the NPAFC data catalog are licensed under Creative Commons Attribution 4.0".
    - Problem: 87 of 89 datasets have this licence. The other 2 are CC0.
    - Fix: "Nearly all…".
17. **A1-6.4a and A1-6.4b.**
    - Problem: "Highlights of the 2022 International Year of the Salmon Pan-Pacific Winter Expedition" is the title of one article in NPAFC Bulletin 7, not the title of the Bulletin. Also, "began citing datasets" is not shown.
    - Fix: replace the sentence with the wording in the CSV.
18. **A1-4.3d.** Text: "The Fish Passage Center has defined metadata that can be used across" ODFW and WDFW.
    - Problem: the Fish Passage Center publishes one metadata document for its compiled counts.
19. **Broken links.**
    - A1-5.2a and A1-6.2a: the NPAFC dataset link with `?local=en` returns HTTP 404. Drop `?local=en`.
    - A1-5.3c (`bookdown.org/salmonwatersheds/1_nuseds_collation/`) returns HTTP 403. Use the GitHub Pages copy.
    - A2-02 (`gida-global.org/care`) returns HTTP 404. Use `gida-global.org/careprinciples`.
20. **Wording fixes for partly supported rows:**
    - A1-1.2a (the NWIFC site);
    - A1-1.4a (InPort roles);
    - A1-2.1a (the OBIS dataset);
    - A1-2.3a (DFO hosting guidance);
    - A1-4.1a (the PSF submission form);
    - A1-6.4c (the concept DOI against version 3).

**Metadata and APA 7** (details in `references.csv`)

21. **`ward_surveyjoin_2025`.** It cites the bioRxiv preprint, but the paper is now published.
    - Fix: cite PeerJ 13, e19964, https://doi.org/10.7717/peerj.19964.
22. **Missing parts of references:**
    - Montenegro 2019: the subtitle is missing (": The TK labels as a tool to promote Indigenous data sovereignty");
    - Diack et al. 2024: pages 61–76;
    - Johnson et al. 2024: pages 51–60;
    - Inman et al. 2021: Article 26;
    - Carroll et al. 2020: Article 43;
    - Carroll et al. 2021: 8(1), Article 108.
23. **Format problems:**
    - Groot and Margolis: mark them as editors ("(Eds.)"), and drop the Google Books URL and "Pages: 602";
    - GO FAIR: remove "Web page." and update the URL to www.gofair.foundation. The page has no date, so it needs a retrieval date, but the access date is in a bib note, which does not render. Move the date to `urldate`;
    - Roche et al.: capitalize the word after the colon;
    - `pacificsalmonassess2026`: the author is a GitHub organization handle, and the repository has no release. Name a commit, or add a retrieval date. Its `urldate` does not render, because `apa.csl` prints a retrieval date only for an entry with no date.
24. **Fragile URLs:**
    - the Marmorek URL returns HTTP 500;
    - Peterman and Dorner 2011 points to a third-party copy;
    - Earth Economics points to a PSC "preview_files" address.
25. **Uncited bib entries.** 12 entries in `references.bib` are not cited, so they do not render. Some fit a gap, but each one costs a reference slot:
    - `fnigc_ocap_2022`: the CARE sentence;
    - `data_citation_synthesis_group_2014_jddcp` and `cousijn2018`: Table 1, "Encourage dataset citation".

## Papers the manuscript should consider citing

From `literature-gaps.csv`. Every DOI resolved at Crossref or DataCite. The candidates were judged from their abstracts or titles, and none was read in full. Change the titles to sentence case before you use them.

1. **Michener and Jones 2012.** For the domain-specific conventions in Fragmented Data Landscapes. Four of the paper's own references cite it.
2. **Gomes et al. 2022.** For U06, the missing incentives for contributors.
3. **Cannon et al. 2024.** For the CARE sentence. It is salmon-specific work on Indigenous data sovereignty, and its absence is the gap that a reviewer is most likely to raise on that theme.
4. **Roche et al. 2015.** For "data that are not findable or usable…".
5. **Lin et al. 2020.** For trusted repositories. It can be a swap.
6. **Yenni et al. 2019.** For versioned releases of data that are updated regularly.
7. **Mons 2018.** For C39.
8. **Hampton et al. 2017.** For training and upskilling biologists.
9. **Robinson-Garcia et al. 2017.** For what DataCite metadata can show (U13).
10. **K. Connors et al. 2026.** Recent Pacific salmon evidence for "a systemic lack of support".

The paper already covers CARE and Indigenous data sovereignty, FAIR basics, the decline in monitoring, and the rebuilds of the stock-recruitment dataset well.

## Not checked

- **Sources with no open copy:**
  - Marmorek et al. 2011 (Cohen Commission Technical Report 6);
  - National Research Council 2007 (the publisher blocks scripts);
  - Plotkin 2014 and Groot and Margolis 1991 (books);
  - ISO 9241-210 (a paywalled standard).
- **Fraser app:** it needs JavaScript, and its content was not read.
- **Abstract only** (no open full text could be fetched):
  - Atkinson et al. 2025;
  - Bull et al. 2022;
  - Montenegro 2019;
  - Peterman and Dorner 2012 (TR10 was read in full instead);
  - Price and Moore 2026;
  - Tattersall et al. 2025;
  - Volk et al. 2014.
- **Part of the text only:** Jennings et al. 2023.
- **Appendix pages that block scripts:**
  - the NOAA Data Management Handbook (A1-1.1c);
  - FWS policy 274 FW 1 (A1-1.4b);
  - the ISO 19115 page (A1-4.1-L1).

  The Wayback Machine shows that each page works in a browser.
- **Recommendations with no source:** A1-6.3b, A1-6.5a and A1-6.5b. The Zenodo views comparison in A1-2.2a is also not checked.
- **Literature search:** it used OpenAlex, Crossref and DataCite. It did not use Scopus, Web of Science or Google Scholar, so grey literature is under-covered.
