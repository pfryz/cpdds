# listing-4-08
# Section 4.1.5, Example: Calcium imaging data.
# Fit a generalised lasso to the first ten seconds of fluorescence.
# Packages: genlasso, here.
# Input: data/calcium.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(genlasso)
library(here)

set.seed(1)
source(here("R", "calcium_spikes.R"))

x <- head(calcium_series()$fluorescence, 1000)
fit <- calcium_lasso(x)
print(range(fit$lambda))
