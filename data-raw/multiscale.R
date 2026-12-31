# data-multiscale, Figure 3.16 (ch3:fig:sdll_01)
# Steepest Drop to Low Levels
# Use the same Gaussian draws for the easy and difficult signals.
# Packages: here, readr, tibble.
# Input: Chapter 3 multiscale benchmark definition.
# Output: data/multiscale.csv.
# Run time: under a minute.

library(here)
library(readr)
library(tibble)

set.seed(1)

mean_signal <- rep(c(0, 5, 4), c(150, 30, 120))
noise <- rnorm(length(mean_signal))
series <- tibble(index = seq_along(mean_signal), mean = mean_signal,
                 easy = mean_signal + 1.95 * noise,
                 difficult = mean_signal + 3 * noise)
write_csv(series, here("data", "multiscale.csv"))
