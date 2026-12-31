# Listing 3-01 (unnumbered), Section 3.3.1, Known number of changes.
# Extract the eleven least-squares changes from the example in Figure 3.3.
# Packages: changepoint, here, readr.
# Input: data/blocks.csv. Output: locations on the console. Run time: a second.

library(changepoint)
library(here)
library(readr)

set.seed(1)
blocks <- read_csv(here("data", "blocks.csv"), show_col_types = FALSE)$mean
n <- 500
mu <- blocks[round(seq(1, length(blocks), length.out = n))]
x <- mu + 10 * rnorm(n)
fit <- cpt.mean(x, penalty = "None", method = "SegNeigh", Q = 12)
print(cpts(fit))
