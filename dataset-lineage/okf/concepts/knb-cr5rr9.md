---
type: Reference
title: "KNB version 10.5063/CR5RR9 (2021-08-12, current)"
description: "The current KNB version: a metadata-only upgrade to EML 2.2.0 with the same data file as F1891459."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.5063/CR5RR9"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: d1-cr5rr9
    resource: "https://cn.dataone.org/cn/v2/meta/doi:10.5063/CR5RR9"
    title: "DataONE system metadata for doi:10.5063/CR5RR9"
    author: "DataONE"
    published: "2021-08-12"
  - id: eml-current
    resource: "https://knb.ecoinformatics.org/knb/d1/mn/v2/object/doi%3A10.5063%2FCR5RR9"
    title: "Sockeye salmon brood tables, northeastern Pacific, 1922-2016 (EML of the current version)"
    author: "Brenner et al."
    published: "2021-08-12"
  - id: datacite-cr5rr9
    resource: "https://api.datacite.org/dois/10.5063/CR5RR9"
    title: "DataCite records and events for the seven KNB DOIs"
    author: "DataCite"
  - id: orcid
    resource: "https://pub.orcid.org/v3.0/0000-0002-5300-3075/person"
    title: "ORCID public record for the submitter iD"
    author: "ORCID"
relationships:
  - to: concepts/knb-f1891459
    type: supersedes
    note: "PROV prov:wasRevisionOf. A metadata-only revision: the same data file, with the EML upgraded to 2.2.0 and semantic annotations added."
    cites: [d1-cr5rr9]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# KNB version 10.5063/CR5RR9 (2021-08-12, current)

- **Who.** Submitted by S. Shanny-Csik of NCEAS (name from the ORCID record);[^orcid] the rights holder is the SASAP group.[^d1-cr5rr9]
- **What.** Metadata only: this version obsoletes F1891459, and no new data file was uploaded.[^d1-cr5rr9] The EML moves to version 2.2.0 and carries 35 semantic annotations. Its packageId still names doi:10.5063/F1891459.[^eml-current]
- **Licence.** The EML says "no restrictions".[^eml-current] The DataCite record has no rights field.[^datacite-cr5rr9]
- **Practice gap.** DataCite holds no version links between the seven KNB DOIs and no citation events for CR5RR9 or F1891459 (checked 2026-12-10). Tools that read DataCite cannot join the seven DOIs into one record, and the Connors et al. 2020 citation to F1891459 is not counted in DataCite.[^datacite-cr5rr9]

[^d1-cr5rr9]: DataONE system metadata (dateUploaded, formatId, obsoletes, rightsHolder).
[^eml-current]: EML metadata of doi:10.5063/CR5RR9 (packageId, annotations, intellectualRights).
[^datacite-cr5rr9]: DataCite REST API and events API, read on 2026-12-10.
[^orcid]: ORCID public record for 0000-0002-5300-3075.
