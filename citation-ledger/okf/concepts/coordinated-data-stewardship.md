---
type: Reference
title: "Citation check: Coordinated data stewardship"
description: "Citation check of Coordinated data stewardship: 12 supported."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: bull2022
    resource: "https://doi.org/10.1093/icesjms/fsac099"
    title: "The likely suspects framework: The need for a life cycle approach for managing Atlantic salmon (\\emphSalmo salar) stocks across multiple scales"
    author: "Bull et al."
    published: "2022"
  - id: ward-surveyjoin-2025
    resource: "https://doi.org/10.7717/peerj.19964"
    title: "surveyjoin: A standardized database of scientific trawl surveys in the Northeast Pacific Ocean"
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
  - id: landi-2020-a-of-fair
    resource: "https://doi.org/10.1162/dint_a_00027"
    title: "The “A” of FAIR – As Open as Possible, as Closed as Necessary"
    author: "Landi et al."
    published: "2020"
  - id: montenegro2019
    resource: "https://doi.org/10.1108/jd-08-2018-0124"
    title: "Subverting the universality of metadata standards: The TK labels as a tool to promote Indigenous data sovereignty"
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
  - id: katz2019
    resource: "https://doi.org/10.1002/ecs2.2920"
    title: "Data system design alters meaning in ecological data: Salmon habitat restoration across the U.S. Pacific Northwest"
    author: "Katz et al."
    published: "2019"
  - id: lin2020
    resource: "https://doi.org/10.1038/s41597-020-0486-7"
    title: "The TRUST Principles for digital repositories"
    author: "Lin et al."
    published: "2020"
  - id: evans2004
    resource: "scope: book, Domain-driven design: Tackling complexity in the heart of software"
    title: "Domain-driven design: Tackling complexity in the heart of software"
    author: "Evans"
    published: "2004"
  - id: studer1998
    resource: "https://doi.org/10.1016/S0169-023X(97)00056-6"
    title: "Knowledge engineering: Principles and methods"
    author: "Studer et al."
    published: "1998"
  - id: conway1968
    resource: "scope: article, How do committees invent?"
    title: "How do committees invent?"
    author: "Conway"
    published: "1968"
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

