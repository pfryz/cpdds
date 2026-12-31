# data-winter-precipitation, Figure 1.4 (Fig:ch1-precip)
# Motivating examples
# Select the complete seasons within the observation window in the book.
# Packages: dplyr, here, readr, tidyr.
# Input: HadEWP_seasonal_totals.txt.
# Output: data/winter_precipitation.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)
library(tidyr)

set.seed(1)

seasons <- read_table(
  here("_inputs", "data", "HadEWP_seasonal_totals.txt"),
  skip = 4, na = c("-99.9", "-99.99"), show_col_types = FALSE
)
winter <- seasons |>
  drop_na() |>
  filter(between(Year, 1767, 2024)) |>
  select(year = Year, winter_mm = Win)
stopifnot(all(winter$year == 1767:2024))
write_csv(winter, here("data", "winter_precipitation.csv"))
