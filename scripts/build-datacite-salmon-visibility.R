#!/usr/bin/env Rscript

options(warn = 1)

required_packages <- c(
  "dplyr",
  "ggplot2",
  "httr2",
  "jsonlite",
  "purrr",
  "readr",
  "scales",
  "stringr",
  "tidyr"
)

missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  stop(
    "Missing required R package(s): ",
    paste(missing_packages, collapse = ", "),
    call. = FALSE
  )
}

args <- commandArgs(trailingOnly = TRUE)
refresh <- "--refresh" %in% args
use_cache <- "--use-cache" %in% args || !refresh

snapshot_path <- file.path("data-raw", "datacite_salmon_visibility_snapshot.rds")
records_path <- file.path("data", "datacite_salmon_visibility_records.csv")
summary_path <- file.path("data", "datacite_salmon_visibility_summary.csv")
filter_audit_path <- file.path("data", "datacite_salmon_visibility_filter_audit.csv")
figure_png_path <- file.path("figures", "fig-datacite-salmon-visibility.png")
figure_pdf_path <- file.path("figures", "fig-datacite-salmon-visibility.pdf")
figure_width_in <- 7
figure_height_in <- 6.2

dir.create("data-raw", showWarnings = FALSE, recursive = TRUE)
dir.create("data", showWarnings = FALSE, recursive = TRUE)
dir.create("figures", showWarnings = FALSE, recursive = TRUE)

`%||%` <- function(x, y) {
  if (is.null(x) || length(x) == 0 || (length(x) == 1 && is.na(x))) {
    y
  } else {
    x
  }
}

first_chr <- function(x, default = NA_character_) {
  if (is.null(x) || length(x) == 0) {
    return(default)
  }
  x <- unlist(x, recursive = TRUE, use.names = FALSE)
  x <- x[!is.na(x) & nzchar(x)]
  if (length(x) == 0) {
    default
  } else {
    as.character(x[[1]])
  }
}

collapse_chr <- function(x) {
  if (is.null(x) || length(x) == 0) {
    return(NA_character_)
  }
  x <- unlist(x, recursive = TRUE, use.names = FALSE)
  x <- stringr::str_squish(as.character(x))
  x <- unique(x[!is.na(x) & nzchar(x)])
  if (length(x) == 0) {
    NA_character_
  } else {
    paste(x, collapse = "; ")
  }
}

clean_text <- function(x) {
  x <- x %||% NA_character_
  x <- stringr::str_squish(as.character(x))
  x[!nzchar(x)] <- NA_character_
  x
}

clean_affiliation_name <- function(x) {
  x <- clean_text(x)
  missing_values <- c("none", "n/a", "na", "not applicable", "unknown")
  x[stringr::str_to_lower(x) %in% missing_values] <- NA_character_
  x_lower <- stringr::str_to_lower(x)
  dplyr::case_when(
    stringr::str_detect(x_lower, "fisheries and oceans canada|department of fisheries and oceans|p.ches et oc.ans canada|peches et oceans canada|\\bdfo\\b") ~
      "Fisheries and Oceans Canada",
    stringr::str_detect(x_lower, "united states geological survey|u\\.s\\. geological survey|u\\.s\\.g\\.s\\.|\\busgs\\b") ~
      "U.S. Geological Survey",
    stringr::str_detect(x_lower, "alaska department of fish(eries)? and game|alaska dept\\.?.*fish|\\badf&g\\b|\\badfg\\b") ~
      "Alaska Department of Fish and Game",
    stringr::str_detect(x_lower, "national oceanic and atmospheric administration|\\bnoaa\\b") ~
      "NOAA",
    stringr::str_detect(x_lower, "university of british columbia|\\bubc\\b") ~
      "University of British Columbia",
    stringr::str_detect(x_lower, "national cent(er|re) for ecological analysis and synthesis|\\bnceas\\b") ~
      "National Center for Ecological Analysis and Synthesis",
    stringr::str_detect(x_lower, "norwegian institute for nature research|\\bnina\\b") ~
      "Norwegian Institute for Nature Research",
    stringr::str_detect(x_lower, "norwegian university of life sciences|\\bnmbu\\b") ~
      "Norwegian University of Life Sciences",
    TRUE ~ x
  )
}

clean_publisher_name <- function(x) {
  x <- clean_text(x)
  x_lower <- stringr::str_to_lower(x)
  dplyr::case_when(
    x_lower %in% c("figshare", "figshare academic research system") ~ "Figshare",
    x_lower %in% c("zenodo", "cern.zenodo") ~ "Zenodo",
    x_lower %in% c("dryad", "dryad digital repository", "dryad data platform") ~ "Dryad",
    x_lower %in% c("u.s. geological survey", "united states geological survey") ~ "U.S. Geological Survey",
    TRUE ~ x
  )
}

choose_publishing_venue <- function(publisher, client_name) {
  publisher <- clean_publisher_name(publisher)
  client_name <- clean_publisher_name(client_name)
  client_lower <- stringr::str_to_lower(client_name)

  dplyr::case_when(
    client_lower %in% c("uc santa barbara", "usgs doi tool production environment") &
      !is.na(publisher) ~ publisher,
    !is.na(client_name) ~ client_name,
    !is.na(publisher) ~ publisher,
    TRUE ~ "No publishing venue in DOI metadata"
  )
}

year_from_datacite_date <- function(x) {
  x <- clean_text(x)
  suppressWarnings(as.integer(substr(x, 1, 4)))
}

first_nonmissing <- function(x, default = NA) {
  x <- x[!is.na(x)]
  if (length(x) == 0) {
    default
  } else {
    x[[1]]
  }
}

query_terms <- c(
  "salmon",
  "sockeye",
  "coho",
  "chinook",
  "chum",
  "Oncorhynchus"
)

