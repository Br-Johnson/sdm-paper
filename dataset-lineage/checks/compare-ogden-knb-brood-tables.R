# Compare the Ogden et al. (2015) BC database with the KNB brood table files.
#
# Evidence for edge E20 (KNB brood tables and the Ogden et al. 2015 database).
#
# Inputs
# - dataset-lineage/checks/ogden-2015/Salmon_RS_Database.csv: the Ogden et al. 2015
#   database file from the Government of Canada Open Government Portal (DFO record
#   3d659575-4125-44b4-8d8f-c050d6624758), as downloaded by Brett Johnson on 2026-12-12.
#   Its README says the portal copy was updated in 2024; its newest sockeye year is 2013
#   and every source it names is dated 2013 or 2014.
# - The four KNB brood table copies in the Connors et al. 2020 GitHub release (tag V1.1.0),
#   and the source list and stock list in DFO's GitHub repository, both pinned to a commit.
#
# For each BC sockeye stock in a KNB file, the script finds the Ogden et al. series
# (conservation unit, management area or aggregate) whose values match it most often,
# then counts the brood years in which spawners and recruits agree to within one fish.
# Ogden et al. give Fraser spawners as effective female spawners (EFS) and leave the
# Spawner column empty, so a KNB spawner value counts as matching if it equals either.
#
# Run from the repository root:  Rscript dataset-lineage/checks/compare-ogden-knb-brood-tables.R
# Writes dataset-lineage/checks/compare-ogden-knb-brood-tables.csv

dfo_commit <- "2cacba409fcdda78018709134270b3509cc9dd36"
connors_commit <- "64911cdfe216b3328c72c561dcd1d78bfd215ab9" # tag V1.1.0
ogden_path <- "dataset-lineage/checks/ogden-2015/Salmon_RS_Database.csv"

raw <- function(repo, commit, path) {
  paste0("https://raw.githubusercontent.com/", repo, "/", commit, "/",
         utils::URLencode(path))
}
dfo_repo <- "Pacific-salmon-assess/Northeast-Pacific-salmon-spawner-recruitment-repository"
knb_files <- c("raw_brood_table_2017_12_22.csv", "raw_brood_table_2018_03_23.csv",
               "raw_brood_table_2019_03_31.csv", "raw_brood_table_2019_07_16.csv")

as_number <- function(x) suppressWarnings(as.numeric(gsub(",", "", x)))
within_one <- function(a, b) !is.na(a) & !is.na(b) & abs(a - b) <= 1

ogden <- utils::read.csv(ogden_path, check.names = FALSE, stringsAsFactors = FALSE)
ogden <- ogden[ogden$Species == "Sockeye", ]
ogden$unit <- ogden[["CU or PFMA or aggregate"]]
ogden$spawners <- as_number(ogden$Spawner)
ogden$efs <- as_number(ogden$EFS)
ogden$recruits <- as_number(ogden$NTotRec)
ogden_units <- split(ogden, ogden$unit)

# The KNB source list rows that arrived through J. Irvine in 2014, and whether their
# provider and date appear word for word in the Ogden et al. Source column.
sources <- utils::read.csv(raw(dfo_repo, dfo_commit, "data/raw data/sockeye/sockeye_sources.csv"),
                           stringsAsFactors = FALSE)
stock_info <- utils::read.csv(raw(dfo_repo, dfo_commit, "data/raw data/sockeye/sockeye_info.csv"),
                              stringsAsFactors = FALSE)
irvine <- sources[sources$Source.ID %in% 8:10, c("Source.ID", "Source")]
irvine$provider_and_date <- sub(" via .*$", "", irvine$Source)
# The same person and date written another way ("Karl English (LGL) June 23 2014" and
# "Karl English 23June 2014") count as a match: the surname and the date's numbers must agree.
date_numbers <- function(x) paste(sort(regmatches(x, gregexpr("[0-9]+", x))[[1]]), collapse = " ")
ogden_sources <- unique(ogden$Source)
irvine$ogden_source <- vapply(irvine$provider_and_date, function(s) {
  surname <- sub(" .*$", "", sub("^.*?([A-Z][a-z]+)( \\(LGL\\))? [A-Z0-9].*$", "\\1", s, perl = TRUE))
  hit <- ogden_sources[grepl(surname, ogden_sources, fixed = TRUE) &
                         vapply(ogden_sources, date_numbers, "") == date_numbers(s)]
  if (length(hit)) paste(hit, collapse = "; ") else "none"
}, character(1))
irvine$stocks_in_stock_list <- vapply(
  as.character(irvine$Source.ID),
  function(id) paste(stock_info$Stock[!is.na(stock_info$Source.ID) & trimws(stock_info$Source.ID) == id], collapse = "; "),
  character(1)
)
message("KNB source rows 8-10 and the Ogden et al. Source column:")
print(irvine[, c("Source.ID", "provider_and_date", "ogden_source", "stocks_in_stock_list")],
      row.names = FALSE)

