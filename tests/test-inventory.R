# Check that all declared scripts and outputs are present in a reader checkout.
# Packages: here, readr. Input: manifest.csv and the chapter folders.
# Output: item counts on the console. Run time: a second.

library(here)
library(readr)

set.seed(1)
m <- read_csv(here("manifest.csv"), show_col_types = FALSE)
stopifnot(!anyDuplicated(m$id), all(m$chapter %in% 1:8),
          !any(m$status == "inventoried"))
source(here("R", "calcium_spikes.R"))
stopifnot(file.exists(spikefinder_csv()))
for (field in c("script", "output")) {
  paths <- unique(stats::na.omit(m[[field]]))
  stopifnot(all(file.exists(here(paths))))
}
fig <- m[m$type == "figure", ]
stopifnot(all(endsWith(fig$output, ".pdf")), all(fig$width_in > 0),
          all(fig$height_in > 0), all(file.size(here(fig$output)) > 0))
listings <- m[m$type == "listing", ]
runs <- read_csv(here("tests", "listing-runs.csv"), show_col_types = FALSE)
stopifnot(setequal(runs$id, listings$id))
for (id in listings$id) {
  stopifnot(file.exists(here("tests", "listings-as-printed", paste0(id, ".R"))))
}
print(table(m$type))
