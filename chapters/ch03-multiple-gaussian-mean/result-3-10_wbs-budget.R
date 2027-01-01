# result-3-10
# result-3-11
# Section 3.4.2, Wild binary segmentation.
# Calculate the reductions in the interval budget.
# Packages: here, readr, tibble.
# Input: interval budgets given in the text.
# Output: output/results/result-3-10_wbs-budget.csv.
# Run time: a second.

library(here)
library(readr)
library(tibble)

set.seed(1)

budget <- tibble(wbs = 10000, wbs2 = c(100, 1000), fold_reduction = wbs / wbs2)
write_csv(budget, here("output", "results", "result-3-10_wbs-budget.csv"))
print(budget)
