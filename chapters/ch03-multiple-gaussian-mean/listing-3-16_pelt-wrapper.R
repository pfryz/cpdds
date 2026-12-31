# listing-3-16
# Section 3.9.2, Design and functionality.
# Standardise noise before a default PELT fit.
# Packages: changepoint, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

pelt_mad <- function(x) {
  sigma <- mad(diff(x)) / sqrt(2)
  cpt.mean(x / sigma, method = "PELT")
}
print(cpts(pelt_mad(clean_well_log())))
