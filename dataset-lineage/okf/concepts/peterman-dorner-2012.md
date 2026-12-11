---
type: Reference
title: "Peterman and Dorner 2012 (CJFAS)"
description: "The peer-reviewed paper on the 64-stock set, which later work cites as the origin of the data."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://doi.org/10.1139/f2012-063"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: pd2012
    resource: "https://doi.org/10.1139/f2012-063"
    title: "A widespread decrease in productivity of sockeye salmon (Oncorhynchus nerka) populations in western North America"
    author: "Peterman and Dorner"
    published: "2012"
  - id: pd2012-supp
    resource: "https://cdnsciencepub.com/doi/suppl/10.1139/f2012-063/suppl_file/f2012-063suppl.pdf"
    title: "Supplemental materials for Peterman and Dorner 2012 (Table S1 and its note on data sources)"
    author: "Peterman and Dorner"
    published: "2012"
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
relationships:
  - to: concepts/cohen-tr10
    type: depends_on
    note: "PROV prov:wasDerivedFrom. Same 64 stocks from brood year 1950, the same providers by stock number, the same authors and the same Cohen Commission support."
    cites: [pd2012, pd2012-supp, tr10]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# Peterman and Dorner 2012 (CJFAS)

- **Who.** R.M. Peterman and B. Dorner. The Cohen Commission supported the work (Acknowledgements).[^pd2012]
- **What.** The same 64 stocks from BC, Washington and Alaska, from brood year 1950. The 2010 returns were left out because stock identification was not finished (Materials and methods).[^pd2012] TR10 has the same count and start year (pp. 14–15).[^tr10]
- **Providers.** The Acknowledgements thank the biologists who provided the data and point to the note in Supplemental Table S1.[^pd2012] The note names them by stock number, in the same blocks as TR10: WDFW (stock 1), the PSC (2–20), DFO (21–27) and ADF&G (28–64) (supplement pp. 7–8).[^pd2012-supp]
- **Where held.** CJFAS 69(8):1255–1260, accepted on 6 June 2012, and its online supplement, a PDF with Table S1. The publisher marks the article free access. No data deposit was found.[^pd2012]
- **Role.** Connors et al. 2020 describe their data set as an update of this one (see that card).
- **Evidence.** The article and Table S1 of the supplement, with its note, were read at the publisher on 2026-12-10.

[^pd2012]: Peterman and Dorner 2012, CJFAS 69(8):1255–1260.
[^pd2012-supp]: Peterman and Dorner 2012, online supplement (PDF), Table S1 and its note.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10.
