# listing-3-38
# Section 3.10.5, Well-log data.
# Compute the well-log penalty path with CROPS.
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
penalty <- 2 * sigma^2 * log(length(x))
fit <- cpt.mean(x, method = "PELT", penalty = "CROPS",
                pen.value = penalty * c(1, 20))
print(cpts.full(fit))
