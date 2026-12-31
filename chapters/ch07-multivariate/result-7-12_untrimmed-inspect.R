# result-7-12
# result-7-13
# result-7-14
# result-7-15
# Section 7.5.2, Dealing with non-Gaussian data.
# Compare the leading false positives with the two change neighbourhoods.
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
# Section 7.5.2. The closest split to 500 is 499, but the largest
# nearby contrast is at 503. Use the same tolerance as in Figure 7.7.
near_300 <- abs(d$tau - 300) <= 20
near_500 <- abs(d$tau - 500) <= 20
peaks <- c(which.max(score * near_300), which.max(score * near_500))
false <- d |>
  filter(!near_300 & !near_500) |>
  slice_max(score, n = 2, with_ties = FALSE) |>
  arrange(tau)

# Check every distinct pruning of the untrimmed tree, including no splits.
thresholds <- sort(unique(c(score, Inf)))
path <- map(thresholds, function(h) {
  kept <- inspect_survivors(d, 1, 999, 1, h)
  hits <- sum(any(near_300[kept]), any(near_500[kept]))
  tibble(h, hits, extras = length(kept) - hits,
         both_excluded = !any(false$tau %in% d$tau[kept]),
         detects_300 = any(near_300[kept]))
}) |> list_rbind()

result <- tibble(count = nrow(d), at_300 = score[which(d$truth == 300)],
                 at_500 = score[which(d$truth == 500)],
                 location_300 = d$tau[which(d$truth == 300)],
                 location_500 = d$tau[which(d$truth == 500)],
                 peak_300 = d$tau[peaks[1]], peak_500 = d$tau[peaks[2]],
                 score_500 = score[peaks[2]],
                 false_1 = false$tau[1], score_1 = false$score[1],
                 false_2 = false$tau[2], score_2 = false$score[2],
                 max_true = max(path$hits[path$extras == 0]),
                 retains_300 = any(path$detects_300[path$both_excluded]))
write_csv(result, here("output", "results",
          "result-7-12_untrimmed-inspect.csv"))
print(result)
