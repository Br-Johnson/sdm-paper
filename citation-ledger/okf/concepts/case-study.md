---
type: Reference
title: "Citation check: Case study"
description: "Citation check of Case study: 22 supported, 1 not checked, 1 needs citation."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: peterman2011
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics"
    author: "Peterman and Dorner"
    published: "2011"
  - id: peterman2012
    resource: "https://doi.org/10.1139/f2012-063"
    title: "A widespread decrease in productivity of sockeye salmon (\\emphOncorhynchus nerka) populations in western North America"
    author: "Peterman and Dorner"
    published: "2012"
  - id: ogden2015
    resource: "https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf"
    title: "Productivity (recruits-per-spawner) data for sockeye, pink, and chum salmon from British Columbia"
    author: "Ogden et al."
    published: "2015"
  - id: brenner2017
    resource: "https://doi.org/10.5063/CR5RR9"
    title: "Sockeye salmon brood tables, northeastern Pacific, 1922–2016"
    author: "Brenner et al."
    published: "2017"
  - id: pacificsalmonassess2026
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/tree/2cacba409fcdda78018709134270b3509cc9dd36"
    title: "Northeast Pacific salmon spawner-recruitment repository"
    author: "Pacific-salmon-assess"
    published: "2026"
  - id: connors2020
    resource: "https://doi.org/10.1139/cjfas-2019-0422"
    title: "Climate and competition influence sockeye salmon population dynamics across the Northeast Pacific Ocean"
    author: "Connors et al."
    published: "2020"
  - id: streamnet-funding
    resource: "https://www.streamnet.org/about/funding/"
    title: "Funding"
    author: "StreamNet"
  - id: kleppmann2017
    resource: "scope: book, Designing Data-Intensive Applications: The Big Ideas Behind Reliable, Scalable, and Maintainable Systems"
    title: "Designing Data-Intensive Applications: The Big Ideas Behind Reliable, Scalable, and Maintainable Systems"
    author: "Kleppmann"
    published: "2017"
  - id: gomes2022
    resource: "https://doi.org/10.1098/rspb.2022.1113"
    title: "Why don't we share data and code? Perceived barriers and benefits to public archiving practices"
    author: "Gomes et al."
    published: "2022"
  - id: volk2014
    resource: "https://doi.org/10.1007/s00267-014-0258-2"
    title: "Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?"
    author: "Volk et al."
    published: "2014"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: Case study

