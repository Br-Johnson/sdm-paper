---
type: Reference
title: "Cohen Commission Technical Report 10 (2011)"
description: "Peterman and Dorner's 64-stock sockeye set, built for the Cohen Commission and shared with another contractor, with no data deposit."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
relationships:
  - to: concepts/dorner-2008
    type: depends_on
    note: "PROV prov:wasDerivedFrom. The statement of work (p. 77) asks for the last decade of data to be added to the Dorner et al. 2008 set."
    cites: [tr10]
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. Table 1 note 2 (p. 17) names the agency biologists who supplied each stock."
    cites: [tr10]
  - to: concepts/psc-2010-workshop
    type: depends_on
    note: "PROV prov:wasDerivedFrom. TR10 builds on the June 2010 PSC workshop report and adds more sockeye populations to the data set analysed there (p. 11)."
    cites: [tr10]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Cohen Commission Technical Report 10 (2011)

- **Who.** R.M. Peterman and B. Dorner, under contract to the Cohen Commission (title page; p. 76).[^tr10]
- **When.** February 2011. An objective added after the contracts began asked for series by 1 November 2010 for ESSA Technologies, which held contract 6 on cumulative effects (p. 76).[^tr10]
- **What.** 64 sockeye populations from BC, Washington and Alaska (p. 14). Many series start in brood year 1950 and end in 2004 (p. 15). The statement of work asks for the last decade of data to be added to the Fraser and the non-Fraser parts of the Dorner et al. 2008 set (p. 77). The report builds on the June 2010 PSC workshop and adds more sockeye populations to the data set analysed there (p. 11).[^tr10] ESSA reused the series in TR6 (see that card).
- **Providers.** WDFW (stock 1), the Pacific Salmon Commission (Fraser stocks 2–20), and DFO and ADF&G staff, named by stock (p. 17, Table 1 note 2).[^tr10]
- **Practices.** The authors checked the data they were sent and asked the original compilers what the spreadsheets meant, because adequate metadata were missing (p. 16). They recommend database systems, QA/QC and documented metadata (p. 67).[^tr10] Recommendation 2 asks all agencies in Canada and the U.S.A. that manage or research sockeye salmon to form a formal, long-term working group that coordinates productivity data and makes results available quickly (pp. 4, 66). The report names the Pacific Salmon Commission as one possible coordinator (p. 66).[^tr10]
- **Where held.** The report PDF; the copy used here is in the Library and Archives Canada web archive. The report states no data deposit.[^tr10]

[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10, read in full.
