#!/usr/bin/env Rscript

# Draws @fig-sockeye-lineage in index.qmd from the records in dataset-lineage/:
# panel A shows when each best practice in Table 1 was in place in a version of the
# multistock sockeye spawner-recruit data set, and panel B shows the versions.
# Run from the repository root:
#   Rscript scripts/build-sockeye-lineage-figure.R

options(warn = 1)

required_packages <- c("ggplot2", "readr", "gtable")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  stop("Missing required R package(s): ", paste(missing_packages, collapse = ", "), call. = FALSE)
}

figure_png_path <- file.path("figures", "fig-sockeye-lineage.png")
figure_pdf_path <- file.path("figures", "fig-sockeye-lineage.pdf")
figure_width_in <- 7
figure_height_in <- 7.4

timeline <- readr::read_csv(file.path("dataset-lineage", "timeline.csv"), show_col_types = FALSE)
edges <- readr::read_csv(file.path("dataset-lineage", "edges.csv"), show_col_types = FALSE)

ink <- "#191919"
secondary_ink <- "#666666"
link_ink <- "#4d4d4d"
hairline <- "#e7e7e7"
outline <- "#0e3d7e"
period_fill <- "#e3e3e3"
period_outline <- "#9e9e9e"
version_fill <- "#4d4d4d"
current_fill <- "#f2f2f2"

x_limits <- c(2010.4, 2027.1)
x_breaks <- seq(2012, 2026, 2)

# Panel A ---------------------------------------------------------------------------

# Names follow the numbered best practices in Table 1 (index.qmd).
practice_names <- c(
  bp1 = "1. Explicit governance",
  bp2 = "2. Proven infrastructure",
  bp3 = "3. Persistent identifiers",
  bp4 = "4. Shared metadata\nand vocabularies",
  bp5 = "5. Access, use, and trust",
  bp6 = "6. Credit and reuse\ntracking",
  bp7 = "7. Community\nco-development"
)

status_labels <- c(
  in_place = "In place",
  partly = "Partly in place",
  not_found = "Not found"
)
status_fill <- c(in_place = "#1757ac", partly = "#6aabf1", not_found = "#ffffff")

