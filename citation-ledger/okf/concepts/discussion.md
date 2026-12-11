---
type: Reference
title: "Citation check: Discussion"
description: "Citation check of Discussion: 4 needs citation, 2 supported, 2 not checked, 1 partly supported."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: peterman2012
    resource: "https://doi.org/10.1139/f2012-063"
    title: "A widespread decrease in productivity of sockeye salmon (\\emphOncorhynchus nerka) populations in western North America"
    author: "Peterman and Dorner"
    published: "2012"
  - id: marmorek2011
    resource: "http://www.cohencommission.ca/"
    title: "Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts"
    author: "Marmorek et al."
    published: "2011"
  - id: plotkin2014
    resource: "https://doi.org/10.1016/c2012-0-07057-3"
    title: "Data stewardship"
    author: "Plotkin"
    published: "2014"
  - id: roche2020
    resource: "https://doi.org/10.1139/facets-2020-0008"
    title: "Open government data and environmental science: a federal Canadian perspective"
    author: "Roche et al."
    published: "2020"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: Discussion

How the claims in the Discussion of index.qmd were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C36, supported.** The paper says: "as powerfully demonstrated by Peterman and Dorner's". Source, abstract: "decreasing time trends in productivity have occurred across a large geographic area".[^peterman2012]
* **C37, not checked.** The paper says: "as noted by reports to the Cohen Commission investigating the decline of Fraser River Sockeye Salmon". Source: no supporting passage recorded.[^marmorek2011] Note: No open copy found; the bib URL returns HTTP 500. 'reports' is plural but one report is cited. Fix: add [@peterman2011] (Cohen Commission Technical Report 10), which documents these problems (p. 67), or write 'a report'.
* **C38, supported.** The paper says: "one of the Pacific Region's most influential salmon productivity syntheses". Source, OpenAlex, 2026-12-10: "cited_by_count: 209; fwci: 8.7536; citation_normalized_percentile value: 0.98767101".[^peterman2012] Note: OpenAlex: 209 citations, field-weighted citation impact 8.75 (98.8th percentile). 'Most influential' is a judgement that the numbers support.
* **C39, not checked.** The paper says: "the emergence of the data steward as a professional role". Source: no supporting passage recorded.[^plotkin2014] Note: Book not read (no open copy). Plotkin writes about corporate data governance; a research-data source would fit better (see the literature gaps).
* **C40, partly supported.** The paper says: "institutionalizing data stewardship roles ensures long-term capacity for data governance, quality control, and interoperability". Source, PDF p. 14: "the appointment of a Government of Canada Chief Data Steward to help coordinate decisions".[^roche2020] Source, PDF p. 13: "stronger governance to ensure that data are managed holistically as a strategic asset".[^roche2020] Note: Roche et al. describe Canada's Data Strategy Roadmap (stronger governance, capacity building) and a Chief Data Steward; they do not say that roles ensure quality control and interoperability. Fix: 'Roche et al. [-@roche2020] describe how Canada's Data Strategy Roadmap calls for stronger data governance and capacity building, including a Government of Canada Chief Data Steward.'

## Claims that need a citation

* **U10, needs citation.** The paper says: "The effort needed to integrate data across such diverse sources is often not accounted for". Note: Add a source; TR10 p. 67 shows the effort in one case.
* **U11, needs citation.** The paper says: "Similar barriers and solutions apply to trawl survey data integration". Note: Add [@ward_surveyjoin_2025] for trawl surveys; the invertebrate and water-quality examples need sources or should go.
* **U12, needs citation.** The paper says: "Historically, the work of managing, documenting, and maintaining data has been diffuse and undervalued". Note: Add a source (see the literature gaps).
* **U13, needs citation.** The paper says: "A simple public metadata visibility audit illustrates why persistent identifiers and structured metadata matter". Note: The authors' own analysis: the figure, caption and alt text match the repository data (4,259 records; Figshare 1,259, Zenodo 589, Dryad 571, KNB 447; 2025: 576). Archive the script and data (for example on Zenodo) and cite that DOI instead of 'this repository'.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | abstract only | abstract; OpenAlex, 2026-12-10 | “decreasing time trends in productivity have occurred across a large geographic area” |
| [`marmorek2011`](http://www.cohencommission.ca/) | unresolved |  |  |  |
| [`plotkin2014`](https://doi.org/10.1016/c2012-0-07057-3) | CrossRef | record only | record only |  |
| [`roche2020`](https://doi.org/10.1139/facets-2020-0008) | CrossRef | yes | PDF p. 14; PDF p. 13 | “the appointment of a Government of Canada Chief Data Steward to help coordinate decisions” |

[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: abstract; OpenAlex, 2026-12-10.
[^marmorek2011]: Marmorek et al. (2011). Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts. No passage located.
[^plotkin2014]: Plotkin (2014). Data stewardship. No passage located.
[^roche2020]: Roche et al. (2020). Open government data and environmental science: a federal Canadian perspective. Checked at: PDF p. 14; PDF p. 13.
