# listing-5-02
# Section 5.3.3, Implementation details and comparisons.
# Compute the Mann–Whitney contrasts from cumulative ranks.
# Packages: here.
# Input: a short worked vector.
# Output: printed on the console.
# Run time: a second.

library(here)

set.seed(1)
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

x <- c(2, 1, 3)
print(mann_whitney_fast(x))
stopifnot(all(mann_whitney_fast(x) == mann_whitney(x)))
