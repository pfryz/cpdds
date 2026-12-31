# listing-2-01 (unnumbered listing)
# Section 2.1.2, Properties of the test.
# Evaluate the two-sided likelihood ratio on the Nile observations.
# Packages: here, readr.
# Input: data/nile.csv.
# Output: maximum and estimated split on the console.
# Run time: under a second.

library(here)
library(readr)

set.seed(1)
source(here("R", "single_change.R"))

nile <- read_csv(here("data", "nile.csv"), show_col_types = FALSE)
print(single_change(nile$flow))
