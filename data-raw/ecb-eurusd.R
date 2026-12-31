# data-ecb-eurusd, Figure 1.7 (Fig:ch1-eurusd)
# Motivating examples
# Preserve the ECB's published decimal strings, including trailing zeros.
# Packages: dplyr, here, readr.
# Input: ecb_eurusd_raw.csv and ecb_eurusd.csv.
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
reference <- read_csv(
  here("_inputs", "data", "ecb_eurusd.csv"),
  col_types = cols(date = col_date(), usd_per_eur = col_character())
)
stopifnot(all(raw$KEY == "EXR.D.USD.EUR.SP00.A"), !anyNA(rates),
          identical(rates$date, reference$date),
          identical(rates$usd_per_eur, reference$usd_per_eur))
write_csv(rates, here("data", "ecb_eurusd.csv"))
