# listing-4-12
# Section 4.2.2, Narrowest-Over-Threshold and other isolation approaches.
# Simulate a continuous mean with four changes in slope.
# Packages: here.
# Input: simulated Gaussian observations.
# Output: printed on the console.
# Run time: a few seconds.

library(here)

set.seed(123)
source(here("R", "not_slope.R"))

d <- not_slope_data()
print(head(d))
