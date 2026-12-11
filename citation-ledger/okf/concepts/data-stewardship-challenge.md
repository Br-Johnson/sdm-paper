---
type: Reference
title: "Citation check: The data stewardship challenge"
description: "Citation check of The data stewardship challenge: 3 partly supported, 3 supported, 2 not checked, 1 needs citation."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: groot1991
    resource: "https://books.google.ca/books?id=I_S0xCME0CYC"
    title: "Pacific salmon life histories"
    author: "Groot and Margolis"
    published: "1991"
  - id: noauthor-fraser-2025
    resource: "https://psc1.shinyapps.io/PSC_In_Season_Fraser/"
    title: "Fraser River Panel data application"
    author: "Pacific Salmon Commission"
    published: "2025"
  - id: volk2014
    resource: "https://doi.org/10.1007/s00267-014-0258-2"
    title: "Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?"
    author: "Volk et al."
    published: "2014"
  - id: diack2024
    resource: "https://doi.org/10.23849/npafcb7/x3rlpo23a"
    title: "Salmon Data Mobilization"
    author: "Diack et al."
    published: "2024"
  - id: marmorek2011
    resource: "http://www.cohencommission.ca/"
    title: "Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts"
    author: "Marmorek et al."
    published: "2011"
  - id: wilkinson2016
    resource: "https://doi.org/10.1038/sdata.2016.18"
    title: "The FAIR Guiding Principles for scientific data management and stewardship"
    author: "Wilkinson et al."
    published: "2016"
  - id: carroll2019
    resource: "https://doi.org/10.5334/dsj-2019-031"
    title: "Indigenous data governance: Strategies from United States Native Nations"
    author: "Carroll et al."
    published: "2019"
  - id: jennings2023a
    resource: "https://doi.org/10.1038/s41559-023-02161-2"
    title: "Applying the \\textquoteleftCARE Principles for Indigenous Data Governance\\textquoteright to ecology and biodiversity research"
    author: "Jennings et al."
    published: "2023"
  - id: eartheconomics2021
    resource: "https://www.psc.org/wp-content/uploads/wpfd/preview_files/The-Sociocultural-Significance-of-Salmon-to-Tribes-and-First-Nations(5da9942da9fb4fe0d77eb32bd6165e43).pdf"
    title: "The sociocultural significance of Pacific salmon to Tribes and First Nations"
    author: "Earth Economics"
    published: "2021"
  - id: ween2013
    resource: "https://doi.org/10.3390/su5020478"
    title: "Two rivers: The politics of wild salmon, Indigenous rights and natural resource management"
    author: "Ween and Colombi"
    published: "2013"
  - id: tattersall-2025-ids-open-data
    resource: "https://doi.org/10.1002/pan3.70161"
    title: "Affirming Indigenous data sovereignty in collaborative wildlife conservation in the era of open data"
    author: "Tattersall et al."
    published: "2025"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: The data stewardship challenge