* **C30, supported.** The paper says: "enabling the rapid production of regionally integrated, robust data". Source, p. 1445 (abstract): "existing and new data and models that are urgently needed for assisting the conservation and future stewardship of salmon stocks".[^bull2022] Source, Introduction (PeerJ version): "Combining data across jurisdictions can help address these challenges".[^ward-surveyjoin-2025] Note: Ward et al. is cited as the bioRxiv preprint; the paper is now published in PeerJ (see references.csv).
* **C31, supported.** The paper says: "particularly critical in transboundary contexts where data integration requires navigating complex jurisdictional boundaries". Source, Introduction (PeerJ version): "differences in data collection methods, priorities, and governance structures".[^ward-surveyjoin-2025] Note: Fixed in commit 9419459: 'and cultural' is gone. Ward et al. describe 'differences in data collection methods, priorities, and governance structures' across jurisdictions (Introduction).
* **C32, supported.** The paper says: "should follow established open science standards and principles". Source, title: "The CARE Principles for Indigenous Data Governance".[^carroll2020] Source, p. 51: "are moving towards open science and open data".[^johnson2024] Source, title: "The FAIR Guiding Principles for scientific data management and stewardship".[^wilkinson2016]
* **C33, supported.** The paper says: "but it does not require unrestricted openness". Source, title: "As Open as Possible, as Closed as Necessary".[^landi-2020-a-of-fair] Source, p. 50: "should be able to identify data requestors by using authentication and authorization procedures".[^landi-2020-a-of-fair] Note: Commit 57fc597 dropped the GO FAIR A1.2 page (D4); Landi et al. 2020 (p. 50) covers authentication and authorization.
* **C34, supported.** The paper says: "documenting consent constraints and access levels in metadata". Source, p. 739: "The TK labels are a set of 17 digital tags (see Figure 1) that can be included as associated metadata ... As a largely educational extra-legal initiative".[^montenegro2019] Source, p. 731: "an open source platform that allows Indigenous communities to define privacy settings and levels of access to and circulation of their digital heritage materials".[^montenegro2019] Note: Moved in commit 116fb37: the citations now follow 'access levels in metadata'. Local Contexts Labels and Notices carry cultural rights in digital records. Montenegro (read in full) describes TK Labels as digital tags added as metadata (p. 739) and the Mukurtu platform, which lets communities set privacy settings and levels of access (p. 731). Commit 57fc597 dropped Local Contexts 2025 (D5).
* **C35, supported.** The paper says: "particularly critical for sensitive data such as Traditional Knowledge and sensitive habitat locations". Source, text: "The CARE Principles should not be thought of as only applying to Indigenous Knowledge or Traditional Knowledge but also scientific data".[^carroll-2021-operationalizing-care-fair] Source, title: "Current Best Practices for Generalizing Sensitive Species Occurrence Data".[^gbif-2020-sensitive-species-best-practices]
* **C47, supported.** The paper says: "demands precise definitions of domain-specific terms and methods". Source, abstract, p. 1: "the inferences drawn from the data can change with choice of data representation or ontology".[^katz2019] Note: Added in commit 57fc597 (A2). Katz et al. 2019 put the same 49,619 salmon habitat-restoration records through three ontologies and got different inferences (abstract, p. 1). Read in full (NOAA repository copy of the published PDF).
* **C50, supported.** The paper says: "route suitable datasets through trusted repositories". Source, Context and History: "to make data FAIR whilst preserving them over time requires trustworthy digital repositories (TDRs)".[^lin2020] Note: Added in commit 57fc597 (A6). Lin et al. 2020 (Context and History): keeping data FAIR over time needs trustworthy digital repositories.
* **C51, supported.** The paper says: "by helping them build a shared language for data needs and system features". Source, DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 3: "calls for a versatile, shared team language".[^evans2004] Source, DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 4: "Recognize that a change in the language is a change to the model".[^evans2004] Note: Added in commit ce40088 (accepted by Brett). Checked against Evans's Domain-Driven Design Reference (2015), the author's own summary of the book: Ubiquitous Language calls for a shared team language used by developers and domain experts (p. 3) and says that a change in the language is a change to the model (p. 4), which supports 'keeping that language current'. Evans places the language inside one bounded context and one team; applying it to stewards who bridge biologists and IT staff is the authors' extension. The 2004 book was not read (closed).
* **C54, supported.** The paper says: "a formal, explicit specification of a shared conceptualisation". Source, Section 6.1, p. 184 (authors' copy, KIT repository, p. 25): "An ontology is a formal, explicit specification of a shared conceptualisation.".[^studer1998] Note: Added in commit 4e1889d (approved by Brett). The quote matches word for word, with the British spelling. Section 6.1, 'Definition of Ontology', p. 184 (authors' copy in the KIT repository, p. 25). The page number 184 comes from the running header of an OCR copy of the Elsevier article that the main session's subagent read; the Elsevier PDF is closed. Studer et al. say the definition is based on earlier ones in the literature.
* **C55, supported.** The paper says: "building one is a social task of reaching agreement as well as a technical one". Source, Section 6.1, p. 184 (authors' copy, KIT repository, p. 25): "reflects the notion that an ontology captures consensual knowledge, that is, it is not private to some individual, but accepted by a group".[^studer1998] Note: Added in commit 4e1889d. Same page: 'shared' means that an ontology 'captures consensual knowledge', not private to an individual but accepted by a group. 'A social task of reaching agreement' is the authors' fair reading of that.

## Claims that need a citation

* **U16, supported.** The paper says: "integrating data across organizations first requires communication across them". Source, p. 29: "must have negotiated and agreed upon an interface specification to permit communication between the two corresponding nodes of the design organization".[^conway1968] Source, p. 28: "there is a class of design alternatives which cannot be effectively pursued by such an organization because the necessary communication paths do not exist".[^conway1968] Note: Added in commit 4e1889d with no citation, as an inference from C53. Conway makes the argument himself: design groups whose subsystems interface 'must have negotiated and agreed upon an interface specification' (p. 29), and an organization cannot pursue designs for which 'the necessary communication paths do not exist' (p. 28). The inference is sound. Optional, at no reference cost: cite [@conway1968, pp. 28-29].

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`bull2022`](https://doi.org/10.1093/icesjms/fsac099) | CrossRef | yes | p. 1445 (abstract) | “existing and new data and models that are urgently needed for assisting the conservation and future stewardship of salmon stocks” |
| [`ward-surveyjoin-2025`](https://doi.org/10.7717/peerj.19964) | CrossRef | yes | Introduction (PeerJ version) | “Combining data across jurisdictions can help address these challenges” |
| [`carroll2020`](https://doi.org/10.5334/dsj-2020-043) | CrossRef | yes | title | “The CARE Principles for Indigenous Data Governance” |
| [`johnson2024`](https://doi.org/10.23849/npafcb7/6a4ddpde4) | CrossRef | yes | p. 51 | “are moving towards open science and open data” |
| [`wilkinson2016`](https://doi.org/10.1038/sdata.2016.18) | CrossRef | yes | title | “The FAIR Guiding Principles for scientific data management and stewardship” |
| [`landi-2020-a-of-fair`](https://doi.org/10.1162/dint_a_00027) | CrossRef | yes | title; p. 50 | “As Open as Possible, as Closed as Necessary” |
| [`montenegro2019`](https://doi.org/10.1108/jd-08-2018-0124) | CrossRef | yes | p. 739; p. 731 | “The TK labels are a set of 17 digital tags (see Figure 1) that can be included as associated metadata ... As a largely educational extra-legal initiative” |
| [`carroll-2021-operationalizing-care-fair`](https://doi.org/10.1038/s41597-021-00892-0) | CrossRef | yes | text | “The CARE Principles should not be thought of as only applying to Indigenous Knowledge or Traditional Knowledge but also scientific data” |
| [`gbif-2020-sensitive-species-best-practices`](https://doi.org/10.15468/doc-5jp4-5g10) | datacite record; DOI resolves | yes | title | “Current Best Practices for Generalizing Sensitive Species Occurrence Data” |
| [`katz2019`](https://doi.org/10.1002/ecs2.2920) | CrossRef | yes | abstract, p. 1 | “the inferences drawn from the data can change with choice of data representation or ontology” |
| [`lin2020`](https://doi.org/10.1038/s41597-020-0486-7) | CrossRef | yes | Context and History | “to make data FAIR whilst preserving them over time requires trustworthy digital repositories (TDRs)” |
| `evans2004` | fetch (HTTP 200) | record only | DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 3; DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 4 | “calls for a versatile, shared team language” |
| [`studer1998`](<https://doi.org/10.1016/S0169-023X(97)00056-6>) | CrossRef | yes | Section 6.1, p. 184 (authors' copy, KIT repository, p. 25) | “An ontology is a formal, explicit specification of a shared conceptualisation” |
| `conway1968` | fetch (HTTP 200) | yes | p. 29; p. 28 | “must have negotiated and agreed upon an interface specification to permit communication between the two corresponding nodes of the design organization” |

[^bull2022]: Bull et al. (2022). The likely suspects framework: The need for a life cycle approach for managing Atlantic salmon (\emphSalmo salar) stocks across multiple scales. Checked at: p. 1445 (abstract).
[^ward-surveyjoin-2025]: Ward et al. (2025). surveyjoin: A standardized database of scientific trawl surveys in the Northeast Pacific Ocean. Checked at: Introduction (PeerJ version).
[^carroll2020]: Carroll et al. (2020). The CARE Principles for Indigenous Data Governance. Checked at: title.
[^johnson2024]: Johnson and van der Stap (2024). Data mobilization through the International Year of the Salmon ocean observing system. Checked at: p. 51.
[^wilkinson2016]: Wilkinson et al. (2016). The FAIR Guiding Principles for scientific data management and stewardship. Checked at: title.
[^landi-2020-a-of-fair]: Landi et al. (2020). The “A” of FAIR – As Open as Possible, as Closed as Necessary. Checked at: title; p. 50.
[^montenegro2019]: Montenegro (2019). Subverting the universality of metadata standards: The TK labels as a tool to promote Indigenous data sovereignty. Checked at: p. 739; p. 731.
[^carroll-2021-operationalizing-care-fair]: Carroll et al. (2021). Operationalizing the CARE and FAIR principles for Indigenous data futures. Checked at: text.
[^gbif-2020-sensitive-species-best-practices]: Chapman (2020). Current Best Practices for Generalizing Sensitive Species Occurrence Data. Checked at: title.
[^katz2019]: Katz et al. (2019). Data system design alters meaning in ecological data: Salmon habitat restoration across the U.S. Pacific Northwest. Checked at: abstract, p. 1.
[^lin2020]: Lin et al. (2020). The TRUST Principles for digital repositories. Checked at: Context and History.
[^evans2004]: Evans (2004). Domain-driven design: Tackling complexity in the heart of software. Checked at: DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 3; DDD Reference (Evans 2015, CC BY 4.0): Ubiquitous Language, p. 4.
[^studer1998]: Studer et al. (1998). Knowledge engineering: Principles and methods. Checked at: Section 6.1, p. 184 (authors' copy, KIT repository, p. 25).
[^conway1968]: Conway (1968). How do committees invent?. Checked at: p. 29; p. 28.
