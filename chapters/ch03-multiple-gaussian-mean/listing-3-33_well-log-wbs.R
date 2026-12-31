# listing-3-33
# Section 3.10.3, Well-log data.
# Run WBS and select the model by sSIC.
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
path <- sol.wbs(x)
print(model.ic(path)$cpts)
