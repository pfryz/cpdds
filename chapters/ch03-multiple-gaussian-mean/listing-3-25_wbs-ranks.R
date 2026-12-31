# listing-3-25
# result-3-42
# Section 3.9.2, Design and functionality.
# Find three locations in the ordered WBS path.
# Packages: breakfast, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/results/result-3-42_wbs-order.csv.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

path <- sol.wbs(clean_well_log())$solution.path
tau <- c(424, 693, 555)
ranks <- tibble(tau, rank = match(tau, path))
write_csv(ranks, here("output", "results", "result-3-42_wbs-order.csv"))
print(ranks)
