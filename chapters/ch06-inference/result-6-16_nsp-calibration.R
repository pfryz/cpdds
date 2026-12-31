# result-6-16
# Section 6.7.2, Properties of NSP.
# Reconstruct the package calibration constant by inverting its threshold.
# Packages: here, nsp, readr, tibble.
# Input: exported nsp calibration.
# Output: output/results/result-6-16_nsp-calibration.csv.
# Run time: a second.

library(here)
library(nsp)
library(readr)
library(tibble)

set.seed(1)

n <- 2048
alpha <- 0.1
a <- sqrt(2 * log(n))
beta <- 1 - sqrt(1 - alpha)
q <- thresh_kab(n, alpha)
constant <- 2 * sqrt(pi) * exp((q - a) * a - log(log(n)) / 2) *
  log(1 / (1 - beta))
result <- tibble(n, alpha, threshold = q, constant)
write_csv(result, here("output", "results",
          "result-6-16_nsp-calibration.csv"))
print(result)
