# Compare the DFO GitHub sockeye brood table with the KNB brood table files.
#
# Evidence for edges E34 (DFO GitHub <- KNB 10.5063/F1891459) and for the data
# source of the Connors et al. 2020 release (timeline row T23).
#
# KNB and Zenodo are not reachable from every network, so the KNB files are read
# from the Connors et al. 2020 GitHub release (tag V1.1.0), whose
# data_download.R saved them from DataONE. Both repositories are pinned to a
# commit, so the result does not change when they do.
#
# Run from the repository root:  Rscript dataset-lineage/checks/compare-github-knb-brood-tables.R
# Writes dataset-lineage/checks/compare-github-knb-brood-tables.csv

dfo_commit <- "2cacba409fcdda78018709134270b3509cc9dd36"
connors_commit <- "64911cdfe216b3328c72c561dcd1d78bfd215ab9" # tag V1.1.0

raw <- function(repo, commit, path) {
  paste0("https://raw.githubusercontent.com/", repo, "/", commit, "/",
         utils::URLencode(path))
}

dfo_url <- raw("Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository",
               dfo_commit, "data/raw data/sockeye/sockeye_data.csv")
knb_files <- c("raw_brood_table_2017_12_22.csv", "raw_brood_table_2018_03_23.csv",
               "raw_brood_table_2019_03_31.csv", "raw_brood_table_2019_07_16.csv")

read_table <- function(url) {
  x <- utils::read.csv(url, check.names = FALSE, na.strings = c("NA", ""),
                       stringsAsFactors = FALSE, fileEncoding = "UTF-8-BOM")
  names(x)[names(x) == "TotalEscapement"] <- "Spawners"
  names(x)[names(x) == "TotalRecruits"] <- "Recruits"
  x$key <- paste(x$Stock.ID, x$BroodYear)
  x[!duplicated(x$key), ]
}

dfo <- read_table(dfo_url)
value_cols <- setdiff(names(dfo), c("key", "Stock.ID", "BroodYear"))

same <- function(a, b) {
  na <- suppressWarnings(as.numeric(a))
  nb <- suppressWarnings(as.numeric(b))
  num <- !is.na(na) & !is.na(nb)
  out <- ifelse(num, abs(na - nb) < 1e-6, (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b))
  out[is.na(out)] <- FALSE
  out
}

rows <- lapply(knb_files, function(f) {
  knb <- read_table(raw("brendanmichaelconnors/sockeye-climate-competition",
                        connors_commit, file.path("data-downloaded", f)))
  shared <- intersect(dfo$key, knb$key)
  a <- dfo[match(shared, dfo$key), ]
  b <- knb[match(shared, knb$key), ]
  cols <- intersect(value_cols, names(knb))
  differ <- vapply(cols, function(c) !same(as.character(a[[c]]), as.character(b[[c]])),
                   logical(length(shared)))
  stocks_differ <- sort(unique(a$Stock[rowSums(differ) > 0]))
  data.frame(
    knb_file = f,
    knb_stocks = length(unique(knb$Stock)),
    knb_stock_years = nrow(knb),
    shared_stock_years = length(shared),
    values_compared = length(differ),
    values_differ = sum(differ),
    shared_stocks = length(intersect(unique(dfo$Stock), unique(knb$Stock))),
    stocks_with_differences = paste(stocks_differ, collapse = "; ")
  )
})
out <- do.call(rbind, rows)
out$dfo_github_commit <- dfo_commit
out$knb_copy_commit <- connors_commit
print(out[, 1:8], row.names = FALSE)
utils::write.csv(out, "dataset-lineage/checks/compare-github-knb-brood-tables.csv", row.names = FALSE)
