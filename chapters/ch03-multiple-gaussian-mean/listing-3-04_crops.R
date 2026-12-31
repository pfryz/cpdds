# listing-3-04
# Section 3.9.1, Speed considerations.
# Fit PELT over a range of penalties.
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
sigma <- mad(diff(x)) / sqrt(2)
penalty <- 2 * sigma^2 * log(length(x))
fit <- cpt.mean(x, method = "PELT", penalty = "CROPS",
                pen.value = penalty * c(1, 20))
print(cpts.full(fit))
