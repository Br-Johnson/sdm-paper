---
type: Reference
title: "Connors et al. 2020 (CJFAS)"
description: "A 47-population update of the Peterman and Dorner set that names its KNB version and archives its code on Zenodo; the corrected code is only on GitHub."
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
    published: "2020-11-12"
  - id: gh-v110
    resource: "https://github.com/brendanmichaelconnors/sockeye-climate-competition/compare/V1.0.0...V1.1.0"
    title: "sockeye-climate-competition on GitHub: tags V1.0.0 and V1.1.0, the release and their comparison"
    author: "Connors"
    published: "2020-10-20"
  - id: zenodo3813106
    resource: "https://doi.org/10.5281/zenodo.3813106"
    title: "Zenodo concept record for sockeye-climate-competition (one version, V1.0.0)"
    author: "Connors"
    published: "2020-05-07"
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
- **Correction.** Published online on 12 November 2020 in CJFAS 77(12):1977–1978. It fixes the average sea surface temperature anomalies for 2005–2015 and eq. S.2 for the effect of hatchery pink salmon. The authors say the errors change the size of the hatchery effect but no other finding, and they revise abstract sentence 5 and two sentences of Results and discussion paragraph 8. A corrected Supplementary Information replaced the original at the article link. The authors thank Andrew Munro (ADF&G) for reporting the errors.[^connors2020-corr]
- **Version 1.1.** The correction says the code and data repository was "revised and archived as version 1.1 at the same link".[^connors2020-corr] On GitHub, tag V1.1.0 (commit of 2020-10-20) follows V1.0.0 by seven commits, which change five code files and no data file. The repository's one release now carries this tag but keeps its 2020-05-07 date.[^gh-v110] Zenodo and DataCite still hold one version, V1.0.0, under the concept DOI 10.5281/zenodo.3813106. So the DOI in the paper and the badge in the README lead to the code before the fix.[^zenodo3813106]
- **Practice.** It names the exact data version it used, as Malick 2020 did a few months earlier, and it archives its analysis repository with a DOI. Its correction credits the person who found the errors, but the corrected code did not reach the DOI archive.

[^connors2020]: Connors et al. 2020, CJFAS 77(6):943–949, open full text.
[^connors2020-s1]: Connors et al. 2020, supplement, Table S1 note.
[^zenodo3813107]: DataCite record for 10.5281/zenodo.3813107. The release was read on GitHub (tag V1.1.0, which changed only code files): sock_data_clean.R reads raw_brood_table_2019_07_16.csv, the F1891459 data file (2026-12-12).
[^connors2020-corr]: Connors et al. 2020 correction, CJFAS 77(12):1977–1978, read in full at the publisher on 2026-12-10.
[^gh-v110]: GitHub API records of brendanmichaelconnors/sockeye-climate-competition (tags, release and the V1.0.0...V1.1.0 comparison), read on 2026-12-10.
[^zenodo3813106]: Zenodo version list of record 3813107 and DataCite records for 10.5281/zenodo.3813106 and 10.5281/zenodo.3813107, read on 2026-12-10.
