# listing-5-03
# Section 5.5.4, Implementation details and examples.
# Estimate a change using a summary of row contrasts.
# Packages: here.
# Input: a short worked vector.
# Output: printed on the console.
# Run time: a second.

library(here)

set.seed(1)
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

x <- c(2, 1, 3)
print(carlstein(x))
print(carlstein(x, modulus = FALSE))
stopifnot(length(carlstein(c(2, 1))) == 1L)