# Each mark names the ledger row (timeline.csv) whose fields, or whose card in
# dataset-lineage/okf/concepts/, record the practice. A practice is "in place" only
# when the version's records show most of the quick-start steps that Table 1 lists
# for it, and "partly" when they show some of them. For example, EML alone is one of
# the four steps of practice 4, so it counts as partly. Marks at 2026-08-31 give the
# state of the current GitHub version at its latest push. The 2011 working-group
# recommendation (bp7) is Recommendation 2 of T08, pp. 4 and 66 (citation ledger C13).
# The Ogden et al. copy is drawn at its portal release date, 2015-10-29 (T10).
# label_side says where the label sits: left-aligned at the first year,
# right-aligned at the last.
#
# Why each mark that is not "not found" has its status:
# bp1 T10   partly    DFO owns the portal record; no charter or committee.
# bp2 T10   partly    Government portal; files replaced in place, no versions or DOI.
# bp2 T13   in_place  KNB, which Table 1 names.
# bp2 T23   in_place  Zenodo, which Table 1 names.
# bp2 T29   partly    GitHub, with no archive.
# bp3 T17   partly    DataCite DOIs and submitter ORCIDs, but DataCite has no links
#                     between the seven DOIs and one DOI resolves to other metadata.
# bp3 T23   partly    A DataCite DOI for the release; the corrected code is not under it,
#                     and no ROR or ORCID was checked.
# bp4 T10   partly    Data dictionaries; no metadata standard.
# bp4 T13   partly    EML; no ontology terms, mappings or shared data model.
# bp4 T26   partly    EML with semantic annotations; no shared data model.
# bp4 T29   partly    A stock metadata file; no standard.
# bp5 T10   partly    CSV files with quality ratings; no API or scripts.
# bp5 T14   in_place  Versions, an API and the processing scripts in a trusted repository.
# bp5 T23   in_place  Analysis code on GitHub archived on Zenodo.
# bp5 T29   partly    Code on GitHub, no releases or archive.
# bp6 T09   partly    Providers credited in a table note.
# bp6 T10   partly    Open Government Licence - Canada; no citation text or tracking.
# bp6 T22   partly    A paper cites a KNB DOI and DataCite records it, but the KNB
#                     package has no license and the later Connors et al. citation is
#                     not counted.
# bp6 T28   partly    README asks for credit to ADF&G; no license.
practice_marks <- read.csv(text = "
practice,date,status,label,ledger_id,label_side
bp1,2015-10-29,partly,DFO owns\\nportal copy,T10,centre
bp1,2026-08-31,not_found,No charter\\nor owner,T29,end
bp2,2011-02-15,not_found,No public\\ncopy,T08,start
bp2,2015-10-29,partly,\"Portal, no\\nversions\",T10,centre
bp2,2017-11-21,in_place,KNB,T13,centre
bp2,2020-05-07,in_place,Zenodo,T23,centre
bp2,2026-08-31,partly,\"GitHub, not\\narchived\",T29,end
bp3,2015-10-29,not_found,No DOI,T10,centre
bp3,2018-08-27,partly,\"DOIs, not\\nlinked\",T17,centre
bp3,2020-05-07,partly,Release\\nDOI,T23,centre
bp3,2026-08-31,not_found,No DOI,T29,end
bp4,2011-02-15,not_found,Metadata\\nmissing,T08,start
bp4,2015-10-29,partly,Data\\ndictionaries,T10,centre
bp4,2017-11-21,partly,EML only,T13,centre
bp4,2021-08-12,partly,EML with\\nontology terms,T26,centre
bp4,2026-08-31,partly,Stock\\nmetadata file,T29,end
bp5,2015-10-29,partly,\"CSV, quality\\nratings\",T10,centre
bp5,2017-12-21,in_place,\"Versions,\\nAPI, scripts\",T14,centre
bp5,2020-05-07,in_place,Code\\narchived,T23,centre
bp5,2026-08-31,partly,\"Code, no\\nreleases\",T29,end
bp6,2012-07-01,partly,Credit in a\\ntable note,T09,start
bp6,2015-10-29,partly,Open\\nlicense,T10,centre
bp6,2020-02-17,partly,\"DOI cited,\\nno license\",T22,centre
bp6,2026-08-31,partly,\"No license;\\ncredit to ADF&G\",T28,end
bp7,2011-02-15,not_found,Working group\\nrecommended,T08,start
bp7,2026-08-31,not_found,No working\\ngroup named,T29,end
", stringsAsFactors = FALSE)
practice_marks$label <- gsub("\\n", "\n", practice_marks$label, fixed = TRUE)

# Panel B ---------------------------------------------------------------------------

# Rows, bottom to top. Each row names the reference that the paper cites for that copy.
row_labels <- c(
  cohen = "Peterman and Dorner\n(2011, 2012)",
  ogden = "Ogden et al. (2015),\nopen data portal",
  knb = "Brenner et al. (2017),\nKNB repository",
  connors = "Connors et al. (2020),\nZenodo",
  github = "Pacific-salmon-assess\n(2026), GitHub"
)
row_y <- stats::setNames(seq_along(row_labels), names(row_labels))

# Each element names the ledger row (timeline.csv) or edge (edges.csv) that it draws.
# A date that the ledger gives only as a year is drawn at mid-year, or at the start
# of the copy's period when that is later.
versions <- data.frame(
  row = c("cohen", "cohen", "ogden", "knb", "connors", "github"),
  date = c("2011-02-15", "2012-07-01", "2015-10-29", "2017-11-21", "2020-05-07", "2023-08-18"),
  ledger_id = c("T08", "T09", "T10", "T13", "T23", "T27")
)

knb_dois <- data.frame(
  row = "knb",
  date = c("2018-08-27", "2018-11-16", "2018-11-16", "2019-01-04", "2019-03-19", "2019-11-12", "2021-08-12"),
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
  date = c("2011-02-15", "2015-10-29", "2017-11-21", "2023-08-18", "2025-07-01"),
  edge_id = c("E06", "E14", "E19", "E35", "E35"),
  ledger_id = c("T08", "T10", "T13", "T28", "T28")
)

# The long link from the 2012 paper bends below the Ogden et al. point. Each link
# carries a short label that says how the later version relates to the earlier one,
# from the edge's note in edges.csv; label_x and label_y place it (in years and rows).
links <- data.frame(
  edge_id = c("E12", "E29", "E20", "E31", "E34"),
  from_row = c("cohen", "cohen", "ogden", "knb", "knb"),
  from_date = c("2011-02-15", "2012-07-01", "2015-10-29", "2019-11-12", "2019-11-12"),
  to_row = c("cohen", "knb", "knb", "connors", "github"),
  to_date = c("2012-07-01", "2019-11-12", "2017-11-21", "2020-05-07", "2023-08-18"),
  curved = c(FALSE, TRUE, FALSE, FALSE, FALSE),
  label = c(
    "Same data,\npeer-reviewed",
    "Updated and extended\n(Connors et al. 2020)",
    "Same providers,\nnot copied",
    "Data analyzed",
    "Same values,\nmore stocks"
  ),
  label_x = c(2011.85, 2018.3, 2013.7, 2019.95, 2022.6),
  label_y = c(0.7, 1.55, 2.55, 3.62, 3.95),
  label_hjust = c(0.5, 0, 0.5, 1, 0)
)

# Checks ----------------------------------------------------------------------------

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
  terms[is.na(terms)] <- ""
  if (!all(terms %in% prov_terms)) {
    stop("Unexpected PROV term for: ", paste(unique(ids[!terms %in% prov_terms]), collapse = ", "), call. = FALSE)
  }
}

