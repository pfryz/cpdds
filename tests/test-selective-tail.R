# Figure 6.9, Section 6.5.4. Check inference for an end-of-series split.
# Packages: ChangepointInference, here. Input: seeded simulation.
# Output: verification on the console. Run time: a few seconds.

library(ChangepointInference)
library(here)

set.seed(1)
source(here("R", "selective_inference.R"))
source(here("R", "binary_selective_tail.R"))

# Replicate 268 contains a change at 499, leaving one observation on the right.
invisible(rnorm(267 * 500))
x <- rnorm(500) + (seq_len(500) <= 50)
selected <- changepoint_estimates(x, "BS", 2)$change_pts
stopifnot(identical(as.numeric(selected), c(47, 499)))
for (tau in selected) {
  nu <- local_contrast(length(x), tau, 30)
  phi <- sum(nu * x)
  fixed <- x - phi * nu
  # Independent midpoint quadrature reruns selection on each perturbed series.
  grid <- seq(-8, 8, by = 0.005)
  keep <- vapply(grid, function(z) {
    tau %in% changepoint_estimates(fixed + z * nu, "BS", 2)$change_pts
  }, logical(1))
  weights <- dnorm(grid[keep])
  estimate <- sum(weights[abs(grid[keep]) >= abs(phi)]) / sum(weights)
  exact <- binary_selective_tail(x, tau, 30)
  stopifnot(abs(estimate - exact) < 0.002)
}
cat("Binary selective tails agree with direct re-selection at 47 and 499.\n")
