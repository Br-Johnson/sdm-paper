---
type: Reference
title: "DFO spawner–recruit repository on GitHub (2023–2026)"
description: "DFO's code-based compilation of Northeast Pacific spawner-recruit series, built on the KNB sources plus new ADF&G files, with no licence or release."
status: draft
context: data-informatics
tags: [sdm-paper, dataset-lineage, sockeye]
resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository"
generated:
  by: claude-code/2026-12-10
  at: 2026-12-10T00:00:00Z
sources:
  - id: gh-repo
    resource: "https://api.github.com/repos/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository"
    title: "GitHub API records for the repository, its commits, releases and tags"
    author: "GitHub"
  - id: gh-readme
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository#readme"
    title: "Northeast Pacific salmon spawner-recruitment repository, README"
    author: "Pacific-salmon-assess"
  - id: gh-tree
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/tree/main/data"
    title: "Repository file tree, data folder"
    author: "Pacific-salmon-assess"
  - id: gh-sources
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/blob/main/data/raw%20data/sockeye/sockeye_sources.csv"
    title: "sockeye_sources.csv"
    author: "Pacific-salmon-assess"
  - id: gh-stockinfo
    resource: "https://github.com/Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository/blob/main/data/filtered%20datasets/stock_info2026-08-27.csv"
    title: "stock_info2026-08-27.csv"
    author: "Pacific-salmon-assess"
  - id: gh-org
    resource: "https://api.github.com/orgs/Pacific-salmon-assess"
    title: "GitHub API record for the Pacific-salmon-assess organization"
    author: "GitHub"
  - id: knb-sources
    resource: "scope: brood-table source list (Source.ID 1-12) in the KNB package doi:10.5063/F1891459"
    title: "Brood table source list"
    author: "Brenner et al."
relationships:
  - to: concepts/knb-f1891459
    type: depends_on
    note: "PROV prov:wasDerivedFrom. Sockeye source rows 1-12 match the KNB source list word for word, and the sockeye data match the F1891459 file value for value for 48 of the 50 shared stocks (Frazer differs by 1 fish, Copper brood years 2011-2013 were updated); see dataset-lineage/checks/."
    cites: [gh-sources, knb-sources]
  - to: concepts/agency-brood-tables
    type: depends_on
    note: "PROV prov:hadPrimarySource. The raw data folder holds Alaska brood tables dated 2023 and 2025 and BC files for Skeena, Nass and Somass."
    cites: [gh-tree]
alignment:
  gaps:
    - registry: external
      status: no-term
      mint_target: do-not-mint
      state: open
      note: "This card records one version of a dataset and its provenance. It is a record about a release, not a domain concept, so no ontology term applies and none should be minted."
---

# DFO spawner–recruit repository on GitHub (2023–2026)

- **Who.** The Pacific-salmon-assess GitHub organization. Its profile gives "Fisheries and Oceans Canada" as its description, and GitHub has not verified the organization.[^gh-org] The README names B. Connors and D. Greenberg as contacts.[^gh-readme] The latest commit is by D. Greenberg.[^gh-repo]
- **When.** Created 2023-08-18; last push 2026-08-31.[^gh-repo] Filtered outputs carry dates from 2026-06-23 to 2026-08-27 in their file names.[^gh-tree]
- **What.** Code (data_filtering.R) combines and filters spawner–recruit series for several species. The outputs are a stock_info file and a salmon_productivity_compilation file, each with its creation date in the name.[^gh-readme] The newest stock_info file, data/filtered datasets/stock_info2026-08-27.csv, has one row for each stock (356 stocks, 101 of them sockeye), with location, years, source and URL columns.[^gh-stockinfo] The repository has no data dictionary that defines the columns.[^gh-tree]
- **Derived from.** Sockeye source rows 1–12 match the KNB source list word for word;[^gh-sources][^knb-sources] rows 13–17 add ADF&G reports from 2014 to 2024.[^gh-sources] The README describes the raw files as original data sets from collaborators or from published databases.[^gh-readme] They include Alaska brood tables with 2023 and 2025 in their file names, for Bristol Bay, Kenai, Kasilof, Southeast Alaska and Westward, and BC files for Skeena, Nass and Somass.[^gh-tree]
- **Licence and terms.** No licence file.[^gh-repo] The README says ADF&G keeps intellectual property rights and must be credited, and asks users to tell the maintainers before they start.[^gh-readme]
- **Practice gap.** The README tells users to check that they have the most recent release, but on 2026-12-10 and again on 2026-12-11 the repository had no releases and no tags,[^gh-repo] so no output has a fixed version to cite.

[^gh-repo]: GitHub API, read on 2026-12-10 and 2026-12-11 (created_at, pushed_at, license, commits, releases, tags).
[^gh-readme]: Repository README, read on 2026-12-10 and 2026-12-11.
[^gh-tree]: Repository file tree, read on 2026-12-10 and 2026-12-11.
[^gh-stockinfo]: stock_info2026-08-27.csv in the repository, read on 2026-12-11.
[^gh-org]: GitHub API organization record (description, is_verified), read on 2026-12-11.
[^gh-sources]: sockeye_sources.csv in the repository.
[^knb-sources]: Source list in the KNB package by Brenner et al.
