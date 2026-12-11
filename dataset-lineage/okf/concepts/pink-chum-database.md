---
type: Reference
title: "Pink–chum database (sibling branch, 2015–2022)"
description: "Malick's pink and chum update of the Dorner et al. 2008 sets, released on Zenodo with versioned DOIs and a CC0 licence."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, pink, chum]
resource: "https://doi.org/10.5281/zenodo.593879"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: malickcox2016
    resource: "https://doi.org/10.1371/journal.pone.0146009"
    title: "Regional-scale declines in productivity of pink and chum salmon stocks in western North America"
    author: "Malick and Cox"
    published: "2016"
  - id: zenodo20354
    resource: "https://doi.org/10.5281/zenodo.20354"
    title: "pink-chum-database (version v1.0)"
    author: "Malick"
    published: "2015-07-15"
  - id: zenodo6478751
    resource: "https://doi.org/10.5281/zenodo.6478751"
    title: "pink-chum-database (version v1.1)"
    author: "Malick"
    published: "2022-04-22"
relationships:
  - to: concepts/dorner-2008
    type: depends_on
    note: "PROV prov:wasDerivedFrom. Malick and Cox (Methods) describe their series as updates of the Dorner et al. 2008 pink and chum sets."
    cites: [malickcox2016]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Pink–chum database (sibling branch, 2015–2022)

- **Who.** M.J. Malick; the 2016 paper is with S.P. Cox.[^malickcox2016]
- **What.** 99 wild pink and chum stocks (abstract). The series are on average 20% (pink) and 22% (chum) longer than in Dorner et al. 2008, whose data ended in brood years 1996 (pink) and 1995 (chum) (Methods).[^malickcox2016]
- **Where held and licence.** Zenodo v1.0, 10.5281/zenodo.20354, archived from GitHub release v1.0 on 2015-07-15, under CC0 1.0.[^zenodo20354] v1.1, 10.5281/zenodo.6478751, came on 2022-04-22; DataCite links both to the concept DOI 10.5281/zenodo.593879.[^zenodo6478751] The paper's Data Availability statement names the v1.0 DOI.[^malickcox2016]
- **Why it is here.** It is the pink and chum branch of the same SFU lineage. By 2015 it had a DOI for each version, a CC0 licence and DataCite version links. The sockeye branch got DOIs only in 2018 and still has no named licence and no DataCite version links (see the KNB cards).

[^malickcox2016]: Malick and Cox 2016, PLOS ONE, open full text (abstract; Methods; Data Availability).
[^zenodo20354]: DataCite record for 10.5281/zenodo.20354 (rightsList; relatedIdentifiers IsSupplementTo and IsVersionOf).
[^zenodo6478751]: DataCite record for 10.5281/zenodo.6478751 (relatedIdentifiers IsVersionOf).
