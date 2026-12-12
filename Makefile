# Rebuild the paper's figures from the data in this repository.
#   make figures      both figures (Figure 2 takes about 7 minutes)
#   make fig1         Figure 1, the Sockeye Salmon dataset timeline
#   make fig2         Figure 2, DataCite salmon dataset metadata (cached snapshot)
#   make check-lineage   recompare the GitHub, Ogden et al. and KNB brood tables (needs internet)
#   make restore      install the package versions in renv.lock
# Run from the repository root. See figures/README.md.

RSCRIPT ?= Rscript

.PHONY: figures fig1 fig2 check-lineage restore session-info

figures: fig1 fig2 session-info

fig1:
	$(RSCRIPT) scripts/build-sockeye-lineage-figure.R

fig2:
	$(RSCRIPT) scripts/build-datacite-salmon-visibility.R --use-cache

check-lineage:
	$(RSCRIPT) dataset-lineage/checks/compare-github-knb-brood-tables.R
	$(RSCRIPT) dataset-lineage/checks/compare-ogden-knb-brood-tables.R

restore:
	$(RSCRIPT) -e 'if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv"); renv::restore(lockfile = "renv.lock", prompt = FALSE)'

session-info:
	$(RSCRIPT) -e 'pk <- c("dplyr","ggplot2","gtable","httr2","jsonlite","purrr","ragg","readr","scales","stringr","tibble","tidyr"); invisible(lapply(pk, requireNamespace)); writeLines(capture.output(sessionInfo()), "figures/session-info.txt")'
