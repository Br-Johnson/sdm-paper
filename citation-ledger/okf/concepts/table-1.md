---
type: Reference
title: "Citation check: Table 1"
description: "Citation check of Table 1: 17 supported, 1 partly supported."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: github-com-salmon-data-mobilization-salmon-domai
    resource: "https://github.com/salmon-data-mobilization/salmon-domain-ontology/"
    title: "Web page linked from the manuscript: github.com/salmon-data-mobilization/salmon-domain-ontology/"
  - id: knb-ecoinformatics-org-knb-d1-mn-v2-node
    resource: "https://knb.ecoinformatics.org/knb/d1/mn/v2/node"
    title: "Web page named in the manuscript: knb.ecoinformatics.org/knb/d1/mn/v2/node"
  - id: zenodo-org
    resource: "https://zenodo.org/"
    title: "Web page named in the manuscript: zenodo.org/"
  - id: orcid-org
    resource: "https://orcid.org/"
    title: "Web page named in the manuscript: orcid.org/"
  - id: api-ror-org-v2-organizations-query-salmon
    resource: "https://api.ror.org/v2/organizations?query=salmon"
    title: "Web page named in the manuscript: api.ror.org/v2/organizations?query=salmon"
  - id: datacite-org
    resource: "https://datacite.org/"
    title: "Web page named in the manuscript: datacite.org/"
  - id: eml-ecoinformatics-org
    resource: "https://eml.ecoinformatics.org/"
    title: "Web page named in the manuscript: eml.ecoinformatics.org/"
  - id: api-github-com-repos-gbif-dwc-dp
    resource: "https://api.github.com/repos/gbif/dwc-dp"
    title: "Web page named in the manuscript: api.github.com/repos/gbif/dwc-dp"
  - id: github-com-salmon-data-mobilization-smn-data-pkg
    resource: "https://github.com/salmon-data-mobilization/smn-data-pkg"
    title: "Web page linked from the manuscript: github.com/salmon-data-mobilization/smn-data-pkg"
  - id: mapping-commons-github-io-sssom
    resource: "https://mapping-commons.github.io/sssom/"
    title: "Web page linked from the manuscript: mapping-commons.github.io/sssom/"
  - id: api-gbif-org-v1-dataset-72de3af4-1572-4f2d-8006
    resource: "https://api.gbif.org/v1/dataset/72de3af4-1572-4f2d-8006-2bfa2007065c"
    title: "Web page named in the manuscript: api.gbif.org/v1/dataset/72de3af4-1572-4f2d-8006-2bfa2007065c"
  - id: frdr-dfdr-ca-repo
    resource: "https://www.frdr-dfdr.ca/repo/"
    title: "Web page named in the manuscript: frdr-dfdr.ca/repo/"
  - id: sciencebase-gov-catalog
    resource: "https://www.sciencebase.gov/catalog/"
    title: "Web page named in the manuscript: sciencebase.gov/catalog/"
  - id: docs-github-com-en-repositories-archiving-a-gith
    resource: "https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content"
    title: "Web page named in the manuscript: docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-conte"
  - id: creativecommons-org-licenses-by-4-0-deed-en
    resource: "https://creativecommons.org/licenses/by/4.0/deed.en"
    title: "Web page named in the manuscript: creativecommons.org/licenses/by/4.0/deed.en"
  - id: countermetrics-org
    resource: "https://www.countermetrics.org/"
    title: "Web page named in the manuscript: countermetrics.org/"
  - id: rd-alliance-org-groups-salmon-research-and-monit
    resource: "https://www.rd-alliance.org/groups/salmon-research-and-monitoring-ig/members/all-members/"
    title: "Web page named in the manuscript: rd-alliance.org/groups/salmon-research-and-monitoring-ig/members/all-members/"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: Table 1

