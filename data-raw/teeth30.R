# data-teeth30, Chapter 6 SMUCE examples
# Simultaneous multiscale change-point estimator
# Generate the 600-point mean and the illustrated noise realisation.
# Packages: here, readr, tibble.
# Input: Chapter 6 teeth30 definition.
# Output: data/teeth30.csv.
# Run time: under a minute.

library(here)
library(readr)
library(tibble)

set.seed(3)

mean_signal <- rep(0:1, each = 30, times = 10)
series <- tibble(index = seq_along(mean_signal), mean = mean_signal,
                 observed = mean_signal + rnorm(length(mean_signal)) / 2)
write_csv(series, here("data", "teeth30.csv"))
