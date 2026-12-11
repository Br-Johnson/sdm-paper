---
type: Reference
title: "KNB version 10.5063/F18S4N6X (2019-03-19)"
description: "A metadata revision of the KNB brood tables and the only KNB DOI with a recorded citation."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.5063/F18S4N6X"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: d1-f18s4n6x
    resource: "https://cn.dataone.org/cn/v2/meta/doi:10.5063/F18S4N6X"
    title: "DataONE system metadata for doi:10.5063/F18S4N6X"
    author: "DataONE"
    published: "2019-03-19"
  - id: knb-data
    resource: "scope: KNB data files knb.92100.1 and urn:uuid b1a24f26, cb46714d, c747eee7 and 8371e85b, compared on 2026-12-10"
    title: "KNB brood-table data file versions"
    author: "Brenner et al."
  - id: datacite-events
    resource: "https://api.datacite.org/events?obj-id=https://doi.org/10.5063/f18s4n6x"
    title: "DataCite events for 10.5063/F18S4N6X"
    author: "DataCite"
relationships:
  - to: concepts/knb-2017
    type: supersedes
    note: "PROV prov:wasRevisionOf. The DataONE obsoletes chain links this DOI back to F12805WJ and through it to the 2017 release."
    cites: [d1-f18s4n6x]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# KNB version 10.5063/F18S4N6X (2019-03-19)

- **Who.** Submitted by J. Clark (NCEAS); the rights holder is the SASAP group.[^d1-f18s4n6x]
- **What.** A metadata revision (57 KB of EML). It obsoletes F12805WJ.[^d1-f18s4n6x] The newest data file at that date is the 2018-03-09 version, with 49 stocks and brood years to 2017, although the title says 1922–2016.[^knb-data]
- **Use.** DataCite records one citation: Malick 2020 cites this DOI (event dated 2022-07-20, from Crossref).[^datacite-events]
- **Practice.** A citation to a versioned DOI lets a reader find the exact metadata version used. The title's year range was not updated when the data grew.

[^d1-f18s4n6x]: DataONE system metadata (dateUploaded, submitter, rightsHolder, obsoletes).
[^knb-data]: The KNB data file versions, compared on 2026-12-10.
[^datacite-events]: DataCite events API, read on 2026-12-10.
