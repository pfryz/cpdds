# listing-4-11
# Section 4.1.5, Example: Calcium imaging data.
# Build the gfpop graph and fit monotone decay.
# Packages: gfpop, here.
# Input: data/calcium.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(gfpop)
library(here)

set.seed(1)
source(here("R", "calcium_spikes.R"))

x <- head(calcium_series()$fluorescence, 1000)
fit <- gfpop(x, decay_graph(1.2), type = "mean")
print(which(fit$states == "spike"))
