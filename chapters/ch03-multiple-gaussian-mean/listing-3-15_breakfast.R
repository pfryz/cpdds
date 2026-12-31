# listing-3-15
# Section 3.9.2, Design and functionality.
# Run the breakfast comparison.
# Packages: breakfast, here, readr.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: up to a minute.

library(breakfast)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
print(breakfast(x))
