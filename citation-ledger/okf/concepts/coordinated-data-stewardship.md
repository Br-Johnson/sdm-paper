---
type: Reference
title: "Citation check: Coordinated data stewardship"
description: "Citation check of Coordinated data stewardship: 7 supported."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: environm2007
    resource: "https://doi.org/10.17226/12017"
    title: "Environmental data management at NOAA: Archiving, stewardship, and access"
    author: "National Research Council"
    published: "2007"
  - id: peng2018
    resource: "https://doi.org/10.5334/dsj-2018-015"
    title: "A conceptual enterprise framework for managing scientific data stewardship"
    author: "Peng et al."
    published: "2018"
  - id: plotkin2014
    resource: "https://doi.org/10.1016/c2012-0-07057-3"
    title: "Data stewardship"
    author: "Plotkin"
    published: "2014"
  - id: bull2022
    resource: "https://doi.org/10.1093/icesjms/fsac099"
    title: "The likely suspects framework: The need for a life cycle approach for managing Atlantic salmon (\\emphSalmo salar) stocks across multiple scales"
    author: "Bull et al."
    published: "2022"
  - id: ward-surveyjoin-2025
    resource: "https://doi.org/10.1101/2025.03.14.643022"
    title: "surveyjoin: A standardized database of fisheries bottom trawl surveys in the Northeast Pacific Ocean"
    author: "Ward et al."
    published: "2025"
  - id: carroll2020
    resource: "https://doi.org/10.5334/dsj-2020-043"
    title: "The CARE Principles for Indigenous Data Governance"
    author: "Carroll et al."
    published: "2020"
  - id: johnson2024
    resource: "https://doi.org/10.23849/npafcb7/6a4ddpde4"
    title: "Data mobilization through the International Year of the Salmon ocean observing system"
    author: "Johnson and van der Stap"
    published: "2024"
  - id: wilkinson2016
    resource: "https://doi.org/10.1038/sdata.2016.18"
    title: "The FAIR Guiding Principles for scientific data management and stewardship"
    author: "Wilkinson et al."
    published: "2016"
  - id: gofair-a12-auth
    resource: "https://www.go-fair.org/fair-principles/a1-2-protocol-allows-authentication-authorisation-required/"
    title: "A1.2: The protocol allows for an authentication and authorisation procedure, where necessary"
    author: "GO FAIR Initiative"
  - id: landi-2020-a-of-fair
    resource: "https://doi.org/10.1162/dint_a_00027"
    title: "The “A” of FAIR – As Open as Possible, as Closed as Necessary"
    author: "Landi et al."
    published: "2020"
  - id: localcontexts2025
    resource: "https://localcontexts.org/"
    title: "Local Contexts: Grounding Indigenous rights in data and collections"
    author: "Local Contexts"
    published: "2025"
  - id: montenegro2019
    resource: "https://doi.org/10.1108/jd-08-2018-0124"
    title: "Subverting the universality of metadata standards"
    author: "Montenegro"
    published: "2019"
  - id: carroll-2021-operationalizing-care-fair
    resource: "https://doi.org/10.1038/s41597-021-00892-0"
    title: "Operationalizing the CARE and FAIR principles for Indigenous data futures"
    author: "Carroll et al."
    published: "2021"
  - id: gbif-2020-sensitive-species-best-practices
    resource: "https://doi.org/10.15468/doc-5jp4-5g10"
    title: "Current Best Practices for Generalizing Sensitive Species Occurrence Data"
    author: "Chapman"
    published: "2020"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: Coordinated data stewardship

