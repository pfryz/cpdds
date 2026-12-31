# result-5-01
# Section 5.2.4, Improvements and further results.
# Reconstruct the pooled ranks and sample labels of the worked example.
# Packages: dplyr, here, readr, tibble.
# Input: the six observations in the worked example (reconstructed).
# Output: output/results/result-5-01_pooled-ranks.csv.
# Run time: a second.

library(dplyr)
library(here)
library(readr)
library(tibble)

set.seed(1)

pooled <- tibble(value = c(8, 10, 15, 11, 13, 16),
                 sign = rep(c(1, -1), each = 3)) |> arrange(value)
write_csv(pooled, here("output", "results", "result-5-01_pooled-ranks.csv"))
print(pooled)
