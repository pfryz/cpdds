# listing-3-36
# Section 3.10.4, Well-log data.
# Detect well-log changes with MOSUM.
# Packages: mosum, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(mosum)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

fit <- mosum(clean_well_log(), G = 100)
print(fit$cpts)
