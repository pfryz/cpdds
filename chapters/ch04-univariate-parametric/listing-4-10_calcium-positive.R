# listing-4-10
# Section 4.1.5, Example: Calcium imaging data.
# Constrain inferred spikes to be positive.
# Packages: FastLZeroSpikeInference, here.
# Input: data/calcium.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(FastLZeroSpikeInference)
library(here)

set.seed(1)
source(here("R", "calcium_spikes.R"))

x <- head(calcium_series()$fluorescence, 1000)
path <- estimate_spike_paths(x, 0.986, constraint = TRUE,
                             lambda_min = 0.1, lambda_max = 10)
print(path$path_stats)
