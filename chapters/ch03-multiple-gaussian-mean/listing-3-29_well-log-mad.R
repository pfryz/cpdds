# listing-3-29
# result-3-46
# Section 3.10.2, Well-log data.
# Estimate the noise scale using first differences.
# Packages: here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/results/result-3-46_well-log-mad.csv.
# Run time: a few seconds.

library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

scale <- tibble(sigma = mad(diff(clean_well_log())) / sqrt(2))
write_csv(scale, here("output", "results", "result-3-46_well-log-mad.csv"))
print(scale)