How the claims in the case study in index.qmd ("Case Study: Updating a Sockeye Salmon Productivity Synthesis", its three challenges and its lessons) were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C04, supported.** The paper says: "academic researchers assembled from data supplied by staff at four agencies". Source, p. 67: "Data sets from all four agencies suffered in this regard".[^peterman2011] Note: Minor: Dorner is listed as Driftwood Cove Designs, not a university. Fix: write 'researchers' instead of 'academic researchers'.
* **C05, supported.** The paper says: "found declines from Washington through British Columbia and Southeast Alaska to the Yakutat Peninsula, but not in central and western Alaska". Source, Results and discussion: "productivity of most central and western Alaskan sockeye populations (regions 11–17) generally either increased or remained stable, rather than decreased".[^peterman2012] Source, Results and discussion: "shared causal mechanisms across Washington, B.C., southeast Alaska, and the Yakutat region of Alaska".[^peterman2012] Other source, p. 2: "western Alaskan sockeye populations have generally increased in productivity over the same period, rather than decreased".[^peterman2011] Note: Fixed in commit 9419459 with the proposed wording. The full text supports it: shared trends 'across Washington, B.C., southeast Alaska, and the Yakutat region of Alaska', while most central and western Alaskan populations 'generally either increased or remained stable' (Results and discussion).
* **C06, supported.** The paper says: "Researchers have since rebuilt and extended the dataset several times". Source, p. 22: "differs and replaces the Canadian component of previously developed productivity databases".[^ogden2015] Source, EML abstract: "reformated and merged brood tables from Alaska, British Columbia, and Washington".[^brenner2017] Source, README: "the generosity of those that have taken time to collate and share it with us".[^pacificsalmonassess2026] Note: GitHub repository created 2023-08-18; most commits by DFO staff. The KNB record replaces an earlier version (10.5063/F1891459).
* **C07, supported.** The paper says: "Drawing on the team's own account". Source, title page: "Technical Report 10 February 2011".[^peterman2011]
* **C08, supported.** The paper says: "several of the files they received lacked documentation, were internally inconsistent, or in a few cases contained errors". Source, p. 67: "several data files that we received were poorly documented, internally inconsistent, or in a few cases contained wrong numbers".[^peterman2011] Note: Minor: TR10 says 'poorly documented', not 'lacked documentation'.
* **C09, supported.** The paper says: "Later compilers still needed a separate reformatting script for each stock". Source, broodTableProcessing.Rmd, Reformatting: "We write a script similar to this for each stock that we would like to integrate into the brood table analysis.".[^brenner2017]
* **C10, supported.** The paper says: "a preliminary comparison showed some major differences between DFO's own British Columbia series and earlier compilations". Source, p. 22: "a preliminary comparison of the two sets of data demonstrated some major differences".[^ogden2015]
* **C11, supported.** The paper says: "The team requested data from many individuals, many of whom could not respond promptly". Source, p. 67: "requests had to be sent out to a large number of individuals, many of whom were unable to respond promptly".[^peterman2011] Source, p. 67: "Everyone appears to rely too heavily on independently managed 'flat' Excel spreadsheets.".[^peterman2011]
* **C44, supported.** The paper says: "points to a public copy of the 64-stock dataset". Source: no supporting passage recorded.[^peterman2011] Source: no supporting passage recorded.[^peterman2012] Note: Added on 2026-12-10 (suggestion 2 of the dataset-lineage session, accepted by Brett). A claim of absence: TR10 (full text) and the 2012 paper (full text on the publisher page, read 2026-12-10) give no data deposit, archive or on-request statement; their only 'available from' entries are reference URLs. The lineage session read the 2012 supplement in full and found none either.
* **C12, supported.** The paper says: "was published in a repository with versioned DOIs and an application programming interface". Source, DataONE system metadata: "obsoletes doi:10.5063/F1891459".[^brenner2017] Source, README: "making publicly available Pacific salmon spawner-recruitment time-series".[^pacificsalmonassess2026] Note: KNB (DataONE) gives versioned DOIs and an API; the GitHub repository is public.
* **C13, supported.** The paper says: "they recommended that all Canadian and U.S. agencies that manage or study Sockeye Salmon form a formal, long-term working group". Source, pp. 4, 66 (Recommendation 2): "All agencies in Canada and the U.S.A. that manage or conduct research on sockeye salmon should create and actively participate in a formal, long-term working group".[^peterman2011] Note: Fixed in commit 9419459: the unsupported clause 'no formal plan existed' is gone. TR10 Recommendation 2 says the rest (pp. 4, 66).
* **C14, supported.** The paper says: "still maintained as a research compilation rather than as an official agency data product". Source, README: "Repository for compiling, filtering, and making publicly available Pacific salmon spawner-recruitment time-series from various sources".[^pacificsalmonassess2026] Note: Inference: the README describes a compilation with no licence or release and claims no official status.
* **C45, supported.** The paper says: "could credit the data providers only in their acknowledgments". Source, Acknowledgements: "We are also grateful to the current biologists who provided these data to us".[^peterman2012] Note: Added on 2026-12-10 (suggestion 4 of the dataset-lineage session, accepted by Brett). The paper's Methods name no agency or provider (publisher page, read 2026-12-10). The Acknowledgements thank the biologists who provided the data and point to the footnote of Supplemental Table S1, which the lineage session read: it names the providers by stock number (supplement pp. 7-8).
* **C15, supported.** The paper says: "might have detected the widespread decline in Sockeye Salmon productivity sooner". Source, p. 67: "if well-structured shared data bases had been created before, scientists might have noticed sooner how widespread the recent decline in sockeye productivity has been".[^peterman2011] Note: Minor: TR10 says scientists 'might have noticed sooner how widespread' the decline was. Fix: 'might have noticed sooner how widespread the decline in Sockeye Salmon productivity was'.
* **C16, supported.** The paper says: "let later analysts reuse them directly". Source, Supplement, Table S1, note 1: "All data are archived at: https://doi.org/10.5063/F1891459".[^connors2020] Source, p. 944: "This dataset is updated from that described in Peterman and Dorner (2012)".[^connors2020] Note: Connors et al. used the earlier KNB version (10.5063/F1891459), which the cited version replaces. A 2020 correction (10.1139/cjfas-2020-0401) changes only the hatchery and SST estimates.
* **C17, supported.** The paper says: "collaboratively developed data exchange standards for indicators that include spawner abundance and productivity". Source, Funding partners section: "participating on the CAP Core Team, StreamNet Executive Committee, StreamNet Steering Committee and CAP Data Exchange Standard Development Team".[^streamnet-funding] Source, NOAA Fisheries section: "Coordinated Assessments Data Exchange (CAX) system (e.g., adult spawner abundance and productivity)".[^streamnet-funding] Note: Since commit 57fc597 (D6) the sentence cites only the StreamNet funding page. It names the CAP Data Exchange Standard Development Team, state and tribal data contributions, and the 'adult spawner abundance and productivity' indicators.
* **C18, supported.** The paper says: "greatly reduced the time and effort needed to gather data for federal Endangered Species Act status assessments". Source, NOAA Fisheries section: "CAP has greatly reduced the time and effort required by NOAA Fisheries to obtain and process data for their Columbia River Basin ESA status assessments".[^streamnet-funding]
* **C52, not checked.** The paper says: "the merged tables are derived data with no repeatable path back to each agency's system of record". Source: no supporting passage recorded.[^kleppmann2017] Note: Added in commit ce40088 (accepted by Brett). The book (1st ed., 2017) is closed, and O'Reilly's web pages return HTTP 403 to scripts and to the app's browser. Search results for the publisher's pages show that Part III is titled 'Derived Data' and that its introduction has a section 'Systems of Record and Derived Data', so the two terms are the book's; their definitions were not read. Locator to use: Part III introduction, section 'Systems of Record and Derived Data'. Page not verified. Needs a copy of the book.

