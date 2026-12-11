---
type: Reference
title: "Citation check: The data stewardship challenge"
description: "Citation check of The data stewardship challenge: 12 supported, 2 not checked."
status: draft
context: data-informatics
tags: [sdm-paper, citation-check]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: groot1991
    resource: "scope: book, Pacific salmon life histories"
    title: "Pacific salmon life histories"
    author: "Groot and Margolis"
    published: "1991"
  - id: evans2004
    resource: "scope: book, Domain-driven design: Tackling complexity in the heart of software"
    title: "Domain-driven design: Tackling complexity in the heart of software"
    author: "Evans"
    published: "2004"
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
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF"
    title: "Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts"
    author: "Marmorek et al."
    published: "2011"
  - id: wilkinson2016
    resource: "https://doi.org/10.1038/sdata.2016.18"
    title: "The FAIR Guiding Principles for scientific data management and stewardship"
    author: "Wilkinson et al."
    published: "2016"
  - id: jennings2023a
    resource: "https://doi.org/10.1038/s41559-023-02161-2"
    title: "Applying the \\textquoteleftCARE Principles for Indigenous Data Governance\\textquoteright to ecology and biodiversity research"
    author: "Jennings et al."
    published: "2023"
  - id: carroll2020
    resource: "https://doi.org/10.5334/dsj-2020-043"
    title: "The CARE Principles for Indigenous Data Governance"
    author: "Carroll et al."
    published: "2020"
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
  - id: cannon2024
    resource: "https://doi.org/10.1139/facets-2023-0135"
    title: "Taking care of knowledge, taking care of salmon: Towards Indigenous data sovereignty in an era of climate change and cumulative effects"
    author: "Cannon et al."
    published: "2024"
  - id: tattersall-2025-ids-open-data
    resource: "https://doi.org/10.1002/pan3.70161"
    title: "Affirming Indigenous data sovereignty in collaborative wildlife conservation in the era of open data"
    author: "Tattersall et al."
    published: "2025"
  - id: michener2012
    resource: "https://doi.org/10.1016/j.tree.2011.11.016"
    title: "Ecoinformatics: Supporting ecology as a data-intensive science"
    author: "Michener and Jones"
    published: "2012"
  - id: connors2026
    resource: "https://doi.org/10.1139/cjfas-2025-0250"
    title: "Democratizing data to support the implementation of Canada's Wild Salmon Policy"
    author: "Connors et al."
    published: "2026"
  - id: conway1968
    resource: "scope: article, How do committees invent?"
    title: "How do committees invent?"
    author: "Conway"
    published: "1968"
  - id: psc1-shinyapps-io-psc-in-season-fraser
    resource: "https://psc1.shinyapps.io/PSC_In_Season_Fraser/"
    title: "Web page linked from the manuscript: psc1.shinyapps.io/PSC_In_Season_Fraser/"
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
* **C46, supported.** The paper says: "each discipline works within its own bounded context". Source, DDD Reference (Evans 2015, CC BY 4.0): Bounded Context, p. 2; Context Map, p. 29: "Multiple models are inevitable ... Model expressions, like any other phrase, only have meaning in context ... Describe the points of contact between the models, outlining explicit translation for any communication".[^evans2004] Note: Added in commit 6ce55e0. The 2004 book was not read (closed). Checked against Evans's free Domain-Driven Design Reference (2015, CC BY 4.0), the author's own summaries of the book's patterns: Bounded Context (p. 2) and Context Map (p. 29). The 'year' example is the authors' own.
* **C21, supported.** The paper says: "Collaborative natural resource efforts struggle to share data because requests are unclear and documentation is poor". Source, abstract, p. 883: "The major issues identified by our survey respondents (n = 118) when providing data were lack of clarity in the data request ... survey respondents reported various insufficiencies in documentation describing the data".[^volk2014] Source, p. 63: "poor funding and staffing for DM means it gets insufficient".[^diack2024] Note: Fixed in commit 9419459 with the proposed wording. Volk et al., now read in full: unclear data requests and 'various insufficiencies in documentation' (abstract, p. 883). Diack et al.: 'poor funding and staffing for DM' (p. 63). Optional, closer to the heading 'Lack of Institutional Support': Volk et al.'s survey respondents also named 'lack of resources, agency politics' as obstacles, and the authors say that natural resource coursework prepares students poorly for data management (p. 892).
* **C22, supported.** The paper says: "despite repeated calls for coordinated, multi-agency data collection and policy leadership". Source, Executive Summary (unnumbered page); Section 5.2: "The three dominant themes are: 1) coordinated, multi-agency collection of data on sockeye stock abundance, survival and stressors for each life history stage".[^marmorek2011] Source, p. 66: "Policy leadership in the area of SDM would help".[^diack2024] Note: Marmorek et al. (2011, Executive Summary) give 'coordinated, multi-agency collection of data' as the first of three themes in recommendations drawn from four sources, including a 2010 PSC workshop report (Peterman et al. 2010). Diack et al. call for policy leadership. Optional: add [@peterman2011] (p. 66) as a further call.
* **C23, supported.** The paper says: "data management practices are not yet deeply embedded in the culture of salmon research and conservation". Source, p. 1: "Good data management is not a goal in itself, but rather is the key conduit leading to knowledge discovery and innovation".[^wilkinson2016] Source, p. 61, abstract: "have not permeated deeply into the culture of salmon research and conservation".[^diack2024] Note: Fixed in commits 9419459 and 5d7d9c8, close to the proposed wording. Diack et al.: data management practices 'have not permeated deeply into the culture of salmon research and conservation' (p. 61). Wilkinson et al.: good data management is 'the key conduit leading to knowledge discovery and innovation' and to reuse (p. 1).
* **C24, supported.** The paper says: "Indigenous Data Sovereignty frameworks like the CARE principles". Source, title: "The FAIR Guiding Principles for scientific data management and stewardship".[^wilkinson2016] Source, title: "Applying the 'CARE Principles for Indigenous Data Governance' to ecology and biodiversity research".[^jennings2023a] Source, Introduction: "CARE Principles for Indigenous Data Governance ... (Collective Benefit, Authority to Control, Responsibility, and Ethics)".[^carroll2020] Note: Fixed in commit 6ce55e0: the sentence now cites Carroll et al. (2020), which publishes the CARE principles and spells out the four names. Jennings et al. (2023) was read as an abstract only; its title names the CARE principles.
* **C25, supported.** The paper says: "sociocultural importance of salmon to First Nations, Tribes, and Indigenous communities throughout the North Pacific and North Atlantic". Source, title page: "The Sociocultural Significance of Pacific Salmon to Tribes and First Nations".[^eartheconomics2021] Source, abstract: "This paper compares two rivers, Tana River in Northern Norway and Columbia River on the northwest coast".[^ween2013] Source, Literature review, 'Indigenous data and salmon', para. 1: "Pacific salmon in Canada provide a salient case study for examining the necessity of IDS.".[^cannon2024] Note: Commit 57fc597 added Cannon et al. 2024 (A4): Pacific salmon in Canada are a salient case for Indigenous data sovereignty (Literature review). British Columbia only; the other two sources cover the North Pacific and North Atlantic.
* **C26, supported.** The paper says: "these principles can seemingly be at odds with each other, they can be implemented iteratively". Source, abstract; Section 4.1.2, p. 2667: "creating possible tensions in collaborations ... the FAIR principles for open data ... and the CARE Principles of IDS ... can be implemented iteratively".[^tattersall-2025-ids-open-data] Note: Fixed in commit 9419459. Tattersall et al. (full text) describe 'possible tensions' between 'the FAIR principles for open data' and 'the CARE Principles of IDS' (abstract), and say that both 'can be implemented iteratively' (Section 4.1.2, p. 2667). The trust sentence that follows now cites them too (C43).
* **C43, supported.** The paper says: "Ignoring Indigenous data sovereignty can erode trust between collaborators". Source, Section 3, p. 2664: "Exclusively adopting open data policies while failing to consider IDS for wildlife data may exacerbate historical conflicts and result in a loss of trust between collaborators".[^tattersall-2025-ids-open-data] Note: Added in commit 9419459. Tattersall et al.: adopting open data policies 'while failing to consider IDS' may 'result in a loss of trust between collaborators' (Section 3, p. 2664).
* **C48, supported.** The paper says: "Each uses its own domain-specific conventions, workflows, standards, and metadata". Source, p. 86: "a lack of standard protocols for acquiring, organizing and describing data and language barriers and cultural differences across disciplines, institutions and countries".[^michener2012] Note: Added in commit 57fc597 (A3). Michener and Jones 2012, p. 86: ecological data are heterogeneous partly because standard protocols are lacking and because of differences across disciplines and institutions.
* **C49, supported.** The paper says: "Even within organizations, data can be siloed by data type". Source, Section 4.4: "the data needed to support the implementation of the WSP are spread across a diversity of repositories and portals, hindering their discoverability, mobilization, and reuse".[^connors2026] Note: Added in commit 57fc597 (A5). K. Connors et al. 2026, Section 4.4: the DFO data needed for the Wild Salmon Policy are spread across many repositories and portals, which hinders discovery and reuse. The data-type examples and the identifier point are the authors' own.
* **C53, supported.** The paper says: "organizations tend to design systems that mirror their own communication structures". Source, Conclusion, p. 31: "organizations which design systems (in the broad sense used here) are constrained to produce designs which are copies of the communication structures of these organizations".[^conway1968] Source, p. 30: "To the extent that an organization is not completely flexible in its communication structure, that organization will stamp out an image of itself in every design it produces".[^conway1968] Note: Added in commit 4e1889d (approved by Brett). Conway's thesis (Conclusion, p. 31): organizations that design systems 'are constrained to produce designs which are copies of the communication structures of these organizations'. 'tend to' is weaker than 'constrained', and fits Conway's own hedge on p. 30: the effect grows as an organization's communication structure is less flexible. Conway uses 'system' in a broad sense; applying the law to data boundaries is the authors' extension. Checked against the author's scan of the Datamation pages (melconway.com). The paper cites Conway without page numbers (commit d0f9277 kept it so), which APA allows for a paraphrase.
* **C20, not checked.** The paper says: "localized successes in data coordination exist". Linked page: no supporting passage recorded.[^psc1-shinyapps-io-psc-in-season-fraser] Note: Commit 4e1889d replaced the citation to noauthor_fraser_2025 with an in-text link to the Fraser River Panel data application. Not read. One example supports 'successes exist' only.

