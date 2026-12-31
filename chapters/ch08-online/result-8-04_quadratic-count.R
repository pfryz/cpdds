# result-8-04
# Section 8.3.3, Comparison of FOCuS, MOSUM and Page-CUSUM.
# Reconstruct the mean number of candidate quadratics on a Gaussian stream.
# Packages: focus, here, readr, tibble.
# Input: 100,000 seeded standard normal observations.
# Output: output/results/result-8-04_quadratic-count.csv.
# Run time: a few seconds.

library(focus)
library(here)
library(readr)
library(tibble)

set.seed(1)

n <- 100000L
x <- rnorm(n)
detector <- detector_create("univariate")
counts <- vapply(seq_along(x), function(t) {
  invisible(detector_update(detector, x[t]))
  candidates <- detector_candidates(detector)
  side <- if (x[t] >= 0) "right" else "left"
  # The current endpoint has zero segment length and contributes no quadratic.
  c(active_side = sum(candidates$side == side & candidates$tau < t),
    total = sum(candidates$tau < t))
}, c(active_side = 0, total = 0))
result <- tibble(n, mean_active_side = mean(counts["active_side", ]),
                 mean_both_sides = mean(counts["total", ]))
write_csv(result, here("output", "results",
          "result-8-04_quadratic-count.csv"))
print(result)
