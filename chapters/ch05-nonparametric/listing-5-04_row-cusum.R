# listing-5-04
# Section 5.5.4, Implementation details and examples.
# Compute signed or absolute row CUSUMs.
# Packages: here.
# Input: a short worked vector.
# Output: printed on the console.
# Run time: a second.

library(here)

set.seed(1)
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

x <- c(2, 1, 3)
print(row_cusums(outer(x, x, ">=")))
pair <- c(2, 1)
stopifnot(identical(dim(row_cusums(outer(pair, pair, ">="))), c(2L, 1L)))
