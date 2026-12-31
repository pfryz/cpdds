# Chapter 8. Verify the CRAN FOCuS scales against exhaustive searches.
# Packages: focus, here, purrr, tibble. Input: seeded Gaussian and Poisson data.
# Output: checks on the console. Run time: a second.

library(focus)
library(here)

set.seed(1)
source(here("R", "poisson_burst.R"))
x <- rnorm(120)
s <- c(0, cumsum(x))
known <- focus_offline(c(0, x), Inf, theta0 = 0)$stat[-1]
unknown <- as.numeric(focus_offline(x, Inf, theta0 = NULL)$stat)
for (t in 2:length(x)) {
  b <- 0:(t - 1L)
  expected <- max((s[t + 1] - s[b + 1])^2 / (t - b))
  stopifnot(abs(known[t] - expected) < 1e-9)
  b <- b[-1]
  expected <- max((s[b + 1] - b * s[t + 1] / t)^2 * t / (b * (t - b)))
  stopifnot(abs(unknown[t] - expected) < 1e-9)
}
y <- rpois(120, 10)
s <- c(0, cumsum(y))
full <- burst_statistics(y, 10)$focus
for (t in seq_along(y)) {
  b <- 0:(t - 1L)
  expected <- max(burst_lr(s[t + 1] - s[b + 1], (t - b) * 10))
  stopifnot(abs(full[t] - expected) < 1e-9)
}
cat("FOCuS agrees with the Gaussian and upward Poisson likelihood ratios.\n")
