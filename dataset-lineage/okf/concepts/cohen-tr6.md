---
type: Reference
title: "Cohen Commission Technical Report 6 (2011)"
description: "ESSA's cumulative-impacts synthesis. It reused the TR10 series and the PSC workshop data in a database built from the contractors' data sets, with no deposit."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: tr6
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT6_REPORT.PDF"
    title: "Fraser River sockeye salmon: data synthesis and cumulative impacts (Cohen Commission Technical Report 6)"
    author: "Marmorek et al."
    published: "2011-04"
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
relationships:
  - to: concepts/cohen-tr10
    type: depends_on
    note: "PROV prov:wasDerivedFrom. TR6 uses the TR10 analysis of 64 stocks (p. 30, Figure 4.1-2) and residuals that Peterman and Dorner provided (p. 205)."
    cites: [tr6]
  - to: concepts/psc-2010-workshop
    type: depends_on
    note: "PROV prov:wasDerivedFrom. Figure 4.1-1 (p. 29) and a trend analysis of residuals (p. 44, note 9) use data from the PSC workshop report."
    cites: [tr6]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Cohen Commission Technical Report 6 (2011)

- **Who.** D. Marmorek, D. Pickard, A. Hall and six co-authors at ESSA Technologies, for the Cohen Commission (cover).[^tr6] ESSA held contract 6, on cumulative effects (TR10, p. 76).[^tr10]
- **When.** The TR10 series were due to ESSA by 1 November 2010 (TR10, p. 76).[^tr10] ESSA ran the Commission's science workshop on 30 November and 1 December 2010 (p. 1). The report is dated April 2011 (cover).[^tr6]
- **What.** A cumulative-impacts database, built from the data sets of six other projects and aligned by brood year and life stage (pp. 167–168, 182). For the productivity pattern, it uses the TR10 analysis of 64 stocks (pp. 16, 30), residuals that Peterman and Dorner provided (p. 205) and data from the PSC workshop report (p. 29; p. 44, note 9).[^tr6]
- **Derived from.** TR10 and the PSC workshop data, with stressor data from the other contractors (p. 20).[^tr6]
- **Where held.** The report PDF; the copy used here is in the Library and Archives Canada web archive. I found no deposit of the database. In reply to a reviewer, the authors hope that others will extend it once the Commission makes the data available (p. 137).[^tr6]
- **Practices.** Contractors got a data template with user guidelines for data and metadata (pp. 165, 265). Data sets that did not use the template came in many non-standard forms and were harder to merge (p. 174). At the November workshop, researchers found data from existing databases hard to get and to understand (p. 104). The minutes say the TR10 conclusion differs from the June PSC workshop because of the new data (Appendix 6, workshop report p. 30). The three main themes of the 23 recommendations are coordinated multi-agency data collection, an integrated database, and yearly public reporting (Executive Summary).[^tr6]
- **Evidence.** Read in full in the built-in browser from the Library and Archives Canada copy on 2026-12-10, because curl fails TLS verification on that host. The cover and some appendix pages use a font that needed decoding.

[^tr6]: Marmorek et al. 2011, Cohen Commission Technical Report 6, read in full.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10.
