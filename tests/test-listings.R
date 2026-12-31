# Run the printed R listings in manuscript order and report their diagnostics.
# Packages: breakfast, changepoint, dplyr, here, mosum, readr, tibble.
# Inputs: manifest.csv, data/ and the unaltered fixtures in listings-as-printed.
# Output: tests/listing-runs.csv. Run time: a few minutes.

library(here)
library(readr)
library(tibble)

set.seed(1)
# Printed acf() calls open a graphics device even in a noninteractive run.
grDevices::pdf(NULL)
manifest <- read_csv(here("manifest.csv"), show_col_types = FALSE)
listings <- manifest[manifest$type == "listing", ]
stopifnot(nrow(listings) == 60L, all(file.exists(here(listings$script))))
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) {
  stopifnot(length(args) == 1L, grepl("^--chapter=[1-8]$", args))
  chapter <- as.integer(sub("^--chapter=", "", args))
  listings <- listings[listings$chapter == chapter, ]
}
stopifnot(nrow(listings) > 0L)

# In the four console transcripts the prompts and printed output form part
# of the fixture. Evaluate commands, including multiline commands, in order.
run_transcript <- function(lines, envir) {
  starts <- which(grepl("^\\s*> ", lines))
  for (i in starts) {
    command <- sub("^\\s*> ", "", lines[i])
    repeat {
      parsed <- tryCatch(parse(text = command), error = identity)
      if (!inherits(parsed, "error")) break
      if (i >= length(lines) ||
          !grepl("unexpected end of input", conditionMessage(parsed))) {
        stop(parsed)
      }
      i <- i + 1
      command <- paste(command, lines[i], sep = "\n")
    }
    eval(parsed, envir)
  }
}

runs <- list()
for (chapter in unique(listings$chapter)) {
  session <- new.env(parent = globalenv())
  ids <- listings$id[listings$chapter == chapter]
  for (id in ids) {
    fixture <- here("tests", "listings-as-printed", paste0(id, ".R"))
    lines <- readLines(fixture, warn = FALSE)
    transcript <- any(grepl("^\\s*> ", lines))
    context <- "chapter environment"
    if (id == "listing-3-01") {
      # The printed line uses the noisy 500-observation example in Figure 3.3.
      blocks <- read_csv(here("data", "blocks.csv"), show_col_types = FALSE)
      sample_rows <- round(seq(1, nrow(blocks), length.out = 500))
      noise <- withr::with_seed(1, rnorm(500))
      session$x <- blocks$mean[sample_rows] + 10 * noise
      context <- "Figure 3.3 input"
    }
    if (id == "listing-3-03") {
      library(breakfast)
      library(changepoint)
      library(mosum)
      clean <- read_csv(here("data", "well_log_clean.csv"),
                        show_col_types = FALSE)
      session$data <- clean$measurement
      session$sigma.est <- mad(diff(session$data)) / sqrt(2)
    }
    if (id == "listing-4-01") {
      source(here("R", "well_log.R"), local = session)
      session$data.clean <- session$clean_well_log()
      session$data <- session$well_log_residuals()$x
      session$sigma <- session$well_log_scale()
      context <- "cleaned well log, raw series and residual RMS from Chapter 3"
    }
    warnings <- character()
    error <- tryCatch({
      withCallingHandlers({
        if (transcript) {
          run_transcript(lines, session)
          context <- "console commands between printed prompts"
        } else {
          sys.source(fixture, envir = session)
        }
      }, warning = function(w) {
        warnings <<- c(warnings, conditionMessage(w))
        invokeRestart("muffleWarning")
      })
      NA_character_
    }, error = conditionMessage)
    status <- if (!is.na(error)) "failed" else "ran"
    runs[[id]] <- tibble(id, status, context, error,
                         warnings = paste(unique(warnings), collapse = " | "))
  }
}
results <- dplyr::bind_rows(runs)
invisible(grDevices::dev.off())
record <- here("tests", "listing-runs.csv")
if (length(args) && file.exists(record)) {
  previous <- read_csv(record, col_types = cols(.default = col_character()))
  results <- dplyr::bind_rows(previous[!previous$id %in% results$id, ], results)
  results <- results[match(intersect(manifest$id, results$id), results$id), ]
}
write_csv(results, record)
print(results[c("id", "status", "error")], n = nrow(results))
stopifnot(all(listings$id %in% results$id), all(results$status == "ran"))