user_agent <- paste0(
  "sdm-paper DataCite salmon visibility audit; ",
  "https://github.com/Br-Johnson/sdm-paper; ",
  "mailto:brett.johnson@dfo-mpo.gc.ca"
)

with_datacite_retry <- function(request) {
  request |>
    httr2::req_retry(
      max_tries = 8,
      retry_on_failure = TRUE,
      is_transient = function(response) {
        httr2::resp_status(response) %in% c(429, 500, 502, 503, 504)
      }
    )
}

fetch_datacite_query <- function(term, page_size = 1000L) {
  message("Fetching DataCite Dataset records for query: ", term)

  request_url <- httr2::request("https://api.datacite.org/dois") |>
    httr2::req_url_query(
      query = term,
      `resource-type-id` = "dataset",
      `page[size]` = page_size,
      `page[cursor]` = "1",
      include = "client",
      affiliation = "true",
      `disable-facets` = "true"
    ) |>
    httr2::req_user_agent(user_agent) |>
    with_datacite_retry() |>
    httr2::req_timeout(seconds = 120)

  records <- list()
  clients <- list()
  next_url <- request_url
  pages_fetched <- 0L
  api_total <- NA_integer_

  repeat {
    response <- httr2::req_perform(next_url)
    body <- httr2::resp_body_json(response, simplifyVector = FALSE)
    pages_fetched <- pages_fetched + 1L
    api_total <- as.integer(body$meta$total %||% api_total)

    if (length(body$included %||% list()) > 0) {
      for (included in body$included) {
        if (identical(included$type, "clients")) {
          clients[[included$id]] <- list(
            id = included$id,
            name = first_chr(included$attributes$name, included$id),
            symbol = first_chr(included$attributes$symbol, NA_character_)
          )
        }
      }
    }

    page_records <- body$data %||% list()
    if (length(page_records) > 0) {
      page_records <- lapply(page_records, function(record) {
        record$source_query <- term
        record
      })
      records <- c(records, page_records)
    }

    next_link <- body$links$`next` %||% NA_character_
    if (is.na(next_link) || !nzchar(next_link)) {
      break
    }

    next_url <- httr2::request(next_link) |>
      httr2::req_url_query(include = "client") |>
      httr2::req_user_agent(user_agent) |>
      with_datacite_retry() |>
      httr2::req_timeout(seconds = 120)
  }

  list(
    records = records,
    clients = clients,
    query_report = tibble::tibble(
      query = term,
      api_total = api_total,
      pages_fetched = pages_fetched,
      records_fetched = length(records),
      pagination = "cursor"
    )
  )
}

fetch_datacite_snapshot <- function() {
  retrieved_at <- format(Sys.time(), "%Y-%m-%dT%H:%M:%S%z")
  results <- purrr::map(query_terms, fetch_datacite_query)

  list(
    retrieved_at = retrieved_at,
    query_terms = query_terms,
    records = purrr::flatten(purrr::map(results, "records")),
    clients = purrr::compact(purrr::flatten(purrr::map(results, "clients"))),
    query_report = dplyr::bind_rows(purrr::map(results, "query_report"))
  )
}

extract_people_affiliations <- function(people) {
  if (is.null(people) || length(people) == 0) {
    return(tibble::tibble(affiliation_name = character(), affiliation_identifier = character()))
  }

  affiliation_names <- character()
  affiliation_identifiers <- character()

  for (person in people) {
    affiliation <- person$affiliation %||% list()
    if (length(affiliation) == 0) {
      next
    }

    for (affil in affiliation) {
      if (is.character(affil)) {
        affiliation_name <- clean_affiliation_name(affil)
        affiliation_identifier <- NA_character_
      } else {
        affiliation_name <- clean_affiliation_name(affil$name %||% affil$affiliationIdentifier %||% NA_character_)
        affiliation_identifier <- clean_text(affil$affiliationIdentifier %||% NA_character_)
      }

      if (!is.na(affiliation_name) && nzchar(affiliation_name)) {
        affiliation_names <- c(affiliation_names, affiliation_name)
        affiliation_identifiers <- c(affiliation_identifiers, affiliation_identifier)
      }
    }
  }

  if (length(affiliation_names) == 0) {
    return(tibble::tibble(affiliation_name = character(), affiliation_identifier = character()))
  }

  tibble::tibble(
    affiliation_name = affiliation_names,
    affiliation_identifier = affiliation_identifiers
  ) |>
    dplyr::filter(!is.na(.data$affiliation_name), nzchar(.data$affiliation_name)) |>
    dplyr::distinct()
}

extract_name_identifiers <- function(people) {
  if (is.null(people) || length(people) == 0) {
    return(character())
  }

  identifiers <- character()
  for (person in people) {
    name_identifiers <- person$nameIdentifiers %||% list()
    if (length(name_identifiers) == 0) {
      next
    }

    for (identifier in name_identifiers) {
      if (is.character(identifier)) {
        value <- identifier[[1]]
      } else {
        value <- identifier$nameIdentifier %||% NA_character_
      }
      value <- clean_text(value)
      if (!is.na(value) && nzchar(value)) {
        identifiers <- c(identifiers, value)
      }
    }
  }

  unique(identifiers)
}

