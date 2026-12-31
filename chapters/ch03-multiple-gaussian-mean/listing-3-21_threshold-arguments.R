# listing-3-21
# Section 3.9.2, Design and functionality.
# Show the threshold-selection call signature.
# Packages: breakfast, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

path <- sol.tguh(clean_well_log())
print(args(model.thresh))
print(model.thresh(path)$cpts)
