# result-3-21
# Section 3.7, Estimating the noise variance.
# Evaluate the normal-consistency multiplier for the MAD.
# Reconstructed from the worked example or formula in the text.
# Packages: here, readr, tibble.
# Input: standard normal distribution.
# Output: output/results/result-3-21_normal-mad.csv.
# Run time: a second.

library(here)
library(readr)
library(tibble)

set.seed(1)

factor <- tibble(multiplier = 1 / qnorm(0.75))
write_csv(factor, here("output", "results", "result-3-21_normal-mad.csv"))
print(factor)