How the claims in "The Data Stewardship Challenge" in index.qmd (fragmented data landscapes and lack of institutional support) were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C19, not checked.** The paper says: "mirror the complexity of their life cycle, life histories, and migrations across ecological regions". Source: no supporting passage recorded.[^groot1991] Note: Book; only the title (Pacific Salmon Life Histories) was checked. Low risk.
* **C20, not checked.** The paper says: "localized successes in data coordination exist". Source: no supporting passage recorded.[^noauthor-fraser-2025] Note: Not read: the built-in browser refused tool access to psc1.shinyapps.io. One example supports 'successes exist' only.
* **C21, partly supported.** The paper says: "systemic lack of support for data stewardship in natural resources management". Source, abstract: "The major issues identified by our survey respondents (n = 118) when providing data were lack of clarity in the data request".[^volk2014] Source, p. 63: "poor funding and staffing for DM means it gets insufficient".[^diack2024] Note: Volk et al. (abstract) report data-sharing problems (unclear requests, poor documentation), not a lack of institutional support. Diack et al. support the salmon part. Fix: 'Collaborative natural resource efforts struggle to share data because requests are unclear and documentation is poor [@volk2014], and salmon data management is poorly funded and staffed [@diack2024]'.
* **C22, supported.** The paper says: "despite repeated calls for coordinated, multi-agency data collection and policy leadership". Source, Executive Summary (unnumbered page); Section 5.2: "The three dominant themes are: 1) coordinated, multi-agency collection of data on sockeye stock abundance, survival and stressors for each life history stage".[^marmorek2011] Source, p. 66: "Policy leadership in the area of SDM would help".[^diack2024] Note: Marmorek et al. (2011, Executive Summary) give 'coordinated, multi-agency collection of data' as the first of three themes in recommendations drawn from four sources, including a 2010 PSC workshop report (Peterman et al. 2010). Diack et al. call for policy leadership. Optional: add [@peterman2011] (p. 66) as a further call.
* **C23, partly supported.** The paper says: "how data are managed is as important as the data themselves". Source, p. 1: "Good data management is not a goal in itself, but rather is the key conduit leading to knowledge discovery and innovation".[^wilkinson2016] Source, p. 61, abstract: "have not permeated deeply into the culture of salmon research and conservation".[^diack2024] Note: Neither source says 'as important as the data'. Fix: '...that good data management is the key conduit to discovery [@wilkinson2016], and data management practices have not permeated deeply into salmon research culture [@diack2024]'.
* **C24, supported.** The paper says: "Indigenous Data Sovereignty frameworks like the CARE principles". Source, title: "The FAIR Guiding Principles for scientific data management and stewardship".[^wilkinson2016] Source, text: "Next steps include the release of the C.A.R.E. Principles of Indigenous Data Governance".[^carroll2019] Source, title: "Applying the 'CARE Principles for Indigenous Data Governance' to ecology and biodiversity research".[^jennings2023a] Note: Wrong citation for CARE: Carroll et al. (2019) only announces the coming release of the principles; they were published in Carroll et al. (2020) (carroll2020, already in the bib). Fix: cite [@carroll2020; @jennings2023a] here. Also, 'many salmon biologists struggle to align their data' has no source.
* **C25, supported.** The paper says: "sociocultural importance of salmon to First Nations, Tribes, and Indigenous communities throughout the North Pacific and North Atlantic". Source, title page: "The Sociocultural Significance of Pacific Salmon to Tribes and First Nations".[^eartheconomics2021] Source, abstract: "This paper compares two rivers, Tana River in Northern Norway and Columbia River on the northwest coast".[^ween2013]
* **C26, partly supported.** The paper says: "these principles can seemingly be at odds with each other". Source, abstract; Section 4.1.2, p. 2667: "creating possible tensions in collaborations ... the FAIR principles for open data ... and the CARE Principles of IDS ... can be implemented iteratively".[^tattersall-2025-ids-open-data] Note: Full text read (the open-access PDF). Tattersall et al. call FAIR 'the FAIR principles for open data' and CARE 'the CARE Principles of IDS', and describe 'possible tensions' between open data and IDS (abstract), so 'seemingly at odds' is supported. But they say both 'can be implemented iteratively to achieve the goals of these frameworks' (Section 4.1.2, p. 2667), so 'an inherent challenge' overstates the source. Their reading of FAIR as open data is the one the manuscript itself corrects ('FAIR is sometimes interpreted as 'open by default''); 'seemingly' covers this. Fix: '...these principles can seemingly be at odds with each other, and implementing both takes deliberate effort [@tattersall_2025_ids_open_data].' They also support the next sentence, on trust: ignoring IDS 'may exacerbate historical conflicts and result in a loss of trust between collaborators' (Section 3, p. 2664). Cite them there too.

## Claims that need a citation

