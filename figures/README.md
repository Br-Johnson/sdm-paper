# Figures 1 and 2: how to rebuild them

Both figures are drawn by R scripts from data kept in this repository, so anyone can rebuild them and get the same images.

| Figure | Script | Inputs | Outputs |
|---|---|---|---|
| Figure 1, best practices and versions of the Sockeye Salmon productivity dataset | `scripts/build-sockeye-lineage-figure.R` | `dataset-lineage/timeline.csv`, `dataset-lineage/edges.csv` | `figures/fig-sockeye-lineage.png` and `.pdf` |
| Figure 2, salmon dataset DOIs in DataCite | `scripts/build-datacite-salmon-visibility.R` | `data-raw/datacite_salmon_visibility_snapshot.rds` (DataCite Public API snapshot of 2026-06-15) | `figures/fig-datacite-salmon-visibility.png` and `.pdf`; `data/datacite_salmon_visibility_*.csv` |

## Rebuild

From the repository root, with R 4.3 or later:

```
make restore    # once: installs the package versions in renv.lock
make figures    # both figures; Figure 2 takes about 7 minutes
```

`make fig1` and `make fig2` rebuild one figure. `make figures` also writes `figures/session-info.txt`, the R and package versions used. `renv.lock` is a lockfile only: the project does not activate renv, so it does not change how R starts here.

Figure 2 uses the saved DataCite snapshot by default. `Rscript scripts/build-datacite-salmon-visibility.R --refresh` queries DataCite again, which gives different counts as new records are registered.

## What each script checks

- Figure 1 stops if a mark or link names a row of `timeline.csv` or `edges.csv` that is missing, or if the drawn year falls outside the ledger's dates. Each practice mark has a comment that says why it is in place, partly in place or not found, judged against the quick-start steps in Table 1.
- Figure 2 stops if a duplicate DOI, a record that is not a Findable dataset, a known false positive or an implausible year remains after filtering. It counts datasets, not DOI records: version DOIs that point to a concept DOI (`IsVersionOf`) and Figshare-style `.vN` DOIs count once, with the metadata of the newest version.
- `dataset-lineage/checks/compare-github-knb-brood-tables.R` (`make check-lineage`) compares the DFO GitHub sockeye table with the KNB brood-table files, both pinned to a commit. It is the evidence for the GitHub link in Figure 1, panel B, and needs internet access.
- `dataset-lineage/checks/compare-ogden-knb-brood-tables.R` (also run by `make check-lineage`) compares the Ogden et al. 2015 database, kept in `dataset-lineage/checks/ogden-2015/`, with the same KNB files. It is the evidence that KNB shares providers with Ogden et al. but was not built from their file, the dotted line in Figure 1, panel B.

## Moving these to their own repository

To release the figure code on its own, for example with a Zenodo DOI, copy `scripts/build-sockeye-lineage-figure.R`, `scripts/build-datacite-salmon-visibility.R`, `dataset-lineage/`, `data-raw/datacite_salmon_visibility_snapshot.rds`, `renv.lock`, `Makefile` and this file. The scripts use paths relative to the repository root and need nothing else from the paper.
