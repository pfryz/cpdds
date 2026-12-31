# listing-3-20
# result-3-36
# Section 3.9.2, Design and functionality.
# Count spurious WBS2 detections over null realisations.
# Packages: breakfast, here, readr, tibble.
# Input: simulated independent Gaussian noise.
# Output: output/results/result-3-36_spurious-detections.csv.
# Run time: a minute.

library(breakfast)
library(here)
library(readr)
library(tibble)

set.seed(1)

# breakfast 2.5 resets the RNG in sol.wbs2 even for systematic intervals.
# Draw the null data first so the seed governs all 100 replicates.
samples <- matrix(rnorm(1000 * 100), nrow = 1000)
counts <- vapply(seq_len(ncol(samples)), function(i) {
  length(model.sdll(sol.wbs2(samples[, i]))$cpts)
}, integer(1))
null <- tibble(replicates = length(counts), spurious = sum(counts > 0))
write_csv(null,
          here("output", "results", "result-3-36_spurious-detections.csv"))
print(null)