How the claims in Table 1 of index.qmd (the best practices), checked against the pages it links were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **T1-01, supported.** The paper says: "Reuse terms from a domain ontology, such as the Salmon Domain Ontology.". Linked page, repository description: "Shared salmon interoperability ontology for cross-organization data integration".[^github-com-salmon-data-mobilization-salmon-domai] Note: the only linked item in Table 1; resolves to the ontology repository
* **T1-02, supported.** The paper says: "Knowledge Network for Biocomplexity". Page checked (named, not linked), KNB node API: "<name>KNB Data Repository</name>".[^knb-ecoinformatics-org-knb-d1-mn-v2-node]
* **T1-03, supported.** The paper says: "Zenodo". Page checked (named, not linked), page title: "Zenodo".[^zenodo-org]
* **T1-04, supported.** The paper says: "Encourage ORCID use for researchers.". Page checked (named, not linked), page title: "ORCID".[^orcid-org]
* **T1-05, supported.** The paper says: "Use Research Organization Registry IDs for organizations.". Page checked (named, not linked), ROR API v2: "'id':'https://ror.org/04901nj56'".[^api-ror-org-v2-organizations-query-salmon]
* **T1-06, supported.** The paper says: "Assign DOIs via DataCite for data packages.". Page checked (named, not linked), page title: "DataCite – Connecting Research, Advancing Knowledge".[^datacite-org]
* **T1-07, supported.** The paper says: "Adopt ISO 19115, Ecological Metadata Language, or DataCite metadata standards.". Page checked (named, not linked), page title: "Ecological Metadata Language (EML)".[^eml-ecoinformatics-org] Note: EML and DataCite pages load; ISO 19115 is described on the FGDC ISO standards page (iso.org blocks scripts)
* **T1-08, supported.** The paper says: "Model datasets using the Darwin Core Data Package model or the Salmon Data Package.". Page checked (named, not linked), repository description (GitHub API): "Darwin Core Data Package schemas".[^api-github-com-repos-gbif-dwc-dp] Note: Aligned in commit 69d2f01: Table 1 now also names the Salmon Data Package, as Appendix 1 row 4.2 does (see T1-17).
* **T1-16, supported.** The paper says: "Salmon Domain Ontology". Linked page, repository README: "The Salmon Domain Ontology (smn:) provides an umbrella for connecting salmon data across organizations".[^github-com-salmon-data-mobilization-salmon-domai] Note: Added in commit 69d2f01.
* **T1-17, supported.** The paper says: "Salmon Data Package". Linked page, repository description: "A salmon data specific profile of the Frictionless Data Package specification".[^github-com-salmon-data-mobilization-smn-data-pkg] Note: Added in commit 69d2f01.
* **T1-18, partly supported.** The paper says: "Simple Standard for Sharing Ontological Mappings". Linked page, page title: "A Simple Standard for Sharing Ontology Mappings (SSSOM)".[^mapping-commons-github-io-sssom] Note: Added in commit ce40088 (accepted by Brett). The 2022 SSSOM paper in Database uses 'Ontological Mappings', but the linked page uses 'Ontology Mappings'. Fix: 'Simple Standard for Sharing Ontology Mappings', to match the linked page.
* **T1-09, supported.** The paper says: "Global Biodiversity Information Facility". Page checked (named, not linked), GBIF API dataset record: "'title':'Hakai Institute Juvenile Salmon Program'".[^api-gbif-org-v1-dataset-72de3af4-1572-4f2d-8006]
* **T1-10, supported.** The paper says: "Federated Research Data Repository". Page checked (named, not linked), page title: "Home | FRDR-DFDR".[^frdr-dfdr-ca-repo]
* **T1-11, supported.** The paper says: "U.S. Geological Survey ScienceBase". Page checked (named, not linked), page title: "ScienceBase Catalog Home".[^sciencebase-gov-catalog]
* **T1-12, supported.** The paper says: "Use GitHub for transparent collaboration and GitHub with Zenodo for DOI assignment and preservation.". Page checked (named, not linked), page title: "Issuing a persistent identifier for your repository with Zenodo".[^docs-github-com-en-repositories-archiving-a-gith]
* **T1-13, supported.** The paper says: "License data under CC BY 4.0.". Page checked (named, not linked), page title: "Deed - Attribution 4.0 International - Creative Commons".[^creativecommons-org-licenses-by-4-0-deed-en]
* **T1-14, supported.** The paper says: "Use COUNTER metrics and DataCite APIs to monitor reuse.". Page checked (named, not linked), page title: "Home - COUNTER Metrics".[^countermetrics-org] Note: COUNTER and DataCite REST API documentation pages load
* **T1-15, supported.** The paper says: "Join a community of practice for your domain, such as the Research Data Alliance Salmon Research and Monitoring Interest Group.". Page checked (named, not linked), page title: "Salmon Research and Monitoring IG Members".[^rd-alliance-org-groups-salmon-research-and-monit]

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`github-com-salmon-data-mobilization-salmon-domai`](https://github.com/salmon-data-mobilization/salmon-domain-ontology/) | fetch (HTTP 200) | yes | repository description; repository README | “Shared salmon interoperability ontology for cross-organization data integration” |
| [`knb-ecoinformatics-org-knb-d1-mn-v2-node`](https://knb.ecoinformatics.org/knb/d1/mn/v2/node) | fetch (HTTP 200) | yes | KNB node API | “&lt;name&gt;KNB Data Repository&lt;/name&gt;” |
| [`zenodo-org`](https://zenodo.org/) | fetch (HTTP 200) | yes | page title |  |
| [`orcid-org`](https://orcid.org/) | fetch (HTTP 200) | yes | page title |  |
| [`api-ror-org-v2-organizations-query-salmon`](https://api.ror.org/v2/organizations?query=salmon) | fetch (HTTP 200) | yes | ROR API v2 |  |
| [`datacite-org`](https://datacite.org/) | fetch (HTTP 200) | yes | page title | “DataCite – Connecting Research, Advancing Knowledge” |
| [`eml-ecoinformatics-org`](https://eml.ecoinformatics.org/) | fetch (HTTP 200) | yes | page title | “Ecological Metadata Language (EML)” |
| [`api-github-com-repos-gbif-dwc-dp`](https://api.github.com/repos/gbif/dwc-dp) | fetch (HTTP 200) | yes | repository description (GitHub API) | “Darwin Core Data Package schemas” |
| [`github-com-salmon-data-mobilization-smn-data-pkg`](https://github.com/salmon-data-mobilization/smn-data-pkg) | fetch (HTTP 200) | yes | repository description | “A salmon data specific profile of the Frictionless Data Package specification” |
| [`mapping-commons-github-io-sssom`](https://mapping-commons.github.io/sssom/) | fetch (HTTP 200) | yes | page title | “A Simple Standard for Sharing Ontology Mappings (SSSOM)” |
| [`api-gbif-org-v1-dataset-72de3af4-1572-4f2d-8006`](https://api.gbif.org/v1/dataset/72de3af4-1572-4f2d-8006-2bfa2007065c) | fetch (HTTP 200) | yes | GBIF API dataset record |  |
| [`frdr-dfdr-ca-repo`](https://www.frdr-dfdr.ca/repo/) | fetch (HTTP 200) | yes | page title | “Home \| FRDR-DFDR” |
| [`sciencebase-gov-catalog`](https://www.sciencebase.gov/catalog/) | fetch (HTTP 200) | yes | page title | “ScienceBase Catalog Home” |
| [`docs-github-com-en-repositories-archiving-a-gith`](https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content) | fetch (HTTP 200) | yes | page title | “Issuing a persistent identifier for your repository with Zenodo” |
| [`creativecommons-org-licenses-by-4-0-deed-en`](https://creativecommons.org/licenses/by/4.0/deed.en) | fetch (HTTP 200) | yes | page title | “Deed - Attribution 4.0 International - Creative Commons” |
| [`countermetrics-org`](https://www.countermetrics.org/) | fetch (HTTP 200) | yes | page title | “Home - COUNTER Metrics” |
| [`rd-alliance-org-groups-salmon-research-and-monit`](https://www.rd-alliance.org/groups/salmon-research-and-monitoring-ig/members/all-members/) | fetch (HTTP 200) | yes | page title | “Salmon Research and Monitoring IG Members” |

[^github-com-salmon-data-mobilization-salmon-domai]: Web page, https://github.com/salmon-data-mobilization/salmon-domain-ontology/. Checked at: repository description; repository README.
[^knb-ecoinformatics-org-knb-d1-mn-v2-node]: Web page, https://knb.ecoinformatics.org/knb/d1/mn/v2/node. Checked at: KNB node API.
[^zenodo-org]: Web page, https://zenodo.org/. Checked at: page title.
[^orcid-org]: Web page, https://orcid.org/. Checked at: page title.
[^api-ror-org-v2-organizations-query-salmon]: Web page, https://api.ror.org/v2/organizations?query=salmon. Checked at: ROR API v2.
[^datacite-org]: Web page, https://datacite.org/. Checked at: page title.
[^eml-ecoinformatics-org]: Web page, https://eml.ecoinformatics.org/. Checked at: page title.
[^api-github-com-repos-gbif-dwc-dp]: Web page, https://api.github.com/repos/gbif/dwc-dp. Checked at: repository description (GitHub API).
[^github-com-salmon-data-mobilization-smn-data-pkg]: Web page, https://github.com/salmon-data-mobilization/smn-data-pkg. Checked at: repository description.
[^mapping-commons-github-io-sssom]: Web page, https://mapping-commons.github.io/sssom/. Checked at: page title.
[^api-gbif-org-v1-dataset-72de3af4-1572-4f2d-8006]: Web page, https://api.gbif.org/v1/dataset/72de3af4-1572-4f2d-8006-2bfa2007065c. Checked at: GBIF API dataset record.
[^frdr-dfdr-ca-repo]: Web page, https://www.frdr-dfdr.ca/repo/. Checked at: page title.
[^sciencebase-gov-catalog]: Web page, https://www.sciencebase.gov/catalog/. Checked at: page title.
[^docs-github-com-en-repositories-archiving-a-gith]: Web page, https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content. Checked at: page title.
[^creativecommons-org-licenses-by-4-0-deed-en]: Web page, https://creativecommons.org/licenses/by/4.0/deed.en. Checked at: page title.
[^countermetrics-org]: Web page, https://www.countermetrics.org/. Checked at: page title.
[^rd-alliance-org-groups-salmon-research-and-monit]: Web page, https://www.rd-alliance.org/groups/salmon-research-and-monitoring-ig/members/all-members/. Checked at: page title.
