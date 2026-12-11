#!/usr/bin/env Rscript

# Draws the versions of the multistock sockeye spawner-recruit data set
# (@fig-sockeye-lineage in index.qmd) from the records in dataset-lineage/.
# Run from the repository root:
#   Rscript scripts/build-sockeye-lineage-figure.R

options(warn = 1)

required_packages <- c("ggplot2", "readr")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  stop("Missing required R package(s): ", paste(missing_packages, collapse = ", "), call. = FALSE)
}

figure_png_path <- file.path("figures", "fig-sockeye-lineage.png")
figure_pdf_path <- file.path("figures", "fig-sockeye-lineage.pdf")
figure_width_in <- 7
figure_height_in <- 4.2

timeline <- readr::read_csv(file.path("dataset-lineage", "timeline.csv"), show_col_types = FALSE)
edges <- readr::read_csv(file.path("dataset-lineage", "edges.csv"), show_col_types = FALSE)

# Rows, top to bottom. Each row names the reference that the paper cites for that copy.
row_labels <- c(
  cohen = "Peterman and Dorner\n(2011, 2012)",
  ogden = "Ogden et al. (2015),\nopen data portal",
  knb = "Brenner et al. (2017),\nKNB repository",
  connors = "Connors et al. (2020),\nZenodo",
  github = "Pacific-salmon-assess\n(2026), GitHub"
)
row_y <- stats::setNames(rev(seq_along(row_labels)), names(row_labels))

status_labels <- c(
  none = "No public copy found",
  public = "Public copy, no DOI",
  doi = "Public copy with DOI"
)
status_fill <- c(none = "#ffffff", public = "#6aabf1", doi = "#1757ac")
outline <- "#0e3d7e"
ink <- "#191919"
secondary_ink <- "#666666"
link_ink <- "#4d4d4d"
hairline <- "#e7e7e7"
period_fill <- "#e3e3e3"
period_outline <- "#9e9e9e"

# Each element names the ledger row (timeline.csv) or edge (edges.csv) that it draws.
# A date that the ledger gives only as a year is drawn at mid-year, or at the start
# of the copy's period when that is later.
versions <- data.frame(
  row = c("cohen", "cohen", "ogden", "knb", "connors", "github"),
  date = c("2011-02-15", "2012-07-01", "2015-07-01", "2017-11-21", "2020-05-07", "2023-08-18"),
  status = c("none", "none", "public", "public", "doi", "public"),
  ledger_id = c("T08", "T09", "T10", "T13", "T23", "T27")
)

knb_dois <- data.frame(
  row = "knb",
  date = c("2018-08-27", "2018-11-16", "2018-11-16", "2019-01-04", "2019-03-19", "2019-11-12", "2021-08-12"),
  status = "doi",
  ledger_id = c("T17", "T18", "T18", "T19", "T20", "T21", "T26")
)

update_periods <- data.frame(
  row = c("knb", "github"),
  start = c("2017-11-21", "2023-08-18"),
  end = c("2021-08-12", "2026-08-31"),
  start_id = c("T13", "T27"),
  end_id = c("T26", "T29")
)

agency_inputs <- data.frame(
  row = c("cohen", "ogden", "knb", "github", "github"),
  date = c("2011-02-15", "2015-07-01", "2017-11-21", "2023-08-18", "2025-07-01"),
  edge_id = c("E06", "E14", "E19", "E35", "E35"),
  ledger_id = c("T08", "T10", "T13", "T28", "T28")
)

# The long link from the 2012 paper bends above the Ogden et al. row.
links <- data.frame(
  edge_id = c("E12", "E29", "E20", "E31", "E34"),
  from_row = c("cohen", "cohen", "ogden", "knb", "knb"),
  from_date = c("2011-02-15", "2012-07-01", "2015-07-01", "2019-11-12", "2019-11-12"),
  to_row = c("cohen", "knb", "knb", "connors", "github"),
  to_date = c("2012-07-01", "2019-11-12", "2017-11-21", "2020-05-07", "2023-08-18"),
  curved = c(FALSE, TRUE, FALSE, FALSE, FALSE)
)

decimal_year <- function(date) {
  date <- as.Date(date)
  year <- as.integer(format(date, "%Y"))
  start <- as.Date(sprintf("%d-01-01", year))
  end <- as.Date(sprintf("%d-01-01", year + 1L))
  year + as.numeric(date - start) / as.numeric(end - start)
}