compare_stock <- function(knb_stock) {
  scores <- lapply(names(ogden_units), function(u) {
    b <- ogden_units[[u]]
    m <- merge(knb_stock[, c("BroodYear", "TotalEscapement", "TotalRecruits")],
               b[, c("Year", "spawners", "efs", "recruits")], by.x = "BroodYear", by.y = "Year")
    s_both <- !is.na(m$TotalEscapement) & (!is.na(m$spawners) | !is.na(m$efs))
    r_both <- !is.na(m$TotalRecruits) & !is.na(m$recruits)
    data.frame(
      ogden_unit = u,
      spawner_years = sum(s_both),
      spawner_years_equal = sum(s_both & (within_one(m$TotalEscapement, m$spawners) |
                                            within_one(m$TotalEscapement, m$efs))),
      recruit_years = sum(r_both),
      recruit_years_equal = sum(r_both & within_one(m$TotalRecruits, m$recruits)),
      median_recruit_ratio = if (any(r_both)) stats::median(m$TotalRecruits[r_both] / m$recruits[r_both]) else NA_real_
    )
  })
  scores <- do.call(rbind, scores)
  best <- scores[order(-(scores$spawner_years_equal + scores$recruit_years_equal), -scores$spawner_years), ][1, ]
  # Two or fewer equal values can happen by chance, so such a stock has no match.
  if (best$spawner_years_equal + best$recruit_years_equal < 3) {
    best$ogden_unit <- "none"
    best[, c("spawner_years", "recruit_years")] <- 0L
    best$median_recruit_ratio <- NA_real_
  }
  best
}

rows <- lapply(knb_files, function(f) {
  knb <- utils::read.csv(raw("brendanmichaelconnors/sockeye-climate-competition", connors_commit,
                             file.path("data-downloaded", f)),
                         check.names = FALSE, stringsAsFactors = FALSE)
  bc <- knb[knb$Jurisdiction == "BC", ]
  per_stock <- lapply(split(bc, bc$Stock), function(s) {
    best <- compare_stock(s)
    cbind(data.frame(knb_file = f, knb_stock = s$Stock[1], knb_region = s$Region[1]), best)
  })
  do.call(rbind, per_stock)
})
out <- do.call(rbind, rows)
out$median_recruit_ratio <- round(out$median_recruit_ratio, 3)
out$dfo_github_commit <- dfo_commit
out$knb_copy_commit <- connors_commit
rownames(out) <- NULL

totals <- stats::aggregate(
  cbind(spawner_years, spawner_years_equal, recruit_years, recruit_years_equal) ~ knb_file,
  data = out, FUN = sum
)
message("\nBC stocks in each KNB file, summed over stocks:")
print(totals, row.names = FALSE)
message("\nFirst KNB file, by stock:")
print(out[out$knb_file == knb_files[1], c("knb_stock", "ogden_unit", "spawner_years_equal", "spawner_years",
                                          "recruit_years_equal", "recruit_years", "median_recruit_ratio")],
      row.names = FALSE)
message("\nStocks added after the first KNB file:")
print(out[out$knb_file == knb_files[4] & out$knb_region != "Fraser River",
          c("knb_stock", "ogden_unit", "spawner_years_equal", "spawner_years",
            "recruit_years_equal", "recruit_years", "median_recruit_ratio")], row.names = FALSE)

utils::write.csv(out, "dataset-lineage/checks/compare-ogden-knb-brood-tables.csv", row.names = FALSE)
