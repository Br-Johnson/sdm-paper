---
type: Reference
title: "Connors et al. 2020 (CJFAS)"
description: "A 47-population update of the Peterman and Dorner set that names its KNB version and archives its code on Zenodo."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.1139/cjfas-2019-0422"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: connors2020
    resource: "https://doi.org/10.1139/cjfas-2019-0422"
    title: "Climate and competition influence sockeye salmon population dynamics across the Northeast Pacific Ocean"
    author: "Connors et al."
    published: "2020"
  - id: connors2020-s1
    resource: "scope: online supplement of Connors et al. 2020, note to Table S1"
    title: "Supplementary material, Table S1"
    author: "Connors et al."
    published: "2020"
  - id: zenodo3813107
    resource: "https://doi.org/10.5281/zenodo.3813107"
    title: "brendanmichaelconnors/sockeye-climate-competition: Sockeye-climate-competition"
    author: "Connors"
    published: "2020-05-07"
  - id: connors2020-corr
    resource: "https://doi.org/10.1139/cjfas-2020-0401"
    title: "Correction: Climate and competition influence sockeye salmon population dynamics across the Northeast Pacific Ocean"
    author: "Connors et al."
    published: "2020-12"
relationships:
  - to: concepts/knb-f1891459
    type: depends_on
    note: "PROV prov:wasDerivedFrom. The note to Table S1 says all data are archived at doi:10.5063/F1891459."
    cites: [connors2020-s1]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Connors et al. 2020 (CJFAS)

- **Who.** B.M. Connors, M.J. Malick, G.T. Ruggerone, P. Rand, M.D. Adkison, J.R. Irvine, R. Campbell and K.B. Gorman.[^connors2020]
- **What.** 47 North American sockeye populations (abstract), brood years 1950–2009 (p. 945, figure caption). The set is updated from PD2012 but keeps only populations with detailed age composition (p. 944).[^connors2020]
- **Where held.** Data archived at KNB doi:10.5063/F1891459 (Table S1 note).[^connors2020-s1] Release V1.0.0 of the GitHub repository sockeye-climate-competition, archived on Zenodo as 10.5281/zenodo.3813107 on 2020-05-07 (DataCite type Software). DataCite gives the rights only as "Open Access", with no licence named.[^zenodo3813107]
- **Correction.** CJFAS 77(12):1977–1978, December 2020. Content not read.[^connors2020-corr]
- **Practice.** It names the exact data version it used, as Malick 2020 did a few months earlier, and it archives its analysis repository with a DOI.

[^connors2020]: Connors et al. 2020, CJFAS 77(6):943–949, open full text.
[^connors2020-s1]: Connors et al. 2020, supplement, Table S1 note.
[^zenodo3813107]: DataCite record for 10.5281/zenodo.3813107; the release contents were not read.
[^connors2020-corr]: Crossref metadata for 10.1139/cjfas-2020-0401.
