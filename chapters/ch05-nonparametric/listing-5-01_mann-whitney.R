# listing-5-01
# Section 5.3.3, Implementation details and comparisons.
# Compute rank contrasts from pairwise comparisons.
# Packages: here.
# Input: a short worked vector.
# Output: printed on the console.
# Run time: a second.

library(here)

set.seed(1)
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

x <- c(2, 1, 3)
print(mann_whitney(x))
stopifnot(identical(as.numeric(mann_whitney(c(2, 1))), 0))