# Stop if a ledger row is missing or its year range no longer covers the drawn date.
check_ledger_dates <- function(ids, dates) {
  ledger_dates <- timeline$date[match(ids, timeline$id)]
  if (anyNA(ledger_dates)) {
    stop("Ledger rows missing: ", paste(unique(ids[is.na(ledger_dates)]), collapse = ", "), call. = FALSE)
  }
  drawn_year <- as.integer(substr(dates, 1, 4))
  covered <- vapply(seq_along(ids), function(i) {
    years <- as.integer(regmatches(ledger_dates[i], gregexpr("[0-9]{4}", ledger_dates[i]))[[1]])
    drawn_year[i] >= min(years) && drawn_year[i] <= max(years)
  }, logical(1))
  if (!all(covered)) {
    stop("Ledger year differs for: ", paste(unique(ids[!covered]), collapse = ", "), call. = FALSE)
  }
}

check_edges <- function(ids, prov_terms) {
  found <- match(ids, edges$id)
  if (anyNA(found)) {
    stop("Ledger edges missing: ", paste(unique(ids[is.na(found)]), collapse = ", "), call. = FALSE)
  }
  terms <- edges$prov_term[found]
  if (!all(terms %in% prov_terms)) {
    stop("Unexpected PROV term for: ", paste(unique(ids[!terms %in% prov_terms]), collapse = ", "), call. = FALSE)
  }
}

check_ledger_dates(versions$ledger_id, versions$date)
check_ledger_dates(knb_dois$ledger_id, knb_dois$date)
check_ledger_dates(c(update_periods$start_id, update_periods$end_id), c(update_periods$start, update_periods$end))
check_ledger_dates(agency_inputs$ledger_id, agency_inputs$date)
check_edges(agency_inputs$edge_id, "prov:hadPrimarySource")
check_edges(links$edge_id, c("prov:wasDerivedFrom", "prov:wasRevisionOf"))

# A link is dashed when the ledger marks it as inferred.
links$evidence <- edges$evidence[match(links$edge_id, edges$id)]
links$link_type <- ifelse(links$evidence == "inferred", "Inferred", "Documented")

x_limits <- c(2010.4, 2027.1)
y_limits <- c(0.35, 5.55)

# Approximate panel scale (inches per unit), used to stop links short of the points.
panel_width_in <- 5.3
panel_height_in <- 2.85
x_inch <- panel_width_in / diff(x_limits)
y_inch <- panel_height_in / diff(y_limits)

shorten <- function(x0, y0, x1, y1, gap_in) {
  dx <- (x1 - x0) * x_inch
  dy <- (y1 - y0) * y_inch
  length_in <- sqrt(dx^2 + dy^2)
  ux <- dx / length_in
  uy <- dy / length_in
  data.frame(
    x = x0 + ux * gap_in / x_inch,
    y = y0 + uy * gap_in / y_inch,
    xend = x1 - ux * gap_in / x_inch,
    yend = y1 - uy * gap_in / y_inch
  )
}

point_df <- rbind(versions[, c("row", "date", "status")], knb_dois[, c("row", "date", "status")])
point_df$x <- decimal_year(point_df$date)
point_df$y <- row_y[point_df$row]
point_df$status <- factor(point_df$status, levels = names(status_labels))

period_df <- update_periods
period_df$xmin <- decimal_year(period_df$start)
period_df$xmax <- decimal_year(period_df$end)
period_df$y <- row_y[period_df$row]
period_df$key <- "period"

agency_df <- agency_inputs
agency_df$x <- decimal_year(agency_df$date)
agency_df$y <- row_y[agency_df$row] + 0.3
agency_df$key <- "agency"

link_df <- cbind(
  links,
  shorten(
    x0 = decimal_year(links$from_date),
    y0 = row_y[links$from_row],
    x1 = decimal_year(links$to_date),
    y1 = row_y[links$to_row],
    gap_in = 0.09
  )
)

link_arrow <- grid::arrow(length = grid::unit(1.5, "mm"), type = "closed")

