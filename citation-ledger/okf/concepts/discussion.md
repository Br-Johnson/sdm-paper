---
type: Reference
title: "Citation check: Discussion"
description: "Citation check of Discussion: 11 supported, 1 needs citation."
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
  - id: peng2018
    resource: "https://doi.org/10.5334/dsj-2018-015"
    title: "A conceptual enterprise framework for managing scientific data stewardship"
    author: "Peng et al."
    published: "2018"
  - id: roche2020
    resource: "https://doi.org/10.1139/facets-2020-0008"
    title: "Open government data and environmental science: A federal Canadian perspective"
    author: "Roche et al."
    published: "2020"
  - id: ward-surveyjoin-2025
    resource: "https://doi.org/10.7717/peerj.19964"
    title: "surveyjoin: A standardized database of scientific trawl surveys in the Northeast Pacific Ocean"
    author: "Ward et al."
    published: "2025"
  - id: volk2014
    resource: "https://doi.org/10.1007/s00267-014-0258-2"
    title: "Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?"
    author: "Volk et al."
    published: "2014"
  - id: gomes2022
    resource: "https://doi.org/10.1098/rspb.2022.1113"
    title: "Why don't we share data and code? Perceived barriers and benefits to public archiving practices"
    author: "Gomes et al."
    published: "2022"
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
* **C39, supported.** The paper says: "the emergence of the data steward as a professional role". Source, Enterprise Scientific Data Stewardship Framework; Table 3: "These stewards are domain subject matter experts (SMEs) with an ethos of continuously improving institutional data assets that were initially produced by others (Table 3)".[^peng2018] Note: Since commit 57fc597 (D3) cites Peng et al. 2018 in place of Plotkin 2014. Peng et al. define data, technology and scientific steward roles with the knowledge and capability each needs (Table 3), and describe data stewards as domain experts who improve institutional data assets.
* **C40, supported.** The paper says: "Canada's federal Data Strategy Roadmap, for example, calls for stronger data governance, capacity building, and a Chief Data Steward". Source, PDF p. 14: "Two key recommendations of the Data Strategy Roadmap are the launch of a digital academy to develop digital and data skills of existing employees and the appointment of a Government of Canada Chief Data Steward to help coordinate decisions".[^roche2020] Source, PDF p. 13: "stronger governance to ensure that data are managed holistically as a strategic asset".[^roche2020] Note: Fixed in commits 9419459 and 5d7d9c8. Roche et al.: the Roadmap calls for 'stronger governance' (PDF p. 13), a digital academy for data skills, and 'a Government of Canada Chief Data Steward' (PDF p. 14).

## Claims that need a citation

