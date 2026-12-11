---
type: Reference
title: "Ogden et al. 2015 BC productivity database (DFO)"
description: "DFO's quality-rated recruits-per-spawner database for BC sockeye, pink and chum, which replaces the Canadian part of earlier sets."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: ogden2015
    resource: "https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/359366.pdf"
    title: "Productivity (recruits-per-spawner) data for sockeye, pink, and chum salmon from British Columbia"
    author: "Ogden et al."
    published: "2015"
relationships:
  - to: concepts/peterman-dorner-2012
    type: supersedes
    note: "No PROV term fits. The authors say (p. 22) their data replace the Canadian component of earlier databases, PD2012 among them; the data were compiled anew from regional experts (p. 2)."
    cites: [ogden2015]
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. The data came from regional experts and were compiled with the data providers' guidance (p. 2)."
    cites: [ogden2015]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Ogden et al. 2015 BC productivity database (DFO)

- **Who.** A.D. Ogden, J.R. Irvine, K.K. English, S. Grant, K.D. Hyatt, L. Godbout and C.A. Holt; the title page gives DFO's Pacific Biological Station as the address.[^ogden2015]
- **What.** Recruits per spawner for BC sockeye, pink and chum, with data quality ratings (abstract). The annual data came from regional experts, recruitment was calculated with the data providers' guidance, and some series were left out on the experts' advice (abstract; p. 2).[^ogden2015]
- **Derived from.** A new compilation. The authors say it replaces the Canadian component of earlier databases, among them PD2012, Dorner et al. 2008 and Mantua et al. 2007, and that a first comparison showed some major differences (p. 22).[^ogden2015]
- **History it records.** The SFU database of 29 sockeye, 43 pink and 67 chum populations, later updated by Dorner and Ruggerone for MALBEC (p. 1).[^ogden2015]
- **Where held.** The Government of Canada Open Data Portal, as four CSV files, one RTF file and the report PDF (p. 8). The report links the portal's DFO listing, not a dataset record, and states no licence.[^ogden2015]
- **Evidence.** Full text read. The portal record, with its identifier and licence, was not read.

[^ogden2015]: Ogden et al. 2015, DFO Canadian Technical Report of Fisheries and Aquatic Sciences 3130, read in full.
