---
type: Reference
title: "SFU stock–recruitment database (1998–2002)"
description: "The Simon Fraser University compilation of sockeye, pink and chum spawner and recruit series that starts this lineage."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: peterman1998
    resource: "https://doi.org/10.1139/f98-179"
    title: "Patterns of covariation in survival rates of British Columbian and Alaskan sockeye salmon (Oncorhynchus nerka) stocks"
    author: "Peterman et al."
    published: "1998"
  - id: pyper2001
    resource: "https://doi.org/10.1139/f01-096"
    title: "Spatial covariation in survival rates of Northeast Pacific pink salmon (Oncorhynchus gorbuscha)"
    author: "Pyper et al."
    published: "2001"
  - id: pyper2002
    resource: "https://doi.org/10.1577/1548-8659(2002)131<0343:SCISRO>2.0.CO;2"
    title: "Spatial covariation in survival rates of Northeast Pacific chum salmon"
    author: "Pyper et al."
    published: "2002"
  - id: mueter2002
    resource: "https://doi.org/10.1139/f02-020"
    title: "Opposite effects of ocean temperature on survival rates of 120 stocks of Pacific salmon (Oncorhynchus spp.) in northern and southern areas"
    author: "Mueter et al."
    published: "2002"
  - id: ogden2015
    resource: "https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf"
    title: "Productivity (recruits-per-spawner) data for sockeye, pink, and chum salmon from British Columbia"
    author: "Ogden et al."
    published: "2015"
relationships:
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. UNVERIFIED: the 1998-2002 papers were read only as abstracts, which do not name the data providers."
    cites: [peterman1998]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# SFU stock–recruitment database (1998–2002)

- **Who.** R.M. Peterman's group at Simon Fraser University, with B.J. Pyper, F.J. Mueter and co-authors; the 1998 paper also has M.F. Lapointe, M.D. Adkison and C.J. Walters as authors.[^peterman1998]
- **What.** Spawner and recruit series for 29 sockeye stocks from BC and Alaska (abstract);[^peterman1998] 43 wild pink stocks in 14 regions of Washington, BC and Alaska (abstract);[^pyper2001] 40 wild and 27 hatchery chum stocks in 15 regions (abstract).[^pyper2002] Mueter et al. analysed 120 stocks of the three species together (abstract).[^mueter2002]
- **Name.** Ogden et al. call this the SFU database and say it was later updated for the three species (p. 1).[^ogden2015]
- **Where held.** Only in the papers, as far as the abstracts show. No data deposit was found.
- **Evidence.** Abstracts only; the four full texts were not read.

[^peterman1998]: Peterman et al. 1998, CJFAS 55(11):2503–2517.
[^pyper2001]: Pyper et al. 2001, CJFAS 58(8):1501–1515.
[^pyper2002]: Pyper et al. 2002, Transactions of the American Fisheries Society 131(3):343–363.
[^mueter2002]: Mueter et al. 2002, CJFAS 59(3):456–463.
[^ogden2015]: Ogden et al. 2015, DFO Canadian Technical Report of Fisheries and Aquatic Sciences 3130.