record_to_row <- function(record, client_lookup, retrieved_at) {
  attributes <- record$attributes %||% list()
  relationships <- record$relationships %||% list()
  client_id <- relationships$client$data$id %||% NA_character_
  client <- if (!is.na(client_id) && nzchar(client_id) && client_id %in% names(client_lookup)) {
    client_lookup[[client_id]]
  } else {
    list()
  }
  doi <- clean_text(attributes$doi %||% record$id %||% NA_character_)

  titles <- attributes$titles %||% list()
  title <- purrr::map_chr(titles, function(item) item$title %||% NA_character_) |>
    collapse_chr()

  descriptions <- attributes$descriptions %||% list()
  description <- purrr::map_chr(descriptions, function(item) item$description %||% NA_character_) |>
    collapse_chr()

  subjects <- attributes$subjects %||% list()
  subject <- purrr::map_chr(subjects, function(item) item$subject %||% NA_character_) |>
    collapse_chr()

  rights_list <- attributes$rightsList %||% list()
  rights <- purrr::map_chr(rights_list, function(item) {
    item$rightsIdentifier %||% item$rights %||% item$rightsUri %||% NA_character_
  }) |>
    collapse_chr()

  creators <- attributes$creators %||% list()
  contributors <- attributes$contributors %||% list()
  creator_affiliations <- extract_people_affiliations(creators)
  contributor_affiliations <- extract_people_affiliations(contributors)
  people <- c(creators, contributors)
  affiliations <- dplyr::bind_rows(creator_affiliations, contributor_affiliations) |>
    dplyr::distinct()
  name_identifiers <- extract_name_identifiers(people)
  # The DOI that this record is a version of (for example a Zenodo version DOI
  # pointing to its concept DOI), used to count each dataset once.
  related <- attributes$relatedIdentifiers %||% list()
  version_of_doi <- purrr::map_chr(related, function(item) {
    if (identical(item$relationType %||% "", "IsVersionOf") &&
      identical(stringr::str_to_upper(item$relatedIdentifierType %||% ""), "DOI")) {
      item$relatedIdentifier %||% NA_character_
    } else {
      NA_character_
    }
  }) |>
    collapse_chr()
  version_of_doi <- stringr::str_remove(stringr::str_to_lower(first_chr(stringr::str_split(version_of_doi %||% NA_character_, ";\\s*"))), "^https?://(dx\\.)?doi\\.org/")
  rights_value <- clean_text(rights)
  registered <- clean_text(attributes$registered %||% NA_character_)
  created <- clean_text(attributes$created %||% NA_character_)
  published <- clean_text(attributes$published %||% NA_character_)
  registered_year <- year_from_datacite_date(registered %||% created)
  affiliation_identifier_text <- paste(
    affiliations$affiliation_identifier,
    name_identifiers,
    collapse = " "
  )

  tibble::tibble(
    doi = doi,
    doi_lower = stringr::str_to_lower(doi),
    title = clean_text(title),
    publication_year = suppressWarnings(as.integer(attributes$publicationYear %||% NA_integer_)),
    registered = registered,
    created = created,
    published = published,
    registered_year = registered_year,
    publisher = clean_text(attributes$publisher %||% NA_character_),
    client_id = clean_text(client_id),
    client_name = clean_text(client$name %||% NA_character_),
    state = clean_text(attributes$state %||% NA_character_),
    is_active = isTRUE(attributes$isActive),
    version = clean_text(attributes$version %||% NA_character_),
    version_count = suppressWarnings(as.integer(attributes$versionCount %||% NA_integer_)),
    version_of_count = suppressWarnings(as.integer(attributes$versionOfCount %||% NA_integer_)),
    version_of_doi = clean_text(version_of_doi),
    resource_type_general = clean_text(attributes$types$resourceTypeGeneral %||% NA_character_),
    resource_type = clean_text(attributes$types$resourceType %||% NA_character_),
    url = clean_text(attributes$url %||% NA_character_),
    rights = rights_value,
    has_license = !is.na(rights_value),
    creator_affiliation_names = collapse_chr(creator_affiliations$affiliation_name),
    contributor_affiliation_names = collapse_chr(contributor_affiliations$affiliation_name),
    affiliation_names = collapse_chr(affiliations$affiliation_name),
    affiliation_identifiers = collapse_chr(affiliations$affiliation_identifier),
    name_identifiers = collapse_chr(name_identifiers),
    has_affiliation_ror = stringr::str_detect(affiliation_identifier_text, stringr::regex("ror\\.org|\\bROR\\b", ignore_case = TRUE)),
    subjects = clean_text(subject),
    descriptions = clean_text(description),
    source_query = clean_text(record$source_query %||% NA_character_),
    retrieved_at = retrieved_at
  )
}

normalize_records <- function(snapshot) {
  client_lookup <- snapshot$clients %||% list()

  raw_records <- purrr::map_dfr(
    snapshot$records,
    record_to_row,
    client_lookup = client_lookup,
    retrieved_at = snapshot$retrieved_at
  ) |>
    dplyr::filter(!is.na(.data$doi_lower), nzchar(.data$doi_lower))

  raw_records |>
    dplyr::group_by(.data$doi_lower) |>
    dplyr::summarise(
      doi = first_nonmissing(.data$doi, NA_character_),
      title = first_nonmissing(.data$title, NA_character_),
      publication_year = first_nonmissing(.data$publication_year, NA_integer_),
      registered = first_nonmissing(.data$registered, NA_character_),
      created = first_nonmissing(.data$created, NA_character_),
      published = first_nonmissing(.data$published, NA_character_),
      registered_year = first_nonmissing(.data$registered_year, NA_integer_),
      publisher = first_nonmissing(.data$publisher, NA_character_),
      client_id = first_nonmissing(.data$client_id, NA_character_),
      client_name = first_nonmissing(.data$client_name, NA_character_),
      state = first_nonmissing(.data$state, NA_character_),
      is_active = any(.data$is_active, na.rm = TRUE),
      version = first_nonmissing(.data$version, NA_character_),
      version_count = first_nonmissing(.data$version_count, NA_integer_),
      version_of_count = first_nonmissing(.data$version_of_count, NA_integer_),
      version_of_doi = first_nonmissing(.data$version_of_doi, NA_character_),
      resource_type_general = first_nonmissing(.data$resource_type_general, NA_character_),
      resource_type = first_nonmissing(.data$resource_type, NA_character_),
      url = first_nonmissing(.data$url, NA_character_),
      rights = first_nonmissing(.data$rights, NA_character_),
      has_license = any(.data$has_license, na.rm = TRUE),
      creator_affiliation_names = collapse_chr(.data$creator_affiliation_names),
      contributor_affiliation_names = collapse_chr(.data$contributor_affiliation_names),
      affiliation_names = collapse_chr(.data$affiliation_names),
      affiliation_identifiers = collapse_chr(.data$affiliation_identifiers),
      has_affiliation_ror = any(.data$has_affiliation_ror, na.rm = TRUE),
      subjects = collapse_chr(.data$subjects),
      descriptions = collapse_chr(.data$descriptions),
      source_query = paste(stringr::str_sort(unique(.data$source_query), locale = "en"), collapse = "; "),
      matched_query_terms = paste(stringr::str_sort(unique(.data$source_query), locale = "en"), collapse = "; "),
      retrieved_at = dplyr::first(.data$retrieved_at),
      .groups = "drop"
    )
}

