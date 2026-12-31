# listing-2-02 (unnumbered listing)
# Section 2.1.8, Calibrating tests by permutation.
# Compare the observed maximum with the maxima of permuted samples.
# Packages: here, purrr, readr.
# Input: data/nile.csv.
# Output: permutation p-value on the console.
# Run time: under a second.

library(here)
library(purrr)
library(readr)

set.seed(1)
source(here("R", "single_change.R"))

permutation_p <- function(x, permutations = 999L) {
  observed <- single_change(x)$lr
  null <- map_dbl(seq_len(permutations), function(i) {
    single_change(sample(x))$lr
  })
  (1 + sum(null >= observed)) / (permutations + 1)
}
nile <- read_csv(here("data", "nile.csv"), show_col_types = FALSE)
print(permutation_p(nile$flow))
