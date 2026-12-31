# listing-3-19
# result-3-35
# Section 3.9.2, Design and functionality.
# Inspect ten fixed-count least-squares locations.
# Packages: changepoint, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/results/result-3-35_optimal-top-ten.csv.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- cpt.mean(x, penalty = "Manual", pen.value = 0, method = "SegNeigh",
                Q = 11)
locations <- tibble(tau = cpts(fit))
write_csv(locations,
          here("output", "results", "result-3-35_optimal-top-ten.csv"))
print(locations)