collapse_flags <- function(...) {
  flags <- c(...)
  flags <- flags[!is.na(flags) & nzchar(flags)]
  if (length(flags) == 0) {
    NA_character_
  } else {
    paste(flags, collapse = "; ")
  }
}

annotate_salmon_relevance <- function(records, snapshot_year) {
  specific_salmon_pattern <- paste(
    "\\bsalmonid(s)?\\b",
    "\\bsalmonidae\\b",
    "\\bsockeye\\b",
    "\\bcoho salmon\\b",
    "\\bchinook salmon\\b",
    "\\bchum salmon\\b",
    "\\bpink salmon\\b",
    "\\bpacific salmon\\b",
    "\\batlantic salmon\\b",
    "\\boncorhynchus\\s+(nerka|kisutch|tshawytscha|keta|gorbuscha|masou)\\b",
    "\\bsalmo salar\\b",
    sep = "|"
  )

  ambiguous_salmon_pattern <- paste(
    "\\bsalmon\\b",
    "\\bcoho\\b",
    "\\bchinook\\b",
    "\\bchum\\b",
    sep = "|"
  )

  salmon_context_pattern <- paste(
    "\\bfish\\b",
    "\\bfisher(y|ies|man|men)\\b",
    "\\baquaculture\\b",
    "\\bfarming\\b",
    "\\bsea lice\\b",
    "\\bescapement\\b",
    "\\bspawning\\b",
    "\\bspawn(er|ers|ing)?\\b",
    "\\bsmolt(s)?\\b",
    "\\bfry\\b",
    "\\bparr\\b",
    "\\bredd(s)?\\b",
    "\\begg(s)?\\b",
    "\\bjuvenile\\b",
    "\\badult\\b",
    "\\bgenetic\\b",
    "\\bgenomic\\b",
    "\\btranscriptom(e|ic|ics)?\\b",
    "\\bedna\\b",
    "\\benvironmental dna\\b",
    "\\botolith(s)?\\b",
    "\\bhabitat\\b",
    "\\bmarine\\b",
    "\\bfreshwater\\b",
    "\\bestuar(y|ine)\\b",
    "\\bwatershed\\b",
    "\\briver\\b",
    "\\bstream\\b",
    "\\bpopulation\\b",
    "\\babundance\\b",
    "\\btagging\\b",
    "\\btelemetry\\b",
    "\\bcatch\\b",
    "\\bharvest\\b",
    "\\bhatchery\\b",
    "\\bstock(s)?\\b",
    "\\breturn(s)?\\b",
    "\\brun(s)?\\b",
    "\\bmigration\\b",
    "\\bsurvival\\b",
    "\\bmortality\\b",
    "\\bgrowth\\b",
    "\\brecruitment\\b",
    "\\brefugia\\b",
    sep = "|"
  )

  false_positive_pattern <- paste(
    "\\bsalmonella\\b",
    "\\bsalmonellosis\\b",
    "\\bsmoked salmon\\b",
    "\\bsalmon fillet(s)?\\b",
    "\\bcanned salmon\\b",
    "\\bsalmon meat\\b",
    "\\bsalmon oil\\b",
    "\\bready-to-eat salmon\\b",
    "\\bsalmon pate\\b",
    sep = "|"
  )

  archive_pattern <- paste(
    "\\bfolklore\\b",
    "\\bfolk poetry\\b",
    "\\bliterary\\b",
    "\\btranslation\\b",
    "\\bricardo men.ndez salm.n\\b",
    "\\bportrait\\b",
    "\\bphotograph\\b",
    "\\bdigital image\\b",
    "\\bview of\\b",
    "\\bviews\\b",
    sep = "|"
  )

  crystal_or_molecular_pattern <- paste(
    "\\bcrystal structure\\b",
    "\\bexperimental 3d coordinates\\b",
    "\\bspace group\\b",
    "\\bnmr\\b",
    "\\bcalcitonin\\b",
    "\\bpeptide\\b",
    sep = "|"
  )

  food_product_pattern <- paste(
    "\\bfood safety\\b",
    "\\bauthentication\\b",
    "\\bcertification\\b",
    "\\bseafood reference material\\b",
    "\\btraceability\\b",
    sep = "|"
  )

  records |>
    dplyr::mutate(
      description_for_filter = stringr::str_trunc(.data$descriptions, width = 1200),
      content_text = stringr::str_to_lower(paste(
        .data$title,
        .data$subjects,
        .data$description_for_filter,
        sep = " "
      )),
      relevance_text = stringr::str_to_lower(paste(
        .data$title,
        .data$subjects,
        .data$description_for_filter,
        .data$doi,
        .data$url,
        .data$resource_type,
        .data$publisher,
        sep = " "
      )),
      has_specific_salmon_signal = stringr::str_detect(
        .data$content_text,
        stringr::regex(specific_salmon_pattern, ignore_case = TRUE)
      ),
      has_ambiguous_salmon_signal = stringr::str_detect(
        .data$content_text,
        stringr::regex(ambiguous_salmon_pattern, ignore_case = TRUE)
      ),
      has_salmon_context = stringr::str_detect(
        .data$content_text,
        stringr::regex(salmon_context_pattern, ignore_case = TRUE)
      ),
      positive_salmon_signal = .data$has_specific_salmon_signal |
        (.data$has_ambiguous_salmon_signal & .data$has_salmon_context),
      is_false_positive_text = stringr::str_detect(
        .data$relevance_text,
        stringr::regex(false_positive_pattern, ignore_case = TRUE)
      ),
      is_gbif_occurrence_download = stringr::str_to_lower(.data$publisher) == "the global biodiversity information facility" &
        stringr::str_to_lower(.data$title) == "occurrence download",
      is_place_only = stringr::str_detect(.data$relevance_text, stringr::regex("\\bsalmon river\\b", ignore_case = TRUE)) &
        !.data$has_salmon_context,
      is_trout_only = stringr::str_detect(
        .data$content_text,
        stringr::regex("\\brainbow trout\\b|\\bcutthroat trout\\b|\\bsteelhead\\b|\\btruchas\\b|\\boncorhynchus mykiss\\b|\\boncorhynchus clarkii\\b", ignore_case = TRUE)
      ) &
        !stringr::str_detect(
          .data$content_text,
          stringr::regex("\\bsalmon\\b|\\bsockeye\\b|\\bcoho salmon\\b|\\bchinook salmon\\b|\\bchum salmon\\b|\\bpink salmon\\b|\\bpacific salmon\\b|\\batlantic salmon\\b|\\boncorhynchus\\s+(nerka|kisutch|tshawytscha|keta|gorbuscha|masou)\\b|\\bsalmo salar\\b", ignore_case = TRUE)
        ),
      is_archive_or_humanities = stringr::str_detect(
        .data$relevance_text,
        stringr::regex(archive_pattern, ignore_case = TRUE)
      ) |
        stringr::str_detect(
          stringr::str_to_lower(.data$publisher),
          stringr::regex("folklore|digital library|digital collections|bodleian", ignore_case = TRUE)
        ),
      is_crystal_or_molecular = stringr::str_detect(
        .data$relevance_text,
        stringr::regex(crystal_or_molecular_pattern, ignore_case = TRUE)
      ) |
        stringr::str_to_lower(.data$publisher) == "cambridge crystallographic data centre",
      is_space_physics_coho = stringr::str_detect(
        .data$relevance_text,
        stringr::regex("combined heliospheric observations|space physics|\\bcoho web\\b", ignore_case = TRUE)
      ),
      is_taxonomic_author_salmon = stringr::str_detect(
        .data$relevance_text,
        stringr::regex("\\bsalmon,\\s*\\d{4}\\b|\\b[a-z]\\.\\s*[a-z]\\.\\s*salmon\\b|\\bc\\.\\s*e\\.\\s*salmon\\b|\\be\\.\\s*s\\.\\s*salmon\\b", ignore_case = TRUE)
      ),
      is_vessel_chum = stringr::str_detect(
        .data$relevance_text,
        stringr::regex("\\brv chum\\b|\\br/v chum\\b", ignore_case = TRUE)
      ),
      is_food_product_only = stringr::str_detect(
        .data$relevance_text,
        stringr::regex(food_product_pattern, ignore_case = TRUE)
      ) & !stringr::str_detect(
        .data$relevance_text,
        stringr::regex("population|habitat|escapement|spawning|smolt|telemetry|hatchery|watershed|fisher(y|ies)|aquaculture|sea lice", ignore_case = TRUE)
      ),
      has_valid_publication_year = !is.na(.data$publication_year) &
        .data$publication_year >= 1800 &
        .data$publication_year <= snapshot_year + 1L,
      has_valid_registered_year = !is.na(.data$registered_year) &
        .data$registered_year >= 1990 &
        .data$registered_year <= snapshot_year,
      risk_flags = purrr::pmap_chr(
        list(
          .data$is_false_positive_text,
          .data$is_gbif_occurrence_download,
          .data$is_place_only,
          .data$is_archive_or_humanities,
          .data$is_crystal_or_molecular,
          .data$is_space_physics_coho,
          .data$is_taxonomic_author_salmon,
          .data$is_vessel_chum,
          .data$is_trout_only,
          .data$is_food_product_only
        ),
        function(false_positive_text, gbif_download, place_only, archive_or_humanities,
                 crystal_or_molecular, space_physics_coho, taxonomic_author_salmon,
                 vessel_chum, trout_only, food_product_only) {
          collapse_flags(
            if (isTRUE(false_positive_text)) "known false-positive text",
            if (isTRUE(gbif_download)) "GBIF occurrence download",
            if (isTRUE(place_only)) "place-name-only match",
            if (isTRUE(archive_or_humanities)) "archive or humanities record",
            if (isTRUE(crystal_or_molecular)) "crystal, peptide, or molecular structure record",
            if (isTRUE(space_physics_coho)) "COHO space-physics acronym",
            if (isTRUE(taxonomic_author_salmon)) "Salmon as taxonomic-author surname",
            if (isTRUE(vessel_chum)) "Chum as vessel name",
            if (isTRUE(trout_only)) "trout-only record",
            if (isTRUE(food_product_only)) "food-product-only record"
          )
        }
      ),
      exclude_reason = purrr::pmap_chr(
        list(
          .data$positive_salmon_signal,
          .data$has_valid_publication_year,
          .data$has_valid_registered_year,
          .data$risk_flags
        ),
        function(positive_salmon_signal, has_valid_publication_year,
                 has_valid_registered_year, risk_flags) {
          collapse_flags(
            if (!isTRUE(positive_salmon_signal)) "no positive salmon-data signal",
            if (!isTRUE(has_valid_publication_year)) "missing or implausible publication year",
            if (!isTRUE(has_valid_registered_year)) "missing or implausible registration year",
            risk_flags
          )
        }
      ),
      keep_record = is.na(.data$exclude_reason),
      match_basis = dplyr::case_when(
        .data$has_specific_salmon_signal ~ "specific salmon taxon/common name",
        .data$has_ambiguous_salmon_signal & .data$has_salmon_context ~
          "ambiguous salmon term with fisheries/ecology context",
        TRUE ~ NA_character_
      ),
      description_snippet = stringr::str_trunc(.data$descriptions, width = 180),
      doi_family = stringr::str_replace(.data$doi_lower, "\\.v\\d+$", ""),
      # One id per dataset: the DOI a version record points to with IsVersionOf
      # (Zenodo, Mendeley Data and others), or the DOI without a ".vN" suffix
      # (Figshare and others).
      dataset_id = stringr::str_replace(
        dplyr::coalesce(.data$version_of_doi, .data$doi_lower),
        "\\.v\\d+$",
        ""
      ),
      is_versioned_record = stringr::str_detect(.data$doi_lower, "\\.v\\d+$") |
        dplyr::coalesce(.data$version_count, 0L) > 0L |
        dplyr::coalesce(.data$version_of_count, 0L) > 0L
    )
}