stopifnot(
  all(practice_marks$practice %in% names(practice_names)),
  all(practice_marks$status %in% names(status_labels)),
  all(practice_marks$label_side %in% c("start", "centre", "end"))
)
check_ledger_dates(practice_marks$ledger_id, practice_marks$date)
check_ledger_dates(versions$ledger_id, versions$date)
check_ledger_dates(knb_dois$ledger_id, knb_dois$date)
check_ledger_dates(c(update_periods$start_id, update_periods$end_id), c(update_periods$start, update_periods$end))
check_ledger_dates(agency_inputs$ledger_id, agency_inputs$date)
check_edges(agency_inputs$edge_id, "prov:hadPrimarySource")
# E20 has no PROV term: the files were compared and KNB was not built from Ogden et al.
check_edges(links$edge_id, c("prov:wasDerivedFrom", "prov:wasRevisionOf", ""))

# Shared theme ----------------------------------------------------------------------

base_theme <- ggplot2::theme_minimal(base_size = 8.5) +
  ggplot2::theme(
    panel.grid.major.y = ggplot2::element_blank(),
    panel.grid.minor = ggplot2::element_blank(),
    panel.grid.major.x = ggplot2::element_line(colour = hairline, linewidth = 0.25),
    axis.text.y = ggplot2::element_text(colour = ink, size = 8, lineheight = 0.95, hjust = 1),
    axis.text.x = ggplot2::element_text(colour = secondary_ink, size = 7.5),
    axis.title.x = ggplot2::element_text(colour = secondary_ink, size = 7.5, margin = ggplot2::margin(t = 3)),
    plot.title = ggplot2::element_text(colour = ink, size = 8.5, margin = ggplot2::margin(b = 4)),
    plot.title.position = "plot",
    plot.tag = ggplot2::element_text(colour = ink, size = 12, face = "bold"),
    plot.tag.position = "topleft",
    legend.position = "bottom",
    legend.justification = "left",
    legend.title = ggplot2::element_text(colour = ink, size = 7.5),
    legend.text = ggplot2::element_text(colour = ink, size = 7.5),
    legend.key.size = grid::unit(3.6, "mm"),
    legend.margin = ggplot2::margin(0, 4, 0, 0),
    plot.margin = ggplot2::margin(6, 10, 4, 4)
  )

x_scale <- function(name) {
  ggplot2::scale_x_continuous(name = name, limits = x_limits, breaks = x_breaks, expand = c(0, 0))
}

# Panel A plot ----------------------------------------------------------------------

mark_df <- practice_marks
mark_df$x <- decimal_year(mark_df$date)

# Rows follow Table 1, with practice 1 at the top.
practice_order <- names(practice_names)
practice_y <- stats::setNames(rev(seq_along(practice_order)), practice_order)

mark_df$y <- practice_y[mark_df$practice]
mark_df$status <- factor(mark_df$status, levels = names(status_labels))
mark_df$hjust <- c(start = 0, centre = 0.5, end = 1)[mark_df$label_side]
mark_df$label_x <- mark_df$x + c(start = -0.15, centre = 0, end = 0.15)[mark_df$label_side]