How the claims in "Coordinated Data Stewardship" in index.qmd (framework for action, the role of salmon data stewards and Box 1) were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C29, supported.** The paper says: "Data stewardship encompasses the coordinated practices, roles, and responsibilities". Source, p. 41: "Data stewardship encompasses all activities that preserve and improve the information content, accessibility, and usability of data and metadata".[^environm2007] Source, text: "clearly identified roles and responsibilities, such as the stewardship roles in Table 3, can help institutions effectively manage their human resources".[^peng2018] Source: no supporting passage recorded.[^plotkin2014] Note: NRC (2007, p. 41) defines data stewardship as encompassing 'all activities that preserve and improve the information content, accessibility, and usability of data and metadata', with assigned organizational responsibility (Principle 6). Peng et al. support the roles and responsibilities. The sentence adapts NRC's definition; consider 'adapted from'. Plotkin 2014 not read (book).
* **C30, supported.** The paper says: "enabling the rapid production of regionally integrated, robust data". Source, p. 1445 (abstract): "existing and new data and models that are urgently needed for assisting the conservation and future stewardship of salmon stocks".[^bull2022] Source, Introduction (PeerJ version): "Combining data across jurisdictions can help address these challenges".[^ward-surveyjoin-2025] Note: Ward et al. is cited as the bioRxiv preprint; the paper is now published in PeerJ (see references.csv).
* **C31, supported.** The paper says: "particularly critical in transboundary contexts where data integration requires navigating complex jurisdictional boundaries". Source, Introduction (PeerJ version): "differences in data collection methods, priorities, and governance structures".[^ward-surveyjoin-2025] Note: Fixed in commit 9419459: 'and cultural' is gone. Ward et al. describe 'differences in data collection methods, priorities, and governance structures' across jurisdictions (Introduction).
* **C32, supported.** The paper says: "should follow established open science standards and principles". Source, title: "The CARE Principles for Indigenous Data Governance".[^carroll2020] Source, p. 51: "are moving towards open science and open data".[^johnson2024] Source, title: "The FAIR Guiding Principles for scientific data management and stewardship".[^wilkinson2016]
* **C33, supported.** The paper says: "but it does not require unrestricted openness". Source, A1.2 page: "need to know how they can be accessed, possibly including authentication and authorisation".[^gofair-a12-auth] Source, title: "As Open as Possible, as Closed as Necessary".[^landi-2020-a-of-fair]
* **C34, supported.** The paper says: "stewards can document consent constraints in metadata fields". Source, page text: "Local Contexts Labels and Notices were created to ground intellectual and cultural property rights in cultural heritage, data, and genetic resources within digital environments".[^localcontexts2025] Source, p. 739: "The TK labels are a set of 17 digital tags (see Figure 1) that can be included as associated metadata ... As a largely educational extra-legal initiative".[^montenegro2019] Note: Fixed in commit 9419459: the citations now sit after 'metadata fields'. Montenegro, now read in full: TK Labels are 'digital tags' added 'as associated metadata', and they are 'a largely educational extra-legal initiative' (p. 739), so they record protocols but do not enforce access. Optional: Montenegro also describes the Mukurtu CMS, which lets communities 'define privacy settings and levels of access' by cultural protocol (p. 731). Cite it after 'user roles' if you want a source there.
* **C35, supported.** The paper says: "particularly critical for sensitive data such as Traditional Knowledge and sensitive habitat locations". Source, text: "The CARE Principles should not be thought of as only applying to Indigenous Knowledge or Traditional Knowledge but also scientific data".[^carroll-2021-operationalizing-care-fair] Source, title: "Current Best Practices for Generalizing Sensitive Species Occurrence Data".[^gbif-2020-sensitive-species-best-practices]

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`environm2007`](https://doi.org/10.17226/12017) | CrossRef | record only | p. 41 | “Data stewardship encompasses all activities that preserve and improve the information content, accessibility, and usability of data and metadata” |
| [`peng2018`](https://doi.org/10.5334/dsj-2018-015) | CrossRef | yes | text | “clearly identified roles and responsibilities, such as the stewardship roles in Table 3, can help institutions effectively manage their human resources” |
| [`plotkin2014`](https://doi.org/10.1016/c2012-0-07057-3) | CrossRef | record only | record only |  |
| [`bull2022`](https://doi.org/10.1093/icesjms/fsac099) | CrossRef | yes | p. 1445 (abstract) | “existing and new data and models that are urgently needed for assisting the conservation and future stewardship of salmon stocks” |
| [`ward-surveyjoin-2025`](https://doi.org/10.1101/2025.03.14.643022) | CrossRef | yes | Introduction (PeerJ version) | “Combining data across jurisdictions can help address these challenges” |
| [`carroll2020`](https://doi.org/10.5334/dsj-2020-043) | CrossRef | yes | title | “The CARE Principles for Indigenous Data Governance” |
| [`johnson2024`](https://doi.org/10.23849/npafcb7/6a4ddpde4) | CrossRef | yes | p. 51 | “are moving towards open science and open data” |
| [`wilkinson2016`](https://doi.org/10.1038/sdata.2016.18) | CrossRef | yes | title | “The FAIR Guiding Principles for scientific data management and stewardship” |
| [`gofair-a12-auth`](https://www.go-fair.org/fair-principles/a1-2-protocol-allows-authentication-authorisation-required/) | fetch (HTTP 200) | yes | A1.2 page | “need to know how they can be accessed, possibly including authentication and authorisation” |
| [`landi-2020-a-of-fair`](https://doi.org/10.1162/dint_a_00027) | CrossRef | yes | title | “As Open as Possible, as Closed as Necessary” |
| [`localcontexts2025`](https://localcontexts.org/) | fetch (HTTP 200) | yes | page text | “Local Contexts Labels and Notices were created to ground intellectual and cultural property rights in cultural heritage, data, and genetic resources within digital environments” |
| [`montenegro2019`](https://doi.org/10.1108/jd-08-2018-0124) | CrossRef | yes | p. 739 | “The TK labels are a set of 17 digital tags (see Figure 1) that can be included as associated metadata ... As a largely educational extra-legal initiative” |
| [`carroll-2021-operationalizing-care-fair`](https://doi.org/10.1038/s41597-021-00892-0) | CrossRef | yes | text | “The CARE Principles should not be thought of as only applying to Indigenous Knowledge or Traditional Knowledge but also scientific data” |
| [`gbif-2020-sensitive-species-best-practices`](https://doi.org/10.15468/doc-5jp4-5g10) | datacite record; DOI resolves | yes | title | “Current Best Practices for Generalizing Sensitive Species Occurrence Data” |

[^environm2007]: National Research Council (2007). Environmental data management at NOAA: Archiving, stewardship, and access. Checked at: p. 41.
[^peng2018]: Peng et al. (2018). A conceptual enterprise framework for managing scientific data stewardship. Checked at: text.
[^plotkin2014]: Plotkin (2014). Data stewardship. No passage located.
[^bull2022]: Bull et al. (2022). The likely suspects framework: The need for a life cycle approach for managing Atlantic salmon (\emphSalmo salar) stocks across multiple scales. Checked at: p. 1445 (abstract).
[^ward-surveyjoin-2025]: Ward et al. (2025). surveyjoin: A standardized database of fisheries bottom trawl surveys in the Northeast Pacific Ocean. Checked at: Introduction (PeerJ version).
[^carroll2020]: Carroll et al. (2020). The CARE Principles for Indigenous Data Governance. Checked at: title.
[^johnson2024]: Johnson and van der Stap (2024). Data mobilization through the International Year of the Salmon ocean observing system. Checked at: p. 51.
[^wilkinson2016]: Wilkinson et al. (2016). The FAIR Guiding Principles for scientific data management and stewardship. Checked at: title.
[^gofair-a12-auth]: A1.2: The protocol allows for an authentication and authorisation procedure, where necessary. Checked at: A1.2 page.
[^landi-2020-a-of-fair]: Landi et al. (2020). The “A” of FAIR – As Open as Possible, as Closed as Necessary. Checked at: title.
[^localcontexts2025]: Local Contexts (2025). Local Contexts: Grounding Indigenous rights in data and collections. Checked at: page text.
[^montenegro2019]: Montenegro (2019). Subverting the universality of metadata standards. Checked at: p. 739.
[^carroll-2021-operationalizing-care-fair]: Carroll et al. (2021). Operationalizing the CARE and FAIR principles for Indigenous data futures. Checked at: text.
[^gbif-2020-sensitive-species-best-practices]: Chapman (2020). Current Best Practices for Generalizing Sensitive Species Occurrence Data. Checked at: title.
