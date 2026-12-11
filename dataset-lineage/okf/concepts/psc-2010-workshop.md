---
type: Reference
title: "PSC workshop on the Fraser sockeye decline (2010)"
description: "The June 2010 Pacific Salmon Commission workshop and its report. The PSC sent the same Fraser productivity data to all presenters, and TR10 later expanded that data set."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://www.psc.org/publications/workshop-reports/fraser-river-sockeye-decline-workshop/"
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
relationships:
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. The PSC gave presenters productivity series for 18 Fraser stocks (p. 40), and DFO staff presented the non-Fraser series (p. 52)."
    cites: [psc2010]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# PSC workshop on the Fraser sockeye decline (2010)

- **Who.** R.M. Peterman (chair), D. Marmorek and ten other panel members wrote the report for the Pacific Salmon Commission (title page). About 25 invited experts presented (p. 3). Most of the funds came from the U.S. Section of the PSC, and DFO also contributed (p. 26).[^psc2010]
- **When.** The workshop was on 15–17 June 2010 in Nanaimo, and the report is dated 31 August 2010 (title page).[^psc2010]
- **What.** Before the workshop, all presenters received PSC series of total productivity for 18 Fraser stocks, and of juvenile and post-juvenile productivity for 8 stocks, with run timing and smolt size where these exist (p. 40). PSC staff estimated time-varying productivity with the computer code of Dorner et al. 2008 (p. 45). DFO staff presented non-Fraser sockeye, Chinook and coho series (p. 52).[^psc2010]
- **Derived from.** PSC and DFO series, and the Kalman-filter code of Dorner et al. 2008 (pp. 40, 45, 52).[^psc2010]
- **Where held.** The report and its appendices are PDFs on the PSC website. Appendix D has productivity graphs for each Fraser stock from the PSC data (pp. 34, 143). The report states no data deposit and no licence.[^psc2010]
- **Practices.** One data set went to all presenters before the meeting (p. 40). The panel recommends that experts make fuller use of the PSC and DFO data on Fraser sockeye and pink salmon (p. 6).[^psc2010]
- **Role.** TR10 builds on this report and adds more sockeye populations to the data set analysed at the workshop (p. 11).[^tr10] TR6 uses data from this report (see that card).
- **Evidence.** The report was read in full from the PSC website on 2026-12-10.

[^psc2010]: Peterman et al. 2010, report to the Pacific Salmon Commission, read in full.
[^tr10]: Peterman and Dorner 2011, Cohen Commission Technical Report 10.
