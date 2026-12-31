# listing-3-13
# Section 3.9.1, Speed considerations.
# Apply SDLL to a WBS2 solution path.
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
path <- sol.wbs2(x)
print(model.sdll(path)$cpts)
