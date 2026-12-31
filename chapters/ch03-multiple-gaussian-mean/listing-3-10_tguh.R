# listing-3-10
# Section 3.9.1, Speed considerations.
# Extract a TGUH solution path.
# Packages: breakfast, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- sol.tguh(x)
print(head(fit$solution.path))
