# listing-4-14
# Section 4.2.2, Narrowest-Over-Threshold and other isolation approaches.
# Select changes in slope by sSIC.
# Packages: breakfast, here.
# Input: simulated Gaussian observations.
# Output: printed on the console.
# Run time: a few seconds.

library(breakfast)
library(here)

set.seed(123)
source(here("R", "not_slope.R"))

d <- not_slope_data()
path <- sol.not(d$x, type = "lin.cont", M = 10000, systematic.intervals = TRUE)
fit <- model.ic(path)
print(fit$cpts)
