# listing-3-14
# Section 3.9.1, Speed considerations.
# Generate the frequent-change input used in the timing comparison.
# Packages: tibble.
# Input: simulated observations.
# Output: printed on the console.
# Run time: a second.

library(tibble)

set.seed(1)

mu <- rep(rep(c(0, 1), each = 10), 500)
x <- mu + rnorm(length(mu)) / 5
print(tibble(n = length(x), changes = sum(diff(mu) != 0), first = x[1]))
