# listing-3-26
# result-3-43
# result-3-44
# Section 3.9.3, Accuracy and performance.
# Compare sSIC and SDLL on the teeth signal.
# Packages: breakfast, here, readr, tibble.
# Input: data/teeth.csv.
# Output: output/results/result-3-43_teeth-models.csv.
# Run time: a few seconds.

library(breakfast)
library(here)
library(readr)
library(tibble)

set.seed(1)

data <- read_csv(here("data", "teeth.csv"), show_col_types = FALSE)
x <- data$observed[data$design == "selection"]
path <- sol.wbs2(x)
ic <- model.ic(path)$cpts
sdll <- model.sdll(path)$cpts
rows <- function(method, tau) {
  # breakfast can represent an empty fit by a single zero.
  tau <- tau[tau > 0]
  tibble(method, count = length(tau),
    tau = if (length(tau)) tau else NA_integer_)
}
fits <- dplyr::bind_rows(rows("sSIC", ic), rows("SDLL", sdll))
write_csv(fits, here("output", "results", "result-3-43_teeth-models.csv"))
print(fits)
