---
type: Reference
title: "Ruggerone and Connors 2015 (CJFAS)"
description: "A sockeye competition analysis of 36 populations. They are the Peterman and Dorner stocks 1–37 without Pitt, and the PSC supplied the Fraser data."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.1139/cjfas-2014-0134"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: rc2015
    resource: "https://doi.org/10.1139/cjfas-2014-0134"
    title: "Productivity and life history of sockeye salmon in relation to competition with pink and sockeye salmon in the North Pacific Ocean"
    author: "Ruggerone and Connors"
    published: "2015"
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
relationships:
  - to: concepts/peterman-dorner-2012
    type: depends_on
    note: "PROV prov:wasDerivedFrom. The Methods point to Peterman and Dorner 2012 and Connors et al. 2012 for the series. Table 1 lists their stocks 1–37 without Pitt, and no series is longer than in TR10."
    cites: [rc2015, tr10]
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. The Acknowledgements say that PSC staff provided the Fraser sockeye data, and the Methods use PSC length data for 15 Fraser populations."
    cites: [rc2015]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Ruggerone and Connors 2015 (CJFAS)

- **Who.** G.T. Ruggerone and B.M. Connors. The study grew from a request by the conveners of the 2010 PSC workshop (Acknowledgements).[^rc2015]
- **When.** Received on 19 March 2014 and accepted on 31 January 2015.[^rc2015]
- **What.** Spawner and recruit series for 36 sockeye populations: 1 in Washington, 25 in BC, and 10 in Southeast Alaska and Yakutat (Materials and methods; Table 1).[^rc2015] They are stocks 1–37 of TR10 and Peterman and Dorner 2012, without Pitt. For 23 populations the number of brood years is the same as in TR10, and for the other 13 it is smaller (Table 1).[^rc2015][^tr10] The life-history analyses add PSC length data for 15 Fraser populations and age data from the brood tables of 18 Fraser populations (Materials and methods).[^rc2015]
- **Derived from.** The Methods say that details of the series are in Connors et al. 2012 and Peterman and Dorner 2012. The North Pacific sockeye and pink salmon abundance indices come from Ruggerone et al. 2010 for 1952–2005. They are updated through 2010 with NPAFC data and, for pink salmon, with data from agency staff, including the PSC for the Fraser River (Materials and methods).[^rc2015]
- **Where held.** CJFAS 72(6):818–833, with online supplementary tables of model results. The paper states no data deposit.[^rc2015]
- **Practices.** The paper names its data provider and the papers that describe the series, but it gives no data file or identifier.[^rc2015]
- **Role.** Ruggerone and Connors are creators of later versions of the KNB brood tables (see the knb-2017 card).
- **Evidence.** Read in full on 2026-12-10 in the journal's early online copy, with its supplement. Its page numbers are provisional, so the locators are sections and tables. Connors et al. 2012 was not read.

[^rc2015]: Ruggerone and Connors 2015, CJFAS 72(6):818–833, read in full.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10, Table 1.
