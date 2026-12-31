# listing-3-22
# Section 3.9.2, Design and functionality.
# Set a PELT penalty using the estimated noise scale.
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
fit <- cpt.mean(x, method = "PELT", penalty = "Manual",
                pen.value = 2 * sigma^2 * log(length(x)))
print(cpts(fit))