## Claims that need a citation

* **U08, supported.** The paper says: "salmon data collection often depends on episodic, project-based funding". Source, 4. Discussion, para. 5: "continues to be partial, episodic, and poorly coordinated. Pulse injections of funding have largely been directed to disparate symptoms".[^connors2026] Source, p. 889: "maintaining the integrity of long-term datasets as project funding, objectives, techniques, and personnel change is critical".[^volk2014] Note: Reworded in commit a4fc223 (accepted by Brett on 2026-12-10). K. Connors et al. 2026, Discussion, para. 5: pulse injections of funding; Wild Salmon Policy work stays episodic. Volk et al. 2014, p. 889: long-term datasets must survive changes in project funding, objectives and personnel. The clause on incentives that follows is the authors' inference.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| `groot1991` | fetch (HTTP 200) | record only | record only |  |
| `evans2004` | fetch (HTTP 200) | record only | DDD Reference (Evans 2015, CC BY 4.0): Bounded Context, p. 2; Context Map, p. 29 | “Multiple models are inevitable ... Model expressions, like any other phrase, only have meaning in context ... Describe the points of contact between the models, outlining explicit translation for any communication” |
| [`volk2014`](https://doi.org/10.1007/s00267-014-0258-2) | CrossRef | yes | abstract, p. 883; p. 889 | “The major issues identified by our survey respondents (n = 118) when providing data were lack of clarity in the data request ... survey respondents reported various insufficiencies in documentation describing the data” |
| [`diack2024`](https://doi.org/10.23849/npafcb7/x3rlpo23a) | CrossRef | yes | p. 63; p. 66; p. 61, abstract | “poor funding and staffing for DM means it gets insufficient” |
| [`marmorek2011`](https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF) | fetch | yes | Executive Summary (unnumbered page); Section 5.2 | “The three dominant themes are: 1) coordinated, multi-agency collection of data on sockeye stock abundance, survival and stressors for each life history stage” |
| [`wilkinson2016`](https://doi.org/10.1038/sdata.2016.18) | CrossRef | yes | p. 1; title | “Good data management is not a goal in itself, but rather is the key conduit leading to knowledge discovery and innovation” |
| [`jennings2023a`](https://doi.org/10.1038/s41559-023-02161-2) | CrossRef | yes | title | “Applying the 'CARE Principles for Indigenous Data Governance' to ecology and biodiversity research” |
| [`carroll2020`](https://doi.org/10.5334/dsj-2020-043) | CrossRef | yes | Introduction | “CARE Principles for Indigenous Data Governance ... (Collective Benefit, Authority to Control, Responsibility, and Ethics)” |
| [`eartheconomics2021`](<https://www.psc.org/wp-content/uploads/wpfd/preview_files/The-Sociocultural-Significance-of-Salmon-to-Tribes-and-First-Nations(5da9942da9fb4fe0d77eb32bd6165e43).pdf>) | fetch (HTTP 200) | yes | title page | “The Sociocultural Significance of Pacific Salmon to Tribes and First Nations” |
| [`ween2013`](https://doi.org/10.3390/su5020478) | CrossRef | yes | abstract | “This paper compares two rivers, Tana River in Northern Norway and Columbia River on the northwest coast” |
| [`cannon2024`](https://doi.org/10.1139/facets-2023-0135) | CrossRef | yes | Literature review, 'Indigenous data and salmon', para. 1 | “Pacific salmon in Canada provide a salient case study for examining the necessity of IDS” |
| [`tattersall-2025-ids-open-data`](https://doi.org/10.1002/pan3.70161) | CrossRef | yes | abstract; Section 4.1.2, p. 2667; Section 3, p. 2664 | “creating possible tensions in collaborations ... the FAIR principles for open data ... and the CARE Principles of IDS ... can be implemented iteratively” |
| [`michener2012`](https://doi.org/10.1016/j.tree.2011.11.016) | CrossRef | yes | p. 86 | “a lack of standard protocols for acquiring, organizing and describing data and language barriers and cultural differences across disciplines, institutions and countries” |
| [`connors2026`](https://doi.org/10.1139/cjfas-2025-0250) | CrossRef | yes | 4. Discussion, para. 5 | “continues to be partial, episodic, and poorly coordinated. Pulse injections of funding have largely been directed to disparate symptoms” |
| `conway1968` | fetch (HTTP 200) | yes | Conclusion, p. 31; p. 30 | “organizations which design systems (in the broad sense used here) are constrained to produce designs which are copies of the communication structures of these organizations” |
| [`psc1-shinyapps-io-psc-in-season-fraser`](https://psc1.shinyapps.io/PSC_In_Season_Fraser/) | fetch | yes | not located |  |

[^groot1991]: Groot and Margolis (1991). Pacific salmon life histories. No passage located.
[^evans2004]: Evans (2004). Domain-driven design: Tackling complexity in the heart of software. Checked at: DDD Reference (Evans 2015, CC BY 4.0): Bounded Context, p. 2; Context Map, p. 29.
[^volk2014]: Volk et al. (2014). Why is data sharing in collaborative natural resource efforts so hard and what can we do to improve it?. Checked at: abstract, p. 883; p. 889.
[^diack2024]: Diack et al. (2024). Salmon Data Mobilization. Checked at: p. 63; p. 66; p. 61, abstract.
[^marmorek2011]: Marmorek et al. (2011). Cohen Commission Technical Report 6: Fraser River sockeye salmon: Data synthesis and cumulative impacts. Checked at: Executive Summary (unnumbered page); Section 5.2.
[^wilkinson2016]: Wilkinson et al. (2016). The FAIR Guiding Principles for scientific data management and stewardship. Checked at: p. 1; title.
[^jennings2023a]: Jennings et al. (2023). Applying the \textquoteleftCARE Principles for Indigenous Data Governance\textquoteright to ecology and biodiversity research. Checked at: title.
[^carroll2020]: Carroll et al. (2020). The CARE Principles for Indigenous Data Governance. Checked at: Introduction.
[^eartheconomics2021]: Earth Economics (2021). The sociocultural significance of Pacific salmon to Tribes and First Nations. Checked at: title page.
[^ween2013]: Ween and Colombi (2013). Two rivers: The politics of wild salmon, Indigenous rights and natural resource management. Checked at: abstract.
[^cannon2024]: Cannon et al. (2024). Taking care of knowledge, taking care of salmon: Towards Indigenous data sovereignty in an era of climate change and cumulative effects. Checked at: Literature review, 'Indigenous data and salmon', para. 1.
[^tattersall-2025-ids-open-data]: Tattersall et al. (2025). Affirming Indigenous data sovereignty in collaborative wildlife conservation in the era of open data. Checked at: abstract; Section 4.1.2, p. 2667; Section 3, p. 2664.
[^michener2012]: Michener and Jones (2012). Ecoinformatics: Supporting ecology as a data-intensive science. Checked at: p. 86.
[^connors2026]: Connors et al. (2026). Democratizing data to support the implementation of Canada's Wild Salmon Policy. Checked at: Section 4.4; 4. Discussion, para. 5.
[^conway1968]: Conway (1968). How do committees invent?. Checked at: Conclusion, p. 31; p. 30.
[^psc1-shinyapps-io-psc-in-season-fraser]: Web page, https://psc1.shinyapps.io/PSC_In_Season_Fraser/. No passage located.
