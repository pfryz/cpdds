# result-3-09
# Section 3.4.2, Wild binary segmentation.
# Translate the published WBS threshold constants to squared-statistic units.
# Packages: here, readr, tibble.
# Input: constants 1 and 1.3 in Fryzlewicz (2014), Section 4.
# Output: output/results/result-3-09_wbs-calibrations.csv.
# Run time: a second.

library(here)
library(readr)
library(tibble)

set.seed(1)

# The paper uses C times sqrt(2 log n). The book squares the statistic.
# The direction of count error comes from the paper's Table 2.
constants <- tibble(published_c = c(1, 1.3), book_c0 = 2 * published_c^2)
write_csv(constants,
          here("output", "results", "result-3-09_wbs-calibrations.csv"))
print(constants)
