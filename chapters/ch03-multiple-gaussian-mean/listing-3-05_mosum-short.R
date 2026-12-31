# listing-3-05
# Section 3.9.1, Speed considerations.
# Fit MOSUM with a logarithmic bandwidth.
# Packages: mosum, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(mosum)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- mosum(x, G = ceiling(log(length(x))))
print(fit$cpts)
