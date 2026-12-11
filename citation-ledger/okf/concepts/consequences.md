---
type: Reference
title: "Citation check: Consequences of poor data stewardship"
description: "Citation check of Consequences of poor data stewardship: 2 supported, 1 needs citation."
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
  - id: peterman2012
    resource: "https://doi.org/10.1139/f2012-063"
    title: "A widespread decrease in productivity of sockeye salmon (\\emphOncorhynchus nerka) populations in western North America"
    author: "Peterman and Dorner"
    published: "2012"
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records how one manuscript's claims were checked against their sources. It is a record about a paper, not a domain concept, so no ontology term applies and none should be minted."
---

# Citation check: Consequences of poor data stewardship

How the claims in "Consequences of Poor Data Stewardship" in index.qmd were checked against their sources. The manuscript is "Practical Data Stewardship for Salmon Biologists". Claim IDs match `citation-ledger/claims.csv` (C, U) and `citation-ledger/appendix-claims.csv` (others). Each quote from a source is short and gives its place in the source.

## Claims

* **C27, supported.** The paper says: "large-scale management action urgently needed to address these compounding pressures". Source, p. 1445 (abstract): "require immediate actions, requiring us to re-think the methods behind stock assessment and forge stronger linkages between data, models and policies".[^bull2022] Note: Fixed in commit 9419459: 'adaptive' and the Marmorek citation are gone. Bull et al. (full text): the challenges 'require immediate actions' and stronger links between data, models and policies (p. 1445).
* **C28, supported.** The paper says: "datasets can reveal understanding that no single dataset could provide alone". Source, Results and discussion: "the large spatial scale of similar time trends in productivity for over 25 stocks in both relatively pristine and heavily disturbed habitats".[^peterman2012]

## Claims that need a citation

* **U09, needs citation.** The paper says: "landslides caused by deforestation". Note: Proposed 2026-12-10: 'local factors, such as the 2019 Big Bar landslide on the Fraser River [@eartheconomics2021]'. Earth Economics 2021 p. 16. Drop 'caused by deforestation': no source found.

## Citation ledger

Checked on 2026-12-10 by claude-code/2026-12-10. Tool-resolved, not human-verified.

| Source | Resolved by | Full text | Passage | Quote |
|---|---|---|---|---|
| [`bull2022`](https://doi.org/10.1093/icesjms/fsac099) | CrossRef | yes | p. 1445 (abstract) | “require immediate actions, requiring us to re-think the methods behind stock assessment and forge stronger linkages between data, models and policies” |
| [`peterman2012`](https://doi.org/10.1139/f2012-063) | CrossRef | yes | Results and discussion | “the large spatial scale of similar time trends in productivity for over 25 stocks in both relatively pristine and heavily disturbed habitats” |

[^bull2022]: Bull et al. (2022). The likely suspects framework: The need for a life cycle approach for managing Atlantic salmon (\emphSalmo salar) stocks across multiple scales. Checked at: p. 1445 (abstract).
[^peterman2012]: Peterman and Dorner (2012). A widespread decrease in productivity of sockeye salmon (\emphOncorhynchus nerka) populations in western North America. Checked at: Results and discussion.
