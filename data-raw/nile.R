# data-nile, Figure 1.1 (Fig:ch1-nile)
# Motivating examples
# Pair the annual Nile flows with the observation years.
# Packages: datasets, here, readr, tibble.
# Input: datasets::Nile.
# Output: data/nile.csv.
# Run time: under a minute.

library(here)
library(readr)
library(tibble)

set.seed(1)

nile <- tibble(
  year = as.integer(time(datasets::Nile)),
  flow = as.numeric(datasets::Nile)
)
write_csv(nile, here("data", "nile.csv"))
