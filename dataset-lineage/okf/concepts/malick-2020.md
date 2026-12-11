---
type: Reference
title: "Malick 2020 (Fisheries Oceanography)"
description: "A reuse of the KNB brood tables that cites the versioned DOI 10.5063/F18S4N6X."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.1111/fog.12469"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: malick2020
    resource: "https://doi.org/10.1111/fog.12469"
    title: "Time-varying relationships between ocean conditions and sockeye salmon productivity"
    author: "Malick"
    published: "2020-02-17"
  - id: crossref-fog12469
    resource: "https://api.crossref.org/works/10.1111/fog.12469"
    title: "Crossref metadata for 10.1111/fog.12469, with the reference list"
    author: "Crossref"
relationships:
  - to: concepts/knb-f18s4n6x
    type: depends_on
    note: "PROV prov:wasDerivedFrom. The paper's reference list cites the F18S4N6X DOI, as Crossref and DataCite both record."
    cites: [crossref-fog12469]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Malick 2020 (Fisheries Oceanography)

- **Who.** M.J. Malick.[^malick2020]
- **What.** Time-varying relationships between ocean conditions and sockeye productivity; Fisheries Oceanography 29(3):265–275.[^malick2020]
- **Data.** The reference list cites Brenner, Ruggerone, Connors, Clark and Freund (2017), "Sockeye salmon brood tables Northeastern Pacific 1922–2016", doi:10.5063/F18S4N6X.[^crossref-fog12469]
- **Evidence.** Crossref metadata only. The paper was not read, so how the data were used is not known.

[^malick2020]: Malick 2020, Fisheries Oceanography 29(3):265–275.
[^crossref-fog12469]: Crossref works API, reference list, read on 2026-12-10.
