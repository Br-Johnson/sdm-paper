---
type: Reference
title: "Citation check: Introduction"
description: "Citation check of Introduction: 6 supported."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: atkinson-2025-monitoring-fisheries-or-fish
    resource: "https://doi.org/10.1139/cjfas-2024-0387"
    title: "Monitoring for fisheries or for fish? Declines in monitoring of salmon spawners continue despite a conservation crisis"
    author: "Atkinson et al."
    published: "2025"
  - id: diack2024
    resource: "https://doi.org/10.23849/npafcb7/x3rlpo23a"
    title: "Salmon Data Mobilization"
    author: "Diack et al."
    published: "2024"
  - id: marmorek2011
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF"
    title: "Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts"
    author: "Marmorek et al."
    published: "2011"
  - id: peterman2012
    resource: "https://doi.org/10.1139/f2012-063"
    title: "A widespread decrease in productivity of sockeye salmon (\\emphOncorhynchus nerka) populations in western North America"
    author: "Peterman and Dorner"
    published: "2012"
  - id: environm2007
    resource: "https://doi.org/10.17226/12017"
    title: "Environmental data management at NOAA: Archiving, stewardship, and access"
    author: "National Research Council"
    published: "2007"
  - id: peng2018
    resource: "https://doi.org/10.5334/dsj-2018-015"
    title: "A conceptual enterprise framework for managing scientific data stewardship"
    author: "Peng et al."
    published: "2018"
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

# Citation check: Introduction

How the claims in the Introduction of index.qmd were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C01, supported.** The paper says: "data remain fragmented, inconsistently measured, and incomplete across time, space, and life history stages". Source, abstract; Discussion: "Almost two-thirds of historically monitored salmon populations have no reported estimates in 2014–2023 ... the very same surveys are inconsistently updated in NuSEDS".[^atkinson-2025-monitoring-fisheries-or-fish] Source, p. 63: "most datasets tend to remain inaccessible to the broader research community".[^diack2024] Source, p. 15: "incomplete time series of information (both within each stage of the life cycle and over multiple years), incomplete spatial coverage ... inconsistent methods of measurement".[^marmorek2011] Note: Marmorek et al. (2011, p. 15) list incomplete time series within each life stage and over years, incomplete spatial coverage and inconsistent methods of measurement, which matches this sentence closely. Atkinson et al. (full text) report missing estimates and surveys that are inconsistently updated in NuSEDS, for spawner data only. Price & Moore (abstract) and Diack support it. Inman et al. is about impediments to using local data, a weaker fit. Commit 57fc597 dropped Inman et al. 2021 and Price and Moore 2026 (D1, D2).
* **C02, supported.** The paper says: "set out why salmon data should be mobilized and what that requires; this paper addresses how". Source, p. 61, abstract: "To address this, we present a strategy for Salmon Data Mobilization (SDM).".[^diack2024]
* **C03, supported.** The paper says: "retrospective, real-world case study of a cross-jurisdictional Sockeye Salmon". Source, abstract; Introduction: "We used data on 64 stocks of sockeye salmon ... throughout their geographic range in western North America".[^peterman2012]
* **C29, supported.** The paper says: "Data stewardship is the social and technical work of documenting, governing, standardizing, and publishing data". Source, p. 41: "Data stewardship encompasses all activities that preserve and improve the information content, accessibility, and usability of data and metadata".[^environm2007] Source, text: "clearly identified roles and responsibilities, such as the stewardship roles in Table 3, can help institutions effectively manage their human resources".[^peng2018] Note: Moved in commit 116fb37 to the first sentence of the Introduction, with a new definition. NRC (2007, p. 41) defines stewardship more broadly, as all activities that preserve and improve the information content, accessibility and usability of data and metadata; the four verbs are a fair summary of that scope. Peng (2018) supports the governance part (roles and responsibilities). Plotkin (2014) was not read (closed book). Commit 57fc597 dropped Plotkin 2014 (D3).

## Claims that need a citation

* **U01, supported.** The paper says: "Collections are often managed by diverse agencies and organizations in isolation". Source, p. 62: "salmon data are heterogeneous ... geographically dispersed (e.g., ICES 2020), and typically fo- ... cused on localized insights".[^diack2024] Note: Cited since commit 57fc597 (A0). Diack et al. 2024, p. 62: salmon data are heterogeneous, geographically dispersed and focused on local insights.
* **U02, supported.** The paper says: "with critical tasks often treated as ad hoc responsibilities rather than core management functions". Source, p. 63: "poor funding and staffing for DM means it gets insufficient ... attention, or is an added burden to those collecting data".[^diack2024] Source, p. 890: "relationships among team members are often worked out on an ad hoc basis without a priori guidelines".[^volk2014] Note: Cited since commit a4fc223 (accepted by Brett on 2026-12-10). Diack et al. 2024, p. 63: poor funding and staffing make data management an added burden on those who collect data. Volk et al. 2014, p. 890: data roles among team members are often worked out ad hoc.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`atkinson-2025-monitoring-fisheries-or-fish`](https://doi.org/10.1139/cjfas-2024-0387) | CrossRef | yes | abstract; Discussion | “Almost two-thirds of historically monitored salmon populations have no reported estimates in 2014–2023 ... the very same surveys are inconsistently updated in NuSEDS” |
| [`diack2024`](https://doi.org/10.23849/npafcb7/x3rlpo23a) | CrossRef | yes | p. 63; p. 61, abstract; p. 62 | “most datasets tend to remain inaccessible to the broader research community” |
| [`marmorek2011`](https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF) | fetch | yes | p. 15 | “incomplete time series of information (both within each stage of the life cycle and over multiple years), incomplete spatial coverage ... inconsistent methods of measurement” |
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | yes | abstract; Introduction | “We used data on 64 stocks of sockeye salmon ... throughout their geographic range in western North America” |
| [`environm2007`](https://doi.org/10.17226/12017) | CrossRef | record only | p. 41 | “Data stewardship encompasses all activities that preserve and improve the information content, accessibility, and usability of data and metadata” |
| [`peng2018`](https://doi.org/10.5334/dsj-2018-015) | CrossRef | yes | text | “clearly identified roles and responsibilities, such as the stewardship roles in Table 3, can help institutions effectively manage their human resources” |
| [`volk2014`](https://doi.org/10.1007/s00267-014-0258-2) | CrossRef | yes | p. 890 | “relationships among team members are often worked out on an ad hoc basis without a priori guidelines” |

[^atkinson-2025-monitoring-fisheries-or-fish]: Atkinson et al. (2025). Monitoring for fisheries or for fish? Declines in monitoring of salmon spawners continue despite a conservation crisis. Checked at: abstract; Discussion.
[^diack2024]: Diack et al. (2024). Salmon Data Mobilization. Checked at: p. 63; p. 61, abstract; p. 62.
[^marmorek2011]: Marmorek et al. (2011). Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts. Checked at: p. 15.
[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: abstract; Introduction.
[^environm2007]: National Research Council (2007). Environmental data management at NOAA: Archiving, stewardship, and access. Checked at: p. 41.
[^peng2018]: Peng et al. (2018). A conceptual enterprise framework for managing scientific data stewardship. Checked at: text.
[^volk2014]: Volk et al. (2014). Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?. Checked at: p. 890.
