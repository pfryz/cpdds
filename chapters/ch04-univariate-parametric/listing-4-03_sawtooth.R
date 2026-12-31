# listing-4-03
# Section 4.1.4, L1 relaxations.
# Generate a noisy sawtooth mean.
# Packages: here.
# Input: simulated Gaussian observations.
# Output: printed on the console.
# Run time: a few seconds.

library(here)

set.seed(2)
source(here("R", "trend_filter.R"))

mu <- sawtooth_mean()
y <- mu + rnorm(length(mu))
print(head(y))
