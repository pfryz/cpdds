# listing-4-04
# Section 4.1.4, L1 relaxations.
# Fit a first-order trend filter.
# Packages: genlasso, here.
# Input: simulated Gaussian observations.
# Output: printed on the console.
# Run time: a few seconds.

library(genlasso)
library(here)

set.seed(2)
source(here("R", "trend_filter.R"))

mu <- sawtooth_mean()
y <- mu + rnorm(length(mu))
fit <- trendfilter(y, ord = 1, minlam = 4)
print(range(fit$lambda))