filter_relevant_salmon_records <- function(records) {
  records |>
    dplyr::filter(.data$keep_record) |>
    dplyr::select(-dplyr::all_of(c("content_text", "relevance_text")))
}

validate_records <- function(records, snapshot_year) {
  if (nrow(records) == 0) {
    stop("No records remained after filtering.", call. = FALSE)
  }

  if (anyDuplicated(records$doi_lower) > 0) {
    stop("Duplicate DOI values remain after normalization.", call. = FALSE)
  }

  non_dataset <- records |>
    dplyr::filter(stringr::str_to_lower(.data$resource_type_general) != "dataset")
  if (nrow(non_dataset) > 0) {
    stop("Found records whose resource_type_general is not Dataset.", call. = FALSE)
  }

  non_findable <- records |>
    dplyr::filter(!is.na(.data$state), stringr::str_to_lower(.data$state) != "findable")
  if (nrow(non_findable) > 0) {
    stop("Found records whose DataCite state is not Findable.", call. = FALSE)
  }

  inactive <- records |>
    dplyr::filter(!.data$is_active)
  if (nrow(inactive) > 0) {
    stop("Found inactive DOI records.", call. = FALSE)
  }

  invalid_years <- records |>
    dplyr::filter(
      is.na(.data$publication_year) |
        .data$publication_year < 1800 |
        .data$publication_year > snapshot_year + 1L |
        is.na(.data$registered_year) |
        .data$registered_year < 1990 |
        .data$registered_year > snapshot_year
    )
  if (nrow(invalid_years) > 0) {
    stop("Found records with missing or implausible publication or registration years.", call. = FALSE)
  }

  if (any(stringr::str_detect(
    stringr::str_to_lower(paste(records$title, records$subjects, records$descriptions)),
    "\\bsalmonella\\b"
  ))) {
    stop("A salmonella false positive remained after filtering.", call. = FALSE)
  }

  gbif_occurrence_downloads <- records |>
    dplyr::filter(
      stringr::str_to_lower(.data$publisher) == "the global biodiversity information facility",
      stringr::str_to_lower(.data$title) == "occurrence download"
    )
  if (nrow(gbif_occurrence_downloads) > 0) {
    stop("GBIF occurrence-download DOI records remained after filtering.", call. = FALSE)
  }

  risky_records <- records |>
    dplyr::filter(!is.na(.data$risk_flags))
  if (nrow(risky_records) > 0) {
    stop("Known false-positive risk flags remained after filtering.", call. = FALSE)
  }

  invisible(records)
}

