# listing-3-31
# Section 3.10.2, Well-log data.
# Run PELT on the cleaned well log.
# Packages: changepoint, here, readr.
# Input: data/well_log_clean.csv and data/well_log_raw.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
sigma <- well_log_scale()
fit <- cpt.mean(x, method = "PELT", penalty = "Manual",
                pen.value = 2 * sigma^2 * log(length(x)))
print(cpts(fit))
