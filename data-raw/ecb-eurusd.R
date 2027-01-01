# data-ecb-eurusd, Figure 1.7 (Fig:ch1-eurusd)
# Motivating examples
# Preserve the ECB's published decimal strings, including trailing zeros.
# Packages: dplyr, here, readr.
# Input: ecb_eurusd_raw.csv.
# Output: data/ecb_eurusd.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)

set.seed(1)

raw <- read_csv(
  here("_inputs", "data", "ecb_eurusd_raw.csv"),
  col_types = cols(.default = col_character())
)
rates <- raw |>
  transmute(date = as.Date(TIME_PERIOD), usd_per_eur = OBS_VALUE) |>
  arrange(date)
stopifnot(all(raw$KEY == "EXR.D.USD.EUR.SP00.A"), !anyNA(rates),
          nrow(rates) == 254L, !anyDuplicated(rates$date),
          min(rates$date) == as.Date("2024-08-30"),
          max(rates$date) == as.Date("2025-08-28"))
write_csv(rates, here("data", "ecb_eurusd.csv"))
