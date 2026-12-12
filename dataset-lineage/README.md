# Lineage of the Pacific sockeye stock–recruitment data set

This folder traces the multistock sockeye spawner–recruit data set from the SFU compilations of 1998–2002 to the DFO GitHub repository of 2026. For each version it records who made it, when, what changed, where it is held, what it came from and how it was looked after. Each fact has a source, a page or section locator and an evidence level in the tables and cards.

## Main lineage

1. **1998–2008.** Peterman's group at SFU builds a spawner–recruit database for sockeye, pink and chum (29 sockeye stocks in 1998). Dorner and Ruggerone update it for MALBEC, and Dorner et al. 2008 analyse 120 stocks of the three species.
2. **2010–2012.** Before its June 2010 workshop, the PSC sends all presenters productivity data for 18 Fraser stocks. For the Cohen Commission, Peterman and Dorner expand that set to 64 sockeye stocks in TR10 (2011), and ESSA reuses it in TR6 (2011). Peterman and Dorner 2012 names the data providers by stock number in its supplement. I found no data deposit for any of them.
3. **2015.** DFO (Ogden et al.) puts a quality-rated BC database on the Open Data portal, under the Open Government Licence and with no DOI, and says it replaces the Canadian part of the earlier sets. Ruggerone and Connors analyse 36 of the Peterman and Dorner stocks, with Fraser data from PSC staff, and deposit no data. Malick puts the pink and chum branch on Zenodo under CC0.
4. **2017–2021.** Brenner (ADF&G), Ruggerone, Connors and NCEAS staff for SASAP deposit merged brood tables on KNB: 48 to 51 stocks, 23 metadata versions and 7 DOIs; CR5RR9 is current. Most sources are agency staff, many of them through Brenner, Ruggerone, Connors and Irvine. None of the five sockeye metadata versions I read names Peterman and Dorner, TR10 or Ogden et al. One DOI in the chain, F1K64G94, resolves to the metadata of another data set.
5. **2020.** Malick cites F18S4N6X. Connors et al. cite F1891459 and say their data set is updated from Peterman and Dorner 2012. Their correction says the code was archived as version 1.1, but the Zenodo DOI that the paper cites still gives V1.0.0, and the fix is only on GitHub.
6. **2023–2026.** DFO's GitHub repository reuses the KNB source list and adds newer Alaska tables. It has no licence and no release, and I found no DOI.

## Files

- `timeline.csv`: 39 rows in date order, T01–T33 for versions and uses and C01–C06 for citing papers. `timeline.md` shows them as a Mermaid timeline.
- `edges.csv`: 43 typed edges between versions, sources and agents. `graph.md` shows them as a Mermaid graph.
- `okf/`: 17 cards in OKF 0.2, one for each main version or use. The KNB revisions of 2018 and early 2019 are in the `knb-2017` card, and the Zenodo releases are in the cards that cite them.
- `private/` is git-ignored and holds the source copies.

Evidence levels are `full-text` (read in the source), `excerpt` (read in a saved part of the source), `metadata` (a repository or registry record), `secondary` (reported by a later source), `abstract-only`, `data-comparison` (the data files were compared value by value; see `checks/`), `inferred`, `unverified` and `not-read`. The commons `okf-check.py` gives 17 concepts, 0 errors and 0 warnings on 2026-12-10; it ran in a local Python 3 virtual environment because `uv` fails in the sandbox. Both Mermaid diagrams render without errors in Mermaid 11.6.0, the version that Quarto 1.8.26 bundles (2026-12-10). The timeline is about 4,200 px wide, so zoom in to read it.

## Vocabulary

The Salmon Knowledge Commons has three relationship types (`supersedes`, `contradicts`, `depends_on`) and none for lineage, so the edges use W3C PROV terms. In the cards, `prov:wasRevisionOf` becomes `supersedes`, and `prov:wasDerivedFrom` and `prov:hadPrimarySource` become `depends_on`; each note names the PROV term. Ogden et al. replacing the Canadian part of Peterman and Dorner 2012 has no PROV term and uses `supersedes`. The `prov:wasAttributedTo` edges are in `edges.csv` only, because agents have no cards.

## Checks

`checks/compare-github-knb-brood-tables.R` compares the DFO GitHub sockeye table with the four KNB brood-table files, read from the Connors et al. 2020 release on GitHub at a fixed commit (KNB and Zenodo were not reachable from the sandbox). The 2019-07-16 file, which is the F1891459 data file, matches value for value for 48 of the 50 shared stocks (2026-12-12). This settles E34 and the data source of the Connors et al. 2020 release (T23). The release's V1.0.0 on Zenodo and V1.1.0 on GitHub differ only in five code files.

`checks/compare-ogden-knb-brood-tables.R` compares the Ogden et al. 2015 database with the same four KNB files. Brett downloaded the database from the Open Government Portal on 2026-12-12, and it is in `checks/ogden-2015/` under the Open Government Licence – Canada. KNB was not built from it (E20): the first KNB file's BC stocks are Fraser stocks from DFO and PSC staff, whose spawners match Ogden et al. in 807 of 919 stock-years and recruits in only 421 of 874, and the one stock later added from the three sources that came through J. Irvine, Owikeno, matches none of their values. Both versions drew on the same providers, and the KNB compilers went back to them rather than reuse the 2015 database.

## Gaps

| Source or question | What I read | What Brett can do |
|---|---|---|
| Connors et al. 2012, Conservation Letters 5:304–312 | Nothing; Ruggerone and Connors 2015 name it, with Peterman and Dorner 2012, for the details of their series | Save it to `~/Downloads` |
| Peterman et al. 1998, Pyper et al. 2001 and 2002, Mueter et al. 2002 and its erratum, Dorner et al. 2008 | Abstracts only | Save the PDFs to `~/Downloads` |
| Mantua et al. 2007, the MALBEC report (NPAFC Doc. 1060) | Nothing; the MALBEC update is known only from Ogden et al. 2015 (p. 1) | Save it to `~/Downloads` or give a URL |
| The 2010 PSC workshop data and the TR6 database | Both reports in full; neither states a data deposit | Ask PSC staff whether the 2010 workshop files are kept, and Library and Archives Canada whether it holds the Cohen Commission data |
| Candidate reuses C02–C06 | Titles only | Say which to check |
