---
type: Reference
title: "Agency brood tables (primary sources)"
description: "The spawner and recruit series that agency biologists compile, which every version of the multistock sockeye set draws on."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: psc2010
    resource: "https://www.psc.org/download/53/fraser-sockeye-decline/2455/frasersockeyedeclineworkshopreport.pdf"
    title: "Synthesis of evidence from a workshop on the decline of Fraser River sockeye"
    author: "Peterman et al."
    published: "2010-08-31"
  - id: tr10
    resource: "https://epe.lac-bac.gc.ca/100/206/301/pco-bcp/commissions/cohen/cohen_commission/LOCALHOS/EN/PDF/TR/PROJECT10_REPORT.PDF"
    title: "Fraser River sockeye production dynamics (Cohen Commission Technical Report 10)"
    author: "Peterman and Dorner"
    published: "2011-02"
  - id: knb-sources
    resource: "scope: brood-table source list (Source.ID 1-12) in the KNB package doi:10.5063/F1891459"
    title: "Brood table source list"
    author: "Brenner et al."
  - id: gh-sources
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/blob/main/data/raw%20data/sockeye/sockeye_sources.csv"
    title: "sockeye_sources.csv"
    author: "Pacific-salmon-assess"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card stands for the agency data that feed a dataset lineage. It is a provenance record, not a domain concept, so no ontology term applies and none should be minted."
---

# Agency brood tables (primary sources)

This node stands for the series that agency biologists compile and send on to analysts, as TR10 describes for 2010 (p. 16).[^tr10] The versions on this lineage compile these series; they do not report new field data.

- **2010 providers.** For the June 2010 PSC workshop, PSC staff prepared the Fraser series, and DFO staff presented the non-Fraser series (pp. 40, 52).[^psc2010]
- **2011 providers.** WDFW gave stock 1, the Pacific Salmon Commission gave the Fraser stocks 2–20, and DFO and ADF&G staff gave the rest. The note names one or more biologists for each block of stocks (p. 17, Table 1 note 2).[^tr10]
- **2014–2018 providers.** The KNB source list names a provider for each source, and each row also gives a year, an agency or both. Most rows name an intermediary: ADF&G staff via R. Brenner, WDFW and LGL via G. Ruggerone, DFO and PSC staff via B. Connors, and three sources dated 2014 via J. Irvine of DFO (rows 1–12).[^knb-sources]
- **Later sources.** The DFO repository keeps the same 12 rows and adds five ADF&G reports from 2014 to 2024, with URLs (rows 13–17).[^gh-sources]
- **Practice.** No row in 1–12 gives a file name or an identifier, so a reader cannot tell which provider file went into which version.[^knb-sources]

[^psc2010]: Peterman et al. 2010, report to the Pacific Salmon Commission.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10.
[^knb-sources]: Source list in the KNB package by Brenner et al., read from the package files.
[^gh-sources]: Source list in the DFO GitHub repository, read on 2026-12-10.
