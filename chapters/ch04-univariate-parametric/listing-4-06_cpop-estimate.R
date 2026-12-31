# listing-4-06
# Section 4.1.4, L1 relaxations.
# Extract a fitted mean from CPOP.
# Packages: cpop, here.
# Input: simulated Gaussian observations.
# Output: printed on the console.
# Run time: a few seconds.

library(cpop)
library(here)

set.seed(2)
source(here("R", "trend_filter.R"))

mu <- sawtooth_mean()
y <- mu + rnorm(length(mu))
fit <- cpop(y, beta = 2 * log(length(y)))
print(head(estimate(fit)))
