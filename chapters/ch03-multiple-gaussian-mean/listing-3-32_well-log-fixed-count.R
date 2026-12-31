# listing-3-32
# Section 3.10.2, Well-log data.
# Fit a thirteen-change segment-neighbourhood model.
# Packages: changepoint, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- cpt.mean(x, method = "SegNeigh", Q = 14, penalty = "None")
print(cpts(fit))
