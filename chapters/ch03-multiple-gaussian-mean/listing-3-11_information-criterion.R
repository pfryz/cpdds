# listing-3-11
# Section 3.9.1, Speed considerations.
# Apply information-criterion model selection.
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
path <- sol.not(x)
print(model.ic(path)$cpts)
