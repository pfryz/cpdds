# listing-3-30
# result-3-47
# Section 3.10.2, Well-log data.
# Estimate the noise scale from cleaned residuals.
# Packages: here, readr, tibble.
# Input: data/well_log_raw.csv.
# Output: output/results/result-3-47_well-log-rms.csv.
# Run time: a few seconds.

library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

scale <- tibble(sigma = well_log_scale())
write_csv(scale, here("output", "results", "result-3-47_well-log-rms.csv"))
print(scale)
