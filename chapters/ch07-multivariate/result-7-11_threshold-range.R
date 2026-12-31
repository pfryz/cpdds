# result-7-11
# Section 7.5.2, Dealing with non-Gaussian data.
# Calculate the one-decimal thresholds separating true-neighbour scores.
# Packages: dplyr, here, InspectChangepoint, purrr, readr, tibble, withr.
# Input: seeded heavy-tailed observations.
# Output: output/results/result-7-11_threshold-range.csv.
# Run time: about a minute uncached.

library(dplyr)
library(here)
library(InspectChangepoint)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(2)
source(here("R", "inspect_noise.R"))

d <- noise_fits() |> filter(method == "trimmed") |> closest_to_truth()
false_max <- max(d$score[is.na(d$truth)])
true_min <- min(d$score[!is.na(d$truth)])
result <- tibble(low = (floor(10 * false_max) + 1) / 10,
                 high = floor(10 * true_min) / 10, separates = low <= high)
write_csv(result, here("output", "results",
          "result-7-11_threshold-range.csv"))
print(result)
