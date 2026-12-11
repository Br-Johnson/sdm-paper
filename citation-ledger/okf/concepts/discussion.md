---
type: Reference
title: "Citation check: Discussion"
description: "Citation check of Discussion: 4 supported, 2 needs citation, 1 not checked."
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
  - id: ward-surveyjoin-2025
    resource: "https://doi.org/10.1101/2025.03.14.643022"
    title: "surveyjoin: A standardized database of fisheries bottom trawl surveys in the Northeast Pacific Ocean"
    author: "Ward et al."
    published: "2025"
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

* **C38, supported.** The paper says: "one of the Pacific Region's most influential salmon productivity syntheses". Source, OpenAlex, 2026-12-10: "cited_by_count: 209; fwci: 8.7536; citation_normalized_percentile value: 0.98767101".[^peterman2012] Note: OpenAlex: 209 citations, field-weighted citation impact 8.75 (98.8th percentile). 'Most influential' is a judgement that the numbers support.
* **C39, not checked.** The paper says: "the emergence of the data steward as a professional role". Source: no supporting passage recorded.[^plotkin2014] Note: Book not read (no open copy). Plotkin writes about corporate data governance; a research-data source would fit better (see the literature gaps).
* **C40, supported.** The paper says: "Canada's federal Data Strategy Roadmap, for example, calls for stronger data governance, capacity building, and a Chief Data Steward". Source, PDF p. 14: "Two key recommendations of the Data Strategy Roadmap are the launch of a digital academy to develop digital and data skills of existing employees and the appointment of a Government of Canada Chief Data Steward to help coordinate decisions".[^roche2020] Source, PDF p. 13: "stronger governance to ensure that data are managed holistically as a strategic asset".[^roche2020] Note: Fixed in commits 9419459 and 5d7d9c8. Roche et al.: the Roadmap calls for 'stronger governance' (PDF p. 13), a digital academy for data skills, and 'a Government of Canada Chief Data Steward' (PDF p. 14).

## Claims that need a citation

* **U11, supported.** The paper says: "combining bottom trawl surveys run by agencies in the United States and Canada required a dedicated standardization project". Source, Introduction: "Fisheries and Oceans Canada) and U.S. waters by NOAA ... we make an effort to standardize all trawl survey data across regions and surveys".[^ward-surveyjoin-2025] Note: Cited since commit 77477c0, which also dropped the invertebrate and water-quality examples. Ward et al. standardize Fisheries and Oceans Canada and NOAA trawl survey data and name survey protocols that differ across institutions as a challenge. Cite the PeerJ version (see references.csv).
* **U15, supported.** The paper says: "the Research Data Alliance Salmon Ontology Development Working Group, in which several of us take part, is building a shared vocabulary". Note: Added in commit 69d2f01. No citation; the sentence points to Appendices 1 and 2, which link each item (rows A1-7.1b and A2-22 to A2-25). Checked on 2026-12-10: the RDA page calls the group a 'Recognised and Endorsed Working Group' at the stage 'WG Producing Deliverables'. 'Still in development' fits: the ontology is version 0.0.3, the Salmon Data Package profile v0.3, metasalmon 0.5.0, and the workshop lesson is marked pre-alpha. That several authors take part is the authors' own fact. The workshop name differs from the page (see A1-7.1b).
* **U12, needs citation.** The paper says: "Historically, the work of managing, documenting, and maintaining data has been diffuse and undervalued". Note: Proposed 2026-12-10: keep the wording; add [@volk2014; @gomes2022]. Volk pp. 887, 890, 892; Gomes, Scooping.
* **U13, needs citation.** The paper says: "A simple public metadata visibility audit illustrates why persistent identifiers and structured metadata matter". Note: The authors' own analysis: the figure, caption and alt text match the repository data (4,259 records; Figshare 1,259, Zenodo 589, Dryad 571, KNB 447; 2025: 576). Archive the script and data (for example on Zenodo) and cite that DOI instead of 'this repository'.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | yes | OpenAlex, 2026-12-10 | “cited_by_count: 209; fwci: 8.7536; citation_normalized_percentile value: 0.98767101” |
| [`plotkin2014`](https://doi.org/10.1016/c2012-0-07057-3) | CrossRef | record only | record only |  |
| [`roche2020`](https://doi.org/10.1139/facets-2020-0008) | CrossRef | yes | PDF p. 14; PDF p. 13 | “Two key recommendations of the Data Strategy Roadmap are the launch of a digital academy to develop digital and data skills of existing employees and the appointment of a Government of Canada Chief Data Steward to help coordinate decisions” |
| [`ward-surveyjoin-2025`](https://doi.org/10.1101/2025.03.14.643022) | CrossRef | yes | Introduction | “Fisheries and Oceans Canada) and U.S. waters by NOAA ... we make an effort to standardize all trawl survey data across regions and surveys” |

[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: OpenAlex, 2026-12-10.
[^plotkin2014]: Plotkin (2014). Data stewardship. No passage located.
[^roche2020]: Roche et al. (2020). Open government data and environmental science: a federal Canadian perspective. Checked at: PDF p. 14; PDF p. 13.
[^ward-surveyjoin-2025]: Ward et al. (2025). surveyjoin: A standardized database of fisheries bottom trawl surveys in the Northeast Pacific Ocean. Checked at: Introduction.
