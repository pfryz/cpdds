# result-2-16, result-2-17, result-2-18, result-2-19, result-2-20,
# result-2-21, result-2-22
# Section 2.1.8, Calibrating tests by permutation.
# Measure the size of Gaussian and permutation tests on the same draws.
# Packages: dplyr, here, purrr, readr, tibble.
# Input: simulated noise.
# Output: output/results/result-2-16_gaussian-calibration.csv.
# Output: output/results/result-2-19_permutation-size.csv.
# Output: output/results/result-2-22_mc-error.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(20261016)

n <- 200
alpha <- 0.05
replications <- 2000
permutations <- 199
k <- seq_len(n - 1L)
max_lr <- function(x) {
  sums <- cumsum(x)
  difference <- sums[k] / k - (sums[n] - sums[k]) / (n - k)
  max(difference^2 * k * (n - k) / n)
}
threshold <- quantile(map_dbl(seq_len(50000), ~ max_lr(rnorm(n))), 1 - alpha)
generators <- list(gaussian = function() rnorm(n),
                   student = function() rt(n, 3) / sqrt(3),
                   exponential = function() rexp(n) - 1)
size <- imap(generators, function(generate, law) {
  rejected <- vapply(seq_len(replications), function(i) {
    x <- generate()
    observed <- max_lr(x)
    null <- vapply(seq_len(permutations),
                   function(j) max_lr(sample(x)), numeric(1))
    p_value <- (1 + sum(null >= observed)) / (permutations + 1)
    c(gaussian = observed > threshold, permutation = p_value <= alpha)
  }, logical(2))
  tibble(law, gaussian = mean(rejected[1, ]), permutation = mean(rejected[2, ]))
}) |> list_rbind()
gaussian <- select(size, law, rejection_rate = gaussian)
permutation <- select(size, law, rejection_rate = permutation)
error <- tibble(replications, standard_error = sqrt(alpha * (1 - alpha) /
                                                       replications))
write_csv(gaussian,
          here("output", "results", "result-2-16_gaussian-calibration.csv"))
write_csv(permutation,
          here("output", "results", "result-2-19_permutation-size.csv"))
write_csv(error, here("output", "results", "result-2-22_mc-error.csv"))
print(gaussian)
print(permutation)
print(error)