* **U11, supported.** The paper says: "combining bottom trawl surveys run by agencies in the United States and Canada required a dedicated standardization project". Source, Introduction: "Fisheries and Oceans Canada) and U.S. waters by NOAA ... we make an effort to standardize all trawl survey data across regions and surveys".[^ward-surveyjoin-2025] Note: Cited since commit 77477c0, which also dropped the invertebrate and water-quality examples. Ward et al. standardize Fisheries and Oceans Canada and NOAA trawl survey data and name survey protocols that differ across institutions as a challenge. Cite the PeerJ version (see references.csv).
* **U15, supported.** The paper says: "the Research Data Alliance Salmon Ontology Development Working Group, in which several of us take part, is building a shared vocabulary". Note: Added in commit 69d2f01. No citation; the sentence points to Appendices 1 and 2, which link each item (rows A1-7.1b and A2-22 to A2-25). Checked on 2026-12-10: the RDA page calls the group a 'Recognised and Endorsed Working Group' at the stage 'WG Producing Deliverables'. 'Still in development' fits: the ontology is version 0.0.3, the Salmon Data Package profile v0.3, metasalmon 0.5.0, and the workshop lesson is marked pre-alpha. That several authors take part is the authors' own fact. The workshop name differs from the page (see A1-7.1b).
* **U12, supported.** The paper says: "Historically, the work of managing, documenting, and maintaining data has been diffuse and undervalued". Source, p. 892: "Traditional natural resource coursework focuses on ecological principles, minimally preparing students for the sophisticated and rapidly evolving data management and software tools".[^volk2014] Source, p. 887: "a lack of credit after providing data, e.g., proper citation/acknowledgement of the data and in terms of job performance, were seen as problems".[^volk2014] Source, Disincentives: Scooping: "Giving disproportionate credit to new analyses, rather than new data collection efforts is limiting our knowledge".[^gomes2022] Note: Cited since commit a4fc223 (accepted by Brett on 2026-12-10). Volk et al. 2014: data roles worked out ad hoc (p. 890), lack of credit (p. 887), courses that barely prepare students for data management (p. 892). Gomes et al. 2022, Scooping: data collection gets less credit than new analyses.
* **U13, needs citation.** The paper says: "A simple public metadata visibility audit illustrates why persistent identifiers and structured metadata matter". Note: The authors' own analysis: the figure, caption and alt text match the repository data (4,259 records; Figshare 1,259, Zenodo 589, Dryad 571, KNB 447; 2025: 576). Archive the script and data (for example on Zenodo) and cite that DOI instead of 'this repository'.
* **U19, supported.** The paper says: "the metadata a record carries depends largely on where it is published". Note: Added in commit 20f84c8. Evidence: data/datacite_salmon_visibility_summary.csv (rows with summary_type venue_metadata). Across the ten venues the share of records with a rights or license statement runs from 0% to 100%, with an institution name from 0% to 100%, and with a ROR ID from 0% to 94%. 'Largely' is the authors' reading; the summary does not test venue against other causes.
* **U20, supported.** The paper says: "23% of records give no rights or license statement in DataCite". Note: Added in commit 20f84c8. Evidence: data/datacite_salmon_visibility_summary.csv (rows with summary_type venue_metadata). The ten venues hold 3,589 records; 2,775 have a rights or license statement, so 814 (22.7%) do not. KNB (0 of 447) and the Environmental Data Initiative (0 of 289) account for 736 of the 814 (90.4%). The flag counts any rightsList entry (has_license in scripts/build-datacite-salmon-visibility.R).
* **U21, supported.** The paper says: "identify an institution by its Research Organization Registry (ROR) identifier". Note: Added in commit 20f84c8. Evidence: data/datacite_salmon_visibility_summary.csv (rows with summary_type venue_metadata). 1,022 of 3,589 records (28.5%) carry a ROR ID. The flag (has_affiliation_ror) also matches ROR IDs given as nameIdentifiers of organizations listed as creators or contributors, which still identify an institution; the caption says so.
* **U22, supported.** The paper says: "Six venues give a rights or license statement in at least 98% of records". Note: Added in commit 20f84c8. Evidence: data/datacite_salmon_visibility_summary.csv (rows with summary_type venue_metadata) and the rendered figure. Six venues at 98% or more: Dryad, Figshare, Hakai Institute and Mendeley Data (100%), Zenodo (588 of 589) and GBIF (53 of 54, 98%). U.S. Geological Survey 70 of 131 (53%), Borealis 43 of 58 (74%), KNB and EDI 0. Institution named: 0% (EDI) to 100% (Borealis). ROR ID: 0% (Borealis, GBIF, KNB) to 94% (Dryad, 534 of 571). The caption's notes match the script: institution names come from creator and contributor affiliations, and the ROR flag also reads creator and contributor nameIdentifiers. Panel A order (Figshare, Zenodo, Dryad, KNB) matches the publisher rows.
* **U23, supported.** The paper says: "from the dataset lineage records in". Note: Added in commit 20f84c8. Both are in the repository: the script, and dataset-lineage/timeline.csv and edges.csv, which the script reads.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | yes | OpenAlex, 2026-12-10 | “cited_by_count: 209; fwci: 8.7536; citation_normalized_percentile value: 0.98767101” |
| [`peng2018`](https://doi.org/10.5334/dsj-2018-015) | CrossRef | yes | Enterprise Scientific Data Stewardship Framework; Table 3 | “These stewards are domain subject matter experts (SMEs) with an ethos of continuously improving institutional data assets that were initially produced by others (Table 3)” |
| [`roche2020`](https://doi.org/10.1139/facets-2020-0008) | CrossRef | yes | PDF p. 14; PDF p. 13 | “Two key recommendations of the Data Strategy Roadmap are the launch of a digital academy to develop digital and data skills of existing employees and the appointment of a Government of Canada Chief Data Steward to help coordinate decisions” |
| [`ward-surveyjoin-2025`](https://doi.org/10.7717/peerj.19964) | CrossRef | yes | Introduction | “Fisheries and Oceans Canada) and U.S. waters by NOAA ... we make an effort to standardize all trawl survey data across regions and surveys” |
| [`volk2014`](https://doi.org/10.1007/s00267-014-0258-2) | CrossRef | yes | p. 892; p. 887 | “Traditional natural resource coursework focuses on ecological principles, minimally preparing students for the sophisticated and rapidly evolving data management and software tools” |
| [`gomes2022`](https://doi.org/10.1098/rspb.2022.1113) | CrossRef | yes | Disincentives: Scooping | “Giving disproportionate credit to new analyses, rather than new data collection efforts is limiting our knowledge” |

[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: OpenAlex, 2026-12-10.
[^peng2018]: Peng et al. (2018). A conceptual enterprise framework for managing scientific data stewardship. Checked at: Enterprise Scientific Data Stewardship Framework; Table 3.
[^roche2020]: Roche et al. (2020). Open government data and environmental science: A federal Canadian perspective. Checked at: PDF p. 14; PDF p. 13.
[^ward-surveyjoin-2025]: Ward et al. (2025). surveyjoin: A standardized database of scientific trawl surveys in the Northeast Pacific Ocean. Checked at: Introduction.
[^volk2014]: Volk et al. (2014). Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?. Checked at: p. 892; p. 887.
[^gomes2022]: Gomes et al. (2022). Why don't we share data and code? Perceived barriers and benefits to public archiving practices. Checked at: Disincentives: Scooping.
