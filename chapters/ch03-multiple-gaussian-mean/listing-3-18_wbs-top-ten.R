# listing-3-18
# result-3-34
# Section 3.9.2, Design and functionality.
# Inspect ten leading WBS locations.
# Packages: breakfast, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/results/result-3-34_wbs-top-ten.csv.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

path <- sol.wbs(clean_well_log())
locations <- tibble(tau = sort(head(path$solution.path, 10)))
write_csv(locations, here("output", "results", "result-3-34_wbs-top-ten.csv"))
print(locations)
