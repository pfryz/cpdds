# result-3-12
# Section 3.4.3, Tail-greedy unbalanced Haar.
# Reconstruct the disjoint merges from the worked contrast ranking.
# Reconstructed from the worked example or formula in the text.
# Packages: here, readr, tibble.
# Input: ordered candidate boundaries in the hypothetical six-observation
# example.
# Output: output/results/result-3-12_tguh-example.csv.
# Run time: a second.

library(here)
library(readr)
library(tibble)

set.seed(1)

# Each entry names a boundary between two current groups. Section 3.4.3
# supplies their order, so numerical measurements are unnecessary.
boundaries <- 1:5
rankings <- list(c(3, 4, 5), 2, 1)
counts <- integer(length(rankings))
for (stage in seq_along(rankings)) {
  taken <- integer()
  for (boundary in rankings[[stage]]) {
    group <- match(boundary, boundaries)
    pair <- c(group, group + 1L)
    if (!any(pair %in% taken)) {
      taken <- c(taken, pair)
      counts[stage] <- counts[stage] + 1L
    }
  }
  merged <- boundaries[taken[seq(1, length(taken), by = 2)]]
  boundaries <- setdiff(boundaries, merged)
}
result <- tibble(first_pass = counts[1], second_pass = counts[2],
                 final_split = boundaries)
write_csv(result, here("output", "results", "result-3-12_tguh-example.csv"))
print(result)