* **U08, needs citation.** The paper says: "salmon data collection is largely funded through project-based grants". Note: Add a source (see the literature gaps). Diack et al. note poor funding and staffing for data management (p. 63), not project grants.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`groot1991`](https://books.google.ca/books?id=I_S0xCME0CYC) | fetch (HTTP 200) | record only | record only |  |
| [`noauthor-fraser-2025`](https://psc1.shinyapps.io/PSC_In_Season_Fraser/) | fetch | record only | record only |  |
| [`volk2014`](https://doi.org/10.1007/s00267-014-0258-2) | CrossRef | abstract only | abstract | “The major issues identified by our survey respondents (n = 118) when providing data were lack of clarity in the data request” |
| [`diack2024`](https://doi.org/10.23849/npafcb7/x3rlpo23a) | CrossRef | yes | p. 63; p. 66; p. 61, abstract | “poor funding and staffing for DM means it gets insufficient” |
| [`marmorek2011`](http://www.cohencommission.ca/) | fetch | yes | Executive Summary (unnumbered page); Section 5.2 | “The three dominant themes are: 1) coordinated, multi-agency collection of data on sockeye stock abundance, survival and stressors for each life history stage” |
| [`wilkinson2016`](https://doi.org/10.1038/sdata.2016.18) | CrossRef | yes | p. 1; title | “Good data management is not a goal in itself, but rather is the key conduit leading to knowledge discovery and innovation” |
| [`carroll2019`](https://doi.org/10.5334/dsj-2019-031) | CrossRef | yes | text | “Next steps include the release of the C.A.R.E. Principles of Indigenous Data Governance” |
| [`jennings2023a`](https://doi.org/10.1038/s41559-023-02161-2) | CrossRef | yes | title | “Applying the 'CARE Principles for Indigenous Data Governance' to ecology and biodiversity research” |
| [`eartheconomics2021`](<https://www.psc.org/wp-content/uploads/wpfd/preview_files/The-Sociocultural-Significance-of-Salmon-to-Tribes-and-First-Nations(5da9942da9fb4fe0d77eb32bd6165e43).pdf>) | fetch (HTTP 200) | yes | title page | “The Sociocultural Significance of Pacific Salmon to Tribes and First Nations” |
| [`ween2013`](https://doi.org/10.3390/su5020478) | CrossRef | yes | abstract | “This paper compares two rivers, Tana River in Northern Norway and Columbia River on the northwest coast” |
| [`tattersall-2025-ids-open-data`](https://doi.org/10.1002/pan3.70161) | CrossRef | yes | abstract; Section 4.1.2, p. 2667 | “creating possible tensions in collaborations ... the FAIR principles for open data ... and the CARE Principles of IDS ... can be implemented iteratively” |

[^groot1991]: Groot and Margolis (1991). Pacific salmon life histories. No passage located.
[^noauthor-fraser-2025]: Pacific Salmon Commission (2025). Fraser River Panel data application. No passage located.
[^volk2014]: Volk et al. (2014). Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?. Checked at: abstract.
[^diack2024]: Diack et al. (2024). Salmon Data Mobilization. Checked at: p. 63; p. 66; p. 61, abstract.
[^marmorek2011]: Marmorek et al. (2011). Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts. Checked at: Executive Summary (unnumbered page); Section 5.2.
[^wilkinson2016]: Wilkinson et al. (2016). The FAIR Guiding Principles for scientific data management and stewardship. Checked at: p. 1; title.
[^carroll2019]: Carroll et al. (2019). Indigenous data governance: Strategies from United States Native Nations. Checked at: text.
[^jennings2023a]: Jennings et al. (2023). Applying the \textquoteleftCARE Principles for Indigenous Data Governance\textquoteright to ecology and biodiversity research. Checked at: title.
[^eartheconomics2021]: Earth Economics (2021). The sociocultural significance of Pacific salmon to Tribes and First Nations. Checked at: title page.
[^ween2013]: Ween and Colombi (2013). Two rivers: The politics of wild salmon, Indigenous rights and natural resource management. Checked at: abstract.
[^tattersall-2025-ids-open-data]: Tattersall et al. (2025). Affirming Indigenous data sovereignty in collaborative wildlife conservation in the era of open data. Checked at: abstract; Section 4.1.2, p. 2667.
