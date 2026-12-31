# listing-3-24
# result-3-39
# result-3-40
# result-3-41
# Section 3.9.2, Design and functionality.
# Extract the matrix of CROPS segmentations.
# Packages: changepoint, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/results/result-3-39_crops-segmentations.csv.
# Output: output/results/result-3-41_crops-membership.csv.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
sigma <- mad(diff(x)) / sqrt(2)
penalty <- 2 * sigma^2 * log(length(x))
fit <- cpt.mean(x, penalty = "CROPS", method = "PELT",
                pen.value = penalty * c(1, 20))
locations <- cpts.full(fit)
colnames(locations) <- paste0("tau_", seq_len(ncol(locations)))
fits <- as_tibble(locations)
limits <- pen.value.full(fit)
stopifnot(length(limits) == nrow(fits) + 1, all(diff(limits) > 0))
fits <- add_column(fits, row = seq_len(nrow(fits)),
                   penalty_lower = head(limits, -1),
                   penalty_upper = tail(limits, -1), .before = 1)
present <- apply(locations, 1, function(row) 555 %in% row)
membership <- tibble(row = seq_along(present), present,
                     transition = c(FALSE, diff(present) != 0))
write_csv(fits,
          here("output", "results", "result-3-39_crops-segmentations.csv"))
write_csv(membership,
          here("output", "results", "result-3-41_crops-membership.csv"))
print(fits)
print(membership)
