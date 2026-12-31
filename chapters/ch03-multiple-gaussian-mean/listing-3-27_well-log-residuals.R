# listing-3-27
# Section 3.10.1, Well-log data.
# Compute moving-median residuals for the raw well log.
# Packages: here, readr, tibble.
# Input: data/well_log_raw.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

d <- well_log_residuals()
print(head(d[c("time", "x", "local_median", "residual")]))