# The current version is the GitHub copy, from its creation (T27) to its latest push.
current_start <- decimal_year(timeline$date[timeline$id == "T27"])
top_y <- length(practice_y) + 1.25

plot_practices <- ggplot2::ggplot(mark_df) +
  ggplot2::annotate(
    "rect", xmin = current_start, xmax = x_limits[2], ymin = -Inf, ymax = Inf,
    fill = current_fill, colour = NA
  ) +
  ggplot2::annotate(
    "text", x = (current_start + x_limits[2]) / 2, y = top_y - 0.3,
    label = "Current version", size = 7 / ggplot2::.pt, colour = ink
  ) +
  ggplot2::geom_hline(yintercept = practice_y, colour = hairline, linewidth = 0.3) +
  ggplot2::geom_text(
    ggplot2::aes(x = .data$label_x, y = .data$y + 0.25, label = .data$label, hjust = .data$hjust),
    vjust = 0,
    size = 7 / ggplot2::.pt,
    lineheight = 0.9,
    colour = ink
  ) +
  ggplot2::geom_point(
    ggplot2::aes(x = .data$x, y = .data$y, fill = .data$status),
    shape = 21,
    size = 3.2,
    stroke = 0.45,
    colour = outline
  ) +
  ggplot2::scale_fill_manual(
    name = "Practice in that version",
    values = status_fill,
    labels = status_labels,
    breaks = names(status_labels),
    drop = FALSE
  ) +
  x_scale(NULL) +
  ggplot2::scale_y_continuous(
    name = NULL,
    limits = c(0.55, top_y),
    breaks = unname(practice_y),
    labels = unname(practice_names[names(practice_y)]),
    expand = c(0, 0)
  ) +
  ggplot2::guides(fill = ggplot2::guide_legend(override.aes = list(size = 3))) +
  ggplot2::labs(tag = "A", title = "Best practices in each version") +
  base_theme +
  ggplot2::theme(legend.direction = "horizontal")

# Panel B plot ----------------------------------------------------------------------

y_limits <- c(0.35, 5.6)

# Approximate panel scale (inches per unit), used to stop links short of the points.
panel_width_in <- 5.3
panel_height_in <- 2.1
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

# A link is solid with an arrow when the later version was built from the earlier one,
# dotted with no arrow when they share data providers but the data were not copied
# (no PROV term in edges.csv), and dashed if the ledger marks a derivation as inferred.
links$evidence <- edges$evidence[match(links$edge_id, edges$id)]
links$prov_term <- edges$prov_term[match(links$edge_id, edges$id)]
links$link_type <- ifelse(
  is.na(links$prov_term) | links$prov_term == "",
  "Shared",
  ifelse(links$evidence == "inferred", "Inferred", "Documented")
)
link_linetypes <- c(Documented = "solid", Inferred = "22", Shared = "11")

# Legend keys show an arrowhead only for links drawn with one.
draw_key_link <- function(data, params, size) {
  if (!identical(data$linetype, link_linetypes[["Documented"]]) && !identical(data$linetype, link_linetypes[["Inferred"]])) {
    params$arrow <- NULL
  }
  ggplot2::draw_key_path(data, params, size)
}

point_df <- rbind(versions[, c("row", "date")], knb_dois[, c("row", "date")])
point_df$x <- decimal_year(point_df$date)
point_df$y <- row_y[point_df$row]

period_df <- update_periods
period_df$xmin <- decimal_year(period_df$start)
period_df$xmax <- decimal_year(period_df$end)
period_df$y <- row_y[period_df$row]
period_df$key <- "period"

agency_df <- agency_inputs
agency_df$x <- decimal_year(agency_df$date)
agency_df$y <- row_y[agency_df$row] + 0.32
agency_df$key <- "agency"

link_df <- cbind(
  links,
  shorten(
    x0 = decimal_year(links$from_date),
    y0 = row_y[links$from_row],
    x1 = decimal_year(links$to_date),
    y1 = row_y[links$to_row],
    gap_in = 0.08
  )
)

link_arrow <- grid::arrow(length = grid::unit(1.5, "mm"), type = "closed")