metadata_fields <- c("Rights or license statement", "Institution named", "Institution ROR ID")

# Count datasets, not DOI records: the versions of a dataset (dataset_id) are
# counted once, with the metadata of its most recently registered record.
collapse_to_datasets <- function(records) {
  records |>
    dplyr::mutate(label = choose_publishing_venue(.data$publisher, .data$client_name)) |>
    dplyr::group_by(.data$dataset_id) |>
    dplyr::mutate(
      dataset_records = dplyr::n(),
      first_registered_year = min(.data$registered_year, na.rm = TRUE)
    ) |>
    dplyr::arrange(dplyr::desc(.data$registered), .data$doi_lower, .by_group = TRUE) |>
    dplyr::slice_head(n = 1) |>
    dplyr::ungroup()
}

build_summaries <- function(records, top_n = 10L) {
  datasets <- collapse_to_datasets(records)

  totals <- tibble::tibble(
    summary_type = "totals",
    label = c(
      "DOI records",
      "Datasets",
      "Datasets naming no creator institution",
      "Datasets in the top venues",
      "Top-venue datasets with no rights or license statement",
      "Of those, in KNB or EDI",
      "Top-venue datasets with an institution ROR ID"
    ),
    count = NA_integer_
  )

  publisher_summary <- datasets |>
    dplyr::count(.data$label, name = "count") |>
    dplyr::arrange(dplyr::desc(.data$count), .data$label) |>
    dplyr::slice_head(n = top_n) |>
    dplyr::mutate(summary_type = "publisher", year = NA_integer_, cumulative_records = NA_integer_)

  top_datasets <- datasets |>
    dplyr::filter(.data$label %in% publisher_summary$label)
  no_license <- top_datasets |>
    dplyr::filter(!.data$has_license)
  totals$count <- c(
    nrow(records),
    nrow(datasets),
    sum(is.na(datasets$creator_affiliation_names)),
    nrow(top_datasets),
    nrow(no_license),
    sum(no_license$label %in% c("KNB Data Repository", "Environmental Data Initiative")),
    sum(top_datasets$has_affiliation_ror)
  )

  # For each top venue, the datasets whose DataCite metadata carry each field.
  # Institution fields count creators and contributors.
  venue_metadata_summary <- top_datasets |>
    dplyr::group_by(.data$label) |>
    dplyr::summarise(
      venue_records = dplyr::n(),
      `Rights or license statement` = sum(.data$has_license),
      `Institution named` = sum(!is.na(.data$affiliation_names)),
      `Institution ROR ID` = sum(.data$has_affiliation_ror),
      .groups = "drop"
    ) |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(metadata_fields),
      names_to = "field",
      values_to = "count"
    ) |>
    dplyr::mutate(summary_type = "venue_metadata")

  affiliation_summary <- datasets |>
    dplyr::filter(!is.na(.data$creator_affiliation_names)) |>
    tidyr::separate_rows("creator_affiliation_names", sep = ";\\s*") |>
    dplyr::mutate(label = clean_affiliation_name(.data$creator_affiliation_names)) |>
    dplyr::filter(!is.na(.data$label)) |>
    dplyr::distinct(.data$dataset_id, .data$label) |>
    dplyr::count(.data$label, name = "count") |>
    dplyr::arrange(dplyr::desc(.data$count), .data$label) |>
    dplyr::slice_head(n = top_n) |>
    dplyr::mutate(summary_type = "affiliation", year = NA_integer_, cumulative_records = NA_integer_)

  year_summary <- datasets |>
    dplyr::count(.data$first_registered_year, name = "count") |>
    dplyr::arrange(.data$first_registered_year) |>
    dplyr::mutate(
      cumulative_records = cumsum(.data$count),
      label = as.character(.data$first_registered_year),
      summary_type = "registration_year",
      year = .data$first_registered_year
    )

  dplyr::bind_rows(
    totals,
    publisher_summary |>
      dplyr::select(dplyr::all_of(c("summary_type", "label", "count", "year", "cumulative_records"))),
    affiliation_summary |>
      dplyr::select(dplyr::all_of(c("summary_type", "label", "count", "year", "cumulative_records"))),
    year_summary |>
      dplyr::select(dplyr::all_of(c("summary_type", "label", "count", "year", "cumulative_records"))),
    venue_metadata_summary |>
      dplyr::select(dplyr::all_of(c("summary_type", "label", "count", "field", "venue_records")))
  )
}

