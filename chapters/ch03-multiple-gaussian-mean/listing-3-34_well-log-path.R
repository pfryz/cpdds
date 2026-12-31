# listing-3-34
# Section 3.10.3, Well-log data.
# Inspect the WBS solution path.
# Packages: breakfast, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

path <- sol.wbs(clean_well_log())
print(path$solution.path)