plot <- ggplot2::ggplot() +
  ggplot2::geom_hline(yintercept = row_y, colour = hairline, linewidth = 0.3) +
  ggplot2::geom_rect(
    data = period_df,
    ggplot2::aes(xmin = .data$xmin, xmax = .data$xmax, ymin = .data$y - 0.09, ymax = .data$y + 0.09, colour = .data$key),
    fill = period_fill,
    linewidth = 0.3
  ) +
  ggplot2::geom_segment(
    data = link_df[!link_df$curved, ],
    ggplot2::aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend, linetype = .data$link_type),
    arrow = link_arrow,
    colour = link_ink,
    linewidth = 0.35
  ) +
  ggplot2::geom_curve(
    data = link_df[link_df$curved, ],
    ggplot2::aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend, linetype = .data$link_type),
    curvature = -0.3,
    arrow = link_arrow,
    colour = link_ink,
    linewidth = 0.35
  ) +
  ggplot2::geom_point(
    data = point_df,
    ggplot2::aes(x = .data$x, y = .data$y, fill = .data$status),
    shape = 21,
    size = 3.2,
    stroke = 0.45,
    colour = outline
  ) +
  ggplot2::geom_point(
    data = agency_df,
    ggplot2::aes(x = .data$x, y = .data$y, shape = .data$key),
    size = 1.7,
    fill = link_ink,
    colour = link_ink
  ) +
  ggplot2::annotate(
    "text", x = 2019.55, y = row_y[["knb"]] - 0.36, label = "Versioned DOIs",
    hjust = 1, size = 2.6, colour = ink
  ) +
  ggplot2::annotate(
    "text", x = decimal_year("2026-08-31"), y = row_y[["github"]] - 0.36,
    label = "No license, release, or DOI", hjust = 1, size = 2.6, colour = ink
  ) +
  ggplot2::scale_fill_manual(
    name = "Data copy",
    values = status_fill,
    labels = status_labels,
    breaks = names(status_labels),
    drop = FALSE
  ) +
  ggplot2::scale_linetype_manual(
    name = "Built from an earlier version",
    values = c(Documented = "solid", Inferred = "22"),
    labels = c(Documented = "Documented", Inferred = "Inferred from source lists")
  ) +
  ggplot2::scale_colour_manual(
    name = NULL,
    values = c(period = period_outline),
    labels = c(period = "Copy updated over\nthis period")
  ) +
  ggplot2::scale_shape_manual(
    name = NULL,
    values = c(agency = 25),
    labels = c(agency = "New source series\nfrom agency staff")
  ) +
  ggplot2::scale_x_continuous(
    name = "Year",
    limits = x_limits,
    breaks = seq(2012, 2026, 2),
    expand = c(0, 0)
  ) +
  ggplot2::scale_y_continuous(
    name = NULL,
    limits = y_limits,
    breaks = unname(row_y),
    labels = unname(row_labels),
    expand = c(0, 0)
  ) +
  ggplot2::guides(
    fill = ggplot2::guide_legend(order = 1, override.aes = list(size = 3)),
    linetype = ggplot2::guide_legend(order = 2, override.aes = list(linewidth = 0.45)),
    shape = ggplot2::guide_legend(order = 3),
    colour = ggplot2::guide_legend(order = 4)
  ) +
  ggplot2::theme_minimal(base_size = 8.5) +
  ggplot2::theme(
    panel.grid.major.y = ggplot2::element_blank(),
    panel.grid.minor = ggplot2::element_blank(),
    panel.grid.major.x = ggplot2::element_line(colour = hairline, linewidth = 0.25),
    axis.text.y = ggplot2::element_text(colour = ink, size = 8, lineheight = 0.95, hjust = 1),
    axis.text.x = ggplot2::element_text(colour = secondary_ink, size = 7.5),
    axis.title.x = ggplot2::element_text(colour = secondary_ink, size = 7.5, margin = ggplot2::margin(t = 3)),
    legend.position = "bottom",
    legend.direction = "vertical",
    legend.box = "horizontal",
    legend.box.just = "top",
    legend.justification = "left",
    legend.title = ggplot2::element_text(colour = ink, size = 7.5, face = "bold"),
    legend.text = ggplot2::element_text(colour = ink, size = 7.5),
    legend.key.size = grid::unit(3.6, "mm"),
    legend.spacing.x = grid::unit(4, "mm"),
    legend.margin = ggplot2::margin(0, 4, 0, 0),
    plot.margin = ggplot2::margin(6, 10, 4, 4)
  )

# cairo_pdf needs XQuartz on macOS; without it, use the Quartz PDF device, which also embeds fonts.
open_pdf_device <- function(path, width, height) {
  cairo_works <- capabilities("cairo") && tryCatch(
    {
      grDevices::cairo_pdf(tempfile(fileext = ".pdf"), width = 1, height = 1)
      grDevices::dev.off()
      TRUE
    },
    warning = function(w) FALSE,
    error = function(e) FALSE
  )
  if (cairo_works) {
    grDevices::cairo_pdf(path, width = width, height = height)
  } else if (capabilities("aqua")) {
    grDevices::quartz(type = "pdf", file = path, width = width, height = height)
  } else {
    grDevices::pdf(path, width = width, height = height)
  }
}

write_figure <- function(path, device) {
  if (identical(device, "png")) {
    if (requireNamespace("ragg", quietly = TRUE)) {
      ragg::agg_png(path, width = figure_width_in, height = figure_height_in, units = "in", res = 600)
    } else {
      grDevices::png(path, width = figure_width_in, height = figure_height_in, units = "in", res = 600)
    }
  } else {
    open_pdf_device(path, figure_width_in, figure_height_in)
  }
  on.exit(grDevices::dev.off(), add = TRUE)
  print(plot)
}

dir.create("figures", showWarnings = FALSE, recursive = TRUE)
write_figure(figure_png_path, "png")
write_figure(figure_pdf_path, "pdf")
message("Wrote figure: ", figure_png_path)
message("Wrote figure: ", figure_pdf_path)