plot_versions <- ggplot2::ggplot() +
  ggplot2::geom_hline(yintercept = row_y, colour = hairline, linewidth = 0.3) +
  ggplot2::geom_rect(
    data = period_df,
    ggplot2::aes(xmin = .data$xmin, xmax = .data$xmax, ymin = .data$y - 0.11, ymax = .data$y + 0.11, colour = .data$key),
    fill = period_fill,
    linewidth = 0.3
  ) +
  ggplot2::geom_segment(
    data = link_df[!link_df$curved & link_df$link_type != "Shared", ],
    ggplot2::aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend, linetype = .data$link_type),
    arrow = link_arrow,
    colour = link_ink,
    linewidth = 0.35,
    key_glyph = draw_key_link
  ) +
  ggplot2::geom_segment(
    data = link_df[!link_df$curved & link_df$link_type == "Shared", ],
    ggplot2::aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend, linetype = .data$link_type),
    colour = link_ink,
    linewidth = 0.45,
    show.legend = FALSE
  ) +
  ggplot2::geom_curve(
    data = link_df[link_df$curved, ],
    ggplot2::aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend, linetype = .data$link_type),
    curvature = 0.15,
    arrow = link_arrow,
    colour = link_ink,
    linewidth = 0.35,
    show.legend = FALSE
  ) +
  ggplot2::geom_text(
    data = link_df,
    ggplot2::aes(x = .data$label_x, y = .data$label_y, label = .data$label, hjust = .data$label_hjust),
    size = 6.5 / ggplot2::.pt,
    lineheight = 0.9,
    colour = link_ink
  ) +
  ggplot2::geom_point(
    data = point_df,
    ggplot2::aes(x = .data$x, y = .data$y),
    shape = 21,
    size = 2.4,
    stroke = 0.4,
    fill = version_fill,
    colour = "#ffffff"
  ) +
  ggplot2::geom_point(
    data = agency_df,
    ggplot2::aes(x = .data$x, y = .data$y, shape = .data$key),
    size = 1.7,
    fill = link_ink,
    colour = link_ink
  ) +
  ggplot2::scale_linetype_manual(
    name = "Link between versions",
    values = link_linetypes,
    labels = c(
      Documented = "Built from the\nearlier version",
      Inferred = "Inferred to be built\nfrom the earlier version",
      Shared = "Same data providers,\nnot built from it"
    )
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
  x_scale("Year") +
  ggplot2::scale_y_continuous(
    name = NULL,
    limits = y_limits,
    breaks = unname(row_y),
    labels = unname(row_labels),
    expand = c(0, 0)
  ) +
  ggplot2::guides(
    linetype = ggplot2::guide_legend(order = 1, keyheight = grid::unit(9, "mm"), override.aes = list(linewidth = 0.45)),
    shape = ggplot2::guide_legend(order = 2),
    colour = ggplot2::guide_legend(order = 3)
  ) +
  ggplot2::labs(tag = "B", title = "Versions of the dataset") +
  base_theme +
  ggplot2::theme(
    legend.direction = "vertical",
    legend.box = "horizontal",
    legend.box.just = "top",
    legend.spacing.x = grid::unit(4, "mm")
  )

# Stack the panels with their plotting areas aligned ----------------------------------

stack_panels <- function(top, bottom, panel_heights) {
  g_top <- ggplot2::ggplotGrob(top)
  g_bottom <- ggplot2::ggplotGrob(bottom)
  if (length(g_top$widths) != length(g_bottom$widths)) {
    stop("The two panels have different layouts and cannot be aligned.", call. = FALSE)
  }
  widths <- grid::unit.pmax(g_top$widths, g_bottom$widths)
  g_top$widths <- widths
  g_bottom$widths <- widths
  panel_row <- function(g) unique(g$layout$t[grepl("^panel", g$layout$name)])
  g_top$heights[panel_row(g_top)] <- grid::unit(panel_heights[1], "null")
  g_bottom$heights[panel_row(g_bottom)] <- grid::unit(panel_heights[2], "null")
  rbind(g_top, g_bottom, size = "first")
}

figure_grob <- stack_panels(plot_practices, plot_versions, panel_heights = c(length(practice_y) + 0.35, 5.1))

# Output ----------------------------------------------------------------------------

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
  grid::grid.newpage()
  grid::grid.draw(figure_grob)
}

dir.create("figures", showWarnings = FALSE, recursive = TRUE)
write_figure(figure_png_path, "png")
write_figure(figure_pdf_path, "pdf")
message("Wrote figure: ", figure_png_path)
message("Wrote figure: ", figure_pdf_path)
