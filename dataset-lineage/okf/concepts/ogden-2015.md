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
  - id: ogd-record
    resource: "https://open.canada.ca/data/en/dataset/3d659575-4125-44b4-8d8f-c050d6624758"
    title: "Productivity (Recruits-per-Spawner) data for Sockeye, Pink, and Chum Salmon from British Columbia (Open Government Portal record)"
    author: "Fisheries and Oceans Canada"
    published: "2016-09-25"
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
- **Where held.** The Government of Canada Open Data Portal, as four CSV files, one RTF file and the report PDF (p. 8). The report links the portal's DFO listing, not a dataset record, and states no licence.[^ogden2015] The DFO record on the Open Government Portal names Fisheries and Oceans Canada as the owner organization and the Ecosystems Science Division of Pacific Science as the section, and gives a maintainer email address. It was published on 2016-09-25, and its portal release date is 2015-10-29. It uses the Open Government Licence – Canada and has no DOI. It now holds 8 files: the report PDF, three data CSV files, two data dictionaries and two readme files. The record was last changed on 2025-01-31, and the data CSV files on 2024-02-23.[^ogd-record]
- **Evidence.** Full text read. The portal record was read through the portal's CKAN API on 2026-12-11; its data files were not read.

[^ogden2015]: Ogden et al. 2015, DFO Canadian Technical Report of Fisheries and Aquatic Sciences 3130, read in full.
[^ogd-record]: Open Government Portal record 3d659575-4125-44b4-8d8f-c050d6624758 (fields organization, org_section, maintainer_email, date_published, portal_release_date, date_modified, license_title, digital_object_identifier and resources), read on 2026-12-11.
