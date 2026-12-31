# data-blocks, Figure 3.3 and the Chapter 6 blocks example
# Accuracy of change-point estimates
# Expand the authors' twelve levels to the original 2,048 observations.
# Packages: here, readr, tibble.
# Input: segment lengths and levels in the authors' blocks simulation.
# Output: data/blocks.csv.
# Run time: under a minute.

library(here)
library(readr)
library(tibble)

set.seed(1)

lengths <- c(204, 62, 41, 164, 40, 308, 82, 430, 225, 41, 61, 390)
levels <- c(0, 14.63795, -3.659487, 7.318975, -7.318975, 10.97846,
            -4.391385, 3.293539, 19.02933, 7.684923, 15.36985, -3.250278e-15)
# The last level retains the small rounding residual in the supplied code.
signal <- rep(levels, lengths)
write_csv(tibble(index = seq_along(signal), mean = signal),
          here("data", "blocks.csv"))
