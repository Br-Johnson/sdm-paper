---
type: Reference
title: "Dorner et al. 2008 and the MALBEC update"
description: "The updated SFU database: new series added for the MALBEC project and 120 stocks analysed by Dorner et al. in 2008."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: dorner2008
    resource: "https://doi.org/10.1139/f08-094"
    title: "Historical trends in productivity of 120 Pacific pink, chum, and sockeye salmon stocks reconstructed by using a Kalman filter"
    author: "Dorner et al."
    published: "2008"
  - id: ogden2015
    resource: "https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf"
    title: "Productivity (recruits-per-spawner) data for sockeye, pink, and chum salmon from British Columbia"
    author: "Ogden et al."
    published: "2015"
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
  - id: malickcox2016
    resource: "https://doi.org/10.1371/journal.pone.0146009"
    title: "Regional-scale declines in productivity of pink and chum salmon stocks in western North America"
    author: "Malick and Cox"
    published: "2016"
relationships:
  - to: concepts/sfu-database
    type: supersedes
    note: "PROV prov:wasRevisionOf. Ogden et al. 2015 (p. 1) say Dorner and Ruggerone updated the SFU database and added series for MALBEC."
    cites: [ogden2015]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Dorner et al. 2008 and the MALBEC update

- **Who.** Ogden et al. say B. Dorner and G. Ruggerone updated the SFU database for the three species and added new series for the MALBEC project of Mantua et al. 2007 (p. 1).[^ogden2015] The 2008 paper is by B. Dorner, R.M. Peterman and S.L. Haeseker.[^dorner2008]
- **What.** 120 pink, chum and sockeye stocks from Washington, BC and Alaska, with productivity estimated by a Kalman filter (abstract).[^dorner2008]
- **End years.** The Cohen Commission statement of work says this set ended in the late 1990s or early 2000s (p. 77).[^tr10] Malick and Cox give brood year 1996 for pink and 1995 for chum (Methods).[^malickcox2016]
- **Where held.** No data deposit was found. Malick and Cox say the 2008 paper gives an S-PLUS version of the Kalman filter (Methods).[^malickcox2016]
- **Open question.** It is not confirmed that the MALBEC update and the 2008 data set are one version. Mantua et al. 2007 and the 2008 full text were not read.

[^dorner2008]: Dorner et al. 2008, CJFAS 65(9):1842–1866. Abstract only.
[^ogden2015]: Ogden et al. 2015, DFO Canadian Technical Report of Fisheries and Aquatic Sciences 3130.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10, statement of work.
[^malickcox2016]: Malick and Cox 2016, PLOS ONE, open full text.