## Claims that need a citation

* **U14, supported.** The paper says: "They compiled this version for the Cohen Commission, Canada's federal inquiry into the decline of Fraser River Sockeye Salmon". Source, Introduction: "appointed Justice Bruce Cohen as a Commissioner under Part I of the Inquiries Act to investigate this decline of sockeye salmon in the Fraser River".[^peterman2011] Note: Added in commit 6ce55e0. The sentence has no citation of its own; the previous sentence cites TR10, which supports it: the title page names the Cohen Commission of Inquiry into the Decline of Sockeye Salmon in the Fraser River, and the Introduction says the Governor General in Council appointed the Commissioner under Part I of the Inquiries Act, so the inquiry was federal. Optional: repeat [@peterman2011] at the end.
* **U03, supported.** The paper says: "In several cases they had to consult the biologists who compiled the data". Source, p. 16: "The latter was necessary in several cases because of the lack of adequate 'meta-data', i.e., background descriptions of the column headings and quantitative data in spreadsheets".[^peterman2011] Note: Cited since commit 57fc597 (A0). TR10 p. 16: the team consulted data providers in several cases because spreadsheets lacked descriptions of column headings and values.
* **U04, needs citation.** The paper says: "A 'year' field can mean the return year or the brood year.". Note: Optional: general knowledge; TR10 p. 15 discusses brood years.
* **U05, supported.** The paper says: "However, it has no license, formal release, or persistent identifier". Source, GitHub API repository record: "'license':null".[^pacificsalmonassess2026] Note: Cited since commit 57fc597 (A0). True on 2026-12-10: the GitHub API record has no licence, the repository has no releases or tags, and DataCite has no DOI for it. Commit f8ed21a pins the reference to commit 2cacba4 (2026-08-31), which was the head of main, with no later push, when this claim was checked on 2026-12-10. So the claim holds at the cited commit.
* **U06, supported.** The paper says: "credited only in acknowledgments and a table note (Best Practice 6)". Source, Disincentives: Lack of incentives: "There have historically been few apparent career incentives to making one's data and code publicly available".[^gomes2022] Source, p. 887: "a lack of credit after providing data, e.g., proper citation/acknowledgement of the data and in terms of job performance, were seen as problems".[^volk2014] Note: Reworded in commit a4fc223 and corrected in commit 7979f80 (both accepted by Brett on 2026-12-10). The first clause now matches Best Practice 6 and C45: Peterman and Dorner 2012 credit the providers in the Acknowledgements and in the Supplemental Table S1 note. Volk et al. 2014, p. 887: lack of credit for provided data, in citation and in job performance. Gomes et al. 2022, Lack of incentives.
* **U07, supported.** The paper says: "But no agency formally owns the combined series". Source, README: "Note that ADF&G retains intellectual property rights to data collected by or for ADF&G".[^pacificsalmonassess2026] Note: Cited since commit 57fc597 (A0). A claim of absence, like C14: the README presents a research repository that compiles collaborators' data, ADF&G keeps rights to its own data, and the repository has no licence (U05). Commit f8ed21a pins the reference to commit 2cacba4 (2026-08-31), which was the head of main, with no later push, when this claim was checked on 2026-12-10. So the claim holds at the cited commit.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`peterman2011`](https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF) | fetch | yes | p. 67; Introduction; p. 2; title page; pp. 4, 66 (Recommendation 2); p. 16 | “Data sets from all four agencies suffered in this regard” |
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | yes | Results and discussion; Acknowledgements | “productivity of most central and western Alaskan sockeye populations (regions 11–17) generally either increased or remained stable, rather than decreased” |
| [`ogden2015`](https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf) | fetch (HTTP 200) | yes | p. 22 | “differs and replaces the Canadian component of previously developed productivity databases” |
| [`brenner2017`](https://doi.org/10.5063/CR5RR9) | datacite record; DOI resolves | yes | EML abstract; broodTableProcessing.Rmd, Reformatting; DataONE system metadata | “reformated and merged brood tables from Alaska, British Columbia, and Washington” |
| [`pacificsalmonassess2026`](https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/tree/2cacba409fcdda78018709134270b3509cc9dd36) | fetch (HTTP 200) | yes | README; GitHub API repository record | “the generosity of those that have taken time to collate and share it with us” |
| [`connors2020`](https://doi.org/10.1139/cjfas-2019-0422) | CrossRef | yes | Supplement, Table S1, note 1; p. 944 | “All data are archived at: https://doi.org/10.5063/F1891459” |
| [`streamnet-funding`](https://www.streamnet.org/about/funding/) | fetch (HTTP 200) | yes | Funding partners section; NOAA Fisheries section | “participating on the CAP Core Team, StreamNet Executive Committee, StreamNet Steering Committee and CAP Data Exchange Standard Development Team” |
| `kleppmann2017` | fetch (HTTP 200) | record only | record only |  |
| [`gomes2022`](https://doi.org/10.1098/rspb.2022.1113) | CrossRef | yes | Disincentives: Lack of incentives | “There have historically been few apparent career incentives to making one's data and code publicly available” |
| [`volk2014`](https://doi.org/10.1007/s00267-014-0258-2) | CrossRef | yes | p. 887 | “a lack of credit after providing data, e.g., proper citation/acknowledgement of the data and in terms of job performance, were seen as problems” |

[^peterman2011]: Peterman and Dorner (2011). Fraser River sockeye production dynamics. Checked at: p. 67; Introduction; p. 2; title page; pp. 4, 66 (Recommendation 2); p. 16.
[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: Results and discussion; Acknowledgements.
[^ogden2015]: Ogden et al. (2015). Productivity (recruits-per-spawner) data for sockeye, pink, and chum salmon from British Columbia. Checked at: p. 22.
[^brenner2017]: Brenner et al. (2017). Sockeye salmon brood tables, northeastern Pacific, 1922–2016. Checked at: EML abstract; broodTableProcessing.Rmd, Reformatting; DataONE system metadata.
[^pacificsalmonassess2026]: Pacific-salmon-assess (2026). Northeast Pacific salmon spawner-recruitment repository. Checked at: README; GitHub API repository record.
[^connors2020]: Connors et al. (2020). Climate and competition influence sockeye salmon population dynamics across the Northeast Pacific Ocean. Checked at: Supplement, Table S1, note 1; p. 944.
[^streamnet-funding]: Funding. Checked at: Funding partners section; NOAA Fisheries section.
[^kleppmann2017]: Kleppmann (2017). Designing Data-Intensive Applications: The Big Ideas Behind Reliable, Scalable, and Maintainable Systems. No passage located.
[^gomes2022]: Gomes et al. (2022). Why don't we share data and code? Perceived barriers and benefits to public archiving practices. Checked at: Disincentives: Lack of incentives.
[^volk2014]: Volk et al. (2014). Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?. Checked at: p. 887.
