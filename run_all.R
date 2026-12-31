# Reproduce the book's figures, listings and results in fresh R sessions.
# Packages: here, readr. Input: manifest.csv and the committed data CSVs.
# Outputs: output/figures/ and output/results/. Use --skip-slow to omit
# scripts whose measured running time exceeds ten minutes.

library(here)
library(readr)

set.seed(1)
args <- commandArgs(trailingOnly = TRUE)
valid <- c("--skip-slow", "--rebuild-data")
if (any(!args %in% valid)) stop("Use --skip-slow or --rebuild-data.")
manifest <- read_csv(here("manifest.csv"), show_col_types = FALSE)
if (!"--rebuild-data" %in% args) {
  manifest <- manifest[manifest$type != "dataset", ]
}
items <- manifest[!is.na(manifest$script), ]
scripts <- unique(items$script)
if ("--skip-slow" %in% args) {
  slow <- unique(items$script[which(items$runtime_min > 10)])
  if (length(slow)) message("Skipping ", paste(slow, collapse = ", "))
  scripts <- setdiff(scripts, slow)
}
if ("--rebuild-data" %in% args) {
  raw <- grepl("^data-raw/", scripts)
  scripts <- c(scripts[raw], scripts[!raw])
}
stopifnot(all(file.exists(here(scripts))))
for (dir in c("figures", "results")) {
  dir.create(here("output", dir), recursive = TRUE, showWarnings = FALSE)
}
start <- proc.time()[["elapsed"]]
for (i in seq_along(scripts)) {
  script <- scripts[i]
  message(sprintf("[%d/%d] %s", i, length(scripts), script))
  status <- system2(file.path(R.home("bin"), "Rscript"), shQuote(here(script)))
  if (status != 0L) stop("Failed script: ", script)
}
seconds <- proc.time()[["elapsed"]] - start
cat(sprintf("%d scripts completed in %.1f minutes.\n", length(scripts),
            seconds / 60))
