# result-7-12
# result-7-13
# result-7-14
# result-7-15
# Section 7.5.2, Dealing with non-Gaussian data.
# Rank the true-neighbour and remaining heavy-tail contrasts.
# Packages: dplyr, here, InspectChangepoint, purrr, readr, tibble, withr.
# Input: seeded heavy-tailed observations with a one-observation minimum.
# Output: output/results/result-7-12_untrimmed-inspect.csv.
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

fits <- noise_fits()
d <- filter(fits, method == "untrimmed") |> closest_to_truth()
score <- d$score
matched <- !is.na(d$truth)
result <- tibble(count = nrow(d), at_300 = score[which(d$truth == 300)],
                 at_500 = score[which(d$truth == 500)],
                 location_300 = d$tau[which(d$truth == 300)],
                 location_500 = d$tau[which(d$truth == 500)],
                 false_min = min(score[!matched]),
                 false_max = max(score[!matched]),
                 above_weaker = sum(score[!matched] > min(score[matched])),
                 above_printed = sum(score[!matched] > 13.4))
write_csv(result, here("output", "results",
          "result-7-12_untrimmed-inspect.csv"))
print(result)