make_plot_label <- function(x, width = 24) {
  stringr::str_wrap(x, width = width)
}

build_plots <- function(summary_data) {
  publisher_data <- summary_data |>
    dplyr::filter(.data$summary_type == "publisher") |>
    dplyr::mutate(label = make_plot_label(.data$label))

  affiliation_data <- summary_data |>
    dplyr::filter(.data$summary_type == "affiliation") |>
    dplyr::mutate(label = make_plot_label(.data$label, width = 32))

  # Venues in panel A's order, largest at the top.
  venue_order <- publisher_data$label[order(publisher_data$count)]
  metadata_data <- summary_data |>
    dplyr::filter(.data$summary_type == "venue_metadata") |>
    dplyr::mutate(
      label = factor(make_plot_label(.data$label), levels = venue_order),
      field = factor(.data$field, levels = metadata_fields),
      share = .data$count / .data$venue_records,
      share_label = scales::label_percent(accuracy = 1)(.data$share)
    )

  bar_fill <- "#377EB8"
  track_fill <- "#E7E7E7"
  text_ink <- "#191919"

  total_of <- function(label) {
    summary_data$count[summary_data$summary_type == "totals" & summary_data$label == label]
  }
  n_datasets <- total_of("Datasets")
  n_no_institution <- total_of("Datasets naming no creator institution")

  # Sized for a 7-inch page width: no text below 6.5 pt, bold only for panel letters.
  base_theme <- ggplot2::theme_minimal(base_size = 8) +
    ggplot2::theme(
      plot.title = ggplot2::element_text(size = 8, colour = text_ink, margin = ggplot2::margin(b = 2)),
      plot.subtitle = ggplot2::element_text(size = 7, colour = "#4d4d4d", margin = ggplot2::margin(b = 3)),
      plot.title.position = "plot",
      plot.tag = ggplot2::element_text(face = "bold", size = 10),
      plot.tag.position = "topleft",
      axis.title = ggplot2::element_text(size = 7, colour = "#4d4d4d"),
      axis.text = ggplot2::element_text(size = 7, colour = text_ink, lineheight = 0.9),
      axis.text.x = ggplot2::element_text(size = 6.5, colour = "#4d4d4d"),
      panel.grid.major.y = ggplot2::element_blank(),
      panel.grid.minor = ggplot2::element_blank(),
      plot.margin = ggplot2::margin(4, 6, 4, 4)
    )

  p_publisher <- ggplot2::ggplot(
    publisher_data,
    ggplot2::aes(x = stats::reorder(.data$label, .data$count), y = .data$count)
  ) +
    ggplot2::geom_col(fill = bar_fill, width = 0.72) +
    ggplot2::coord_flip() +
    ggplot2::labs(
      tag = "A",
      title = "Publishing venue",
      x = NULL,
      y = "Datasets"
    ) +
    base_theme

  p_affiliation <- ggplot2::ggplot(
    affiliation_data,
    ggplot2::aes(x = stats::reorder(.data$label, .data$count), y = .data$count)
  ) +
    ggplot2::geom_col(fill = bar_fill, width = 0.72) +
    ggplot2::coord_flip() +
    ggplot2::labs(
      tag = "B",
      title = "Creator institution",
      subtitle = paste0(
        scales::label_comma()(n_no_institution), " of ", scales::label_comma()(n_datasets),
        " datasets (", scales::label_percent(accuracy = 1)(n_no_institution / n_datasets),
        ") name none"
      ),
      x = NULL,
      y = "Datasets naming the institution"
    ) +
    base_theme

  # Each bar sits on a track that runs to 100%; the value is printed after the track.
  p_metadata <- ggplot2::ggplot(metadata_data, ggplot2::aes(y = .data$label)) +
    ggplot2::geom_col(ggplot2::aes(x = 1), fill = track_fill, width = 0.72) +
    ggplot2::geom_col(ggplot2::aes(x = .data$share), fill = bar_fill, width = 0.72) +
    ggplot2::geom_text(
      ggplot2::aes(x = 1.04, label = .data$share_label),
      hjust = 0,
      size = 6.5 / ggplot2::.pt,
      colour = text_ink
    ) +
    ggplot2::facet_wrap(ggplot2::vars(.data$field), nrow = 1) +
    ggplot2::scale_x_continuous(
      limits = c(0, 1.3),
      breaks = c(0, 0.5, 1),
      labels = scales::label_percent(),
      expand = c(0, 0)
    ) +
    ggplot2::labs(
      tag = "C",
      title = "Metadata fields in each venue's DataCite records",
      x = "Share of the venue's datasets",
      y = NULL
    ) +
    base_theme +
    ggplot2::theme(
      strip.text = ggplot2::element_text(size = 7, hjust = 0, colour = text_ink),
      panel.spacing.x = grid::unit(10, "pt")
    )

  list(
    publisher = p_publisher,
    affiliation = p_affiliation,
    metadata = p_metadata
  )
}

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

