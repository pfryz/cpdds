# listing-4-07
# Section 4.1.4, L1 relaxations.
# Vary the slope-change penalty with CROPS.
# Packages: cpop, here, readr.
# Input: simulated Gaussian observations.
# Output: output/results/listing-4-07_cpop-path.csv and the console.
# Run time: one to three minutes.

library(cpop)
library(here)
library(readr)

set.seed(2)
source(here("R", "trend_filter.R"))

mu <- sawtooth_mean()
y <- mu + rnorm(length(mu))
out.crops <- cpop.crops(y, beta_min = 1.5 * log(length(y)),
                        beta_max = 100 * log(length(y)))
models <- cpop.crops.models(out.crops)
changes <- vapply(models, function(fit) nrow(changepoints(fit)), integer(1))
print(changes)

# For comparison, extend the range down to 0.5 log(n) as in Figure 4.7.
# Keep the listing's estimated noise scale. The figure uses the known scale.
sigma <- sqrt(mean(diff(y, differences = 2)^2) / 6)
path <- cpop_errors(y, mu, "listing-4-07_cpop-path.csv", sigma)
stopifnot(all(changes %in% path$changes))
print(path[path$changes %in% changes, ])