write_combined_figure <- function(plots, path, device = c("png", "pdf")) {
  device <- match.arg(device)

  if (identical(device, "png")) {
    if (requireNamespace("ragg", quietly = TRUE)) {
      ragg::agg_png(path, width = figure_width_in, height = figure_height_in, units = "in", res = 600)
    } else {
      grDevices::png(path, width = figure_width_in, height = figure_height_in, units = "in", res = 600)
    }
  } else {
    open_pdf_device(path, width = figure_width_in, height = figure_height_in)
  }

  on.exit(grDevices::dev.off(), add = TRUE)

  grid::grid.newpage()
  grid::pushViewport(grid::viewport(
    layout = grid::grid.layout(
      nrow = 2,
      ncol = 2,
      heights = grid::unit(c(1, 1.05), "null")
    )
  ))
  print(plots$publisher, vp = grid::viewport(layout.pos.row = 1, layout.pos.col = 1))
  print(plots$affiliation, vp = grid::viewport(layout.pos.row = 1, layout.pos.col = 2))
  print(plots$metadata, vp = grid::viewport(layout.pos.row = 2, layout.pos.col = 1:2))
  grid::popViewport()
}

if (use_cache && file.exists(snapshot_path)) {
  message("Using cached DataCite snapshot: ", snapshot_path)
  snapshot <- readRDS(snapshot_path)
} else {
  snapshot <- fetch_datacite_snapshot()
  saveRDS(snapshot, snapshot_path, compress = "xz")
  message("Wrote DataCite snapshot: ", snapshot_path)
}

snapshot_year <- year_from_datacite_date(snapshot$retrieved_at)
if (is.na(snapshot_year)) {
  stop("Could not derive snapshot year from retrieved_at.", call. = FALSE)
}

message("Normalizing DataCite records...")
normalized_records <- normalize_records(snapshot)
message("Normalized records: ", nrow(normalized_records))

message("Annotating salmon-data relevance and filter flags...")
annotated_records <- normalized_records |>
  annotate_salmon_relevance(snapshot_year = snapshot_year)
message("Annotated records: ", nrow(annotated_records))

records <- annotated_records |>
  filter_relevant_salmon_records() |>
  validate_records(snapshot_year = snapshot_year)

summary_data <- build_summaries(records)
plots <- build_plots(summary_data)

records_out <- records |>
  dplyr::select(dplyr::all_of(c(
    "doi",
    "title",
    "publication_year",
    "registered",
    "created",
    "published",
    "registered_year",
    "publisher",
    "client_id",
    "client_name",
    "state",
    "is_active",
    "version",
    "version_count",
    "version_of_count",
    "resource_type_general",
    "resource_type",
    "url",
    "rights",
    "has_license",
    "creator_affiliation_names",
    "contributor_affiliation_names",
    "affiliation_names",
    "affiliation_identifiers",
    "has_affiliation_ror",
    "subjects",
    "description_snippet",
    "positive_salmon_signal",
    "match_basis",
    "risk_flags",
    "doi_family",
    "version_of_doi",
    "dataset_id",
    "is_versioned_record",
    "source_query",
    "matched_query_terms",
    "retrieved_at"
  )))

filter_audit_out <- annotated_records |>
  dplyr::select(dplyr::all_of(c(
    "doi",
    "title",
    "publication_year",
    "registered_year",
    "publisher",
    "client_name",
    "resource_type_general",
    "url",
    "subjects",
    "description_snippet",
    "source_query",
    "positive_salmon_signal",
    "match_basis",
    "has_specific_salmon_signal",
    "has_ambiguous_salmon_signal",
    "has_salmon_context",
    "is_trout_only",
    "risk_flags",
    "exclude_reason",
    "keep_record",
    "doi_family",
    "dataset_id",
    "is_versioned_record",
    "retrieved_at"
  )))

readr::write_csv(records_out, records_path, na = "")
readr::write_csv(summary_data, summary_path, na = "")
readr::write_csv(filter_audit_out, filter_audit_path, na = "")
write_combined_figure(plots, figure_png_path, device = "png")
write_combined_figure(plots, figure_pdf_path, device = "pdf")

message("Records retained: ", nrow(records_out))
message("Wrote records: ", records_path)
message("Wrote summary: ", summary_path)
message("Wrote filter audit: ", filter_audit_path)
message("Wrote figure: ", figure_png_path)
message("Wrote figure: ", figure_pdf_path)
totals_out <- summary_data[summary_data$summary_type == "totals", c("label", "count")]
for (i in seq_len(nrow(totals_out))) message(totals_out$label[i], ": ", totals_out$count[i])
