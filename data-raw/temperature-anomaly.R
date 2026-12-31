# data-temperature-anomaly, Figures 1.3 and 1.5 (Fig:ch1-temp, Fig:ch1-temp2)
# Motivating examples
# Keep the supplied world series and both uncertainty limits.
# Packages: dplyr, here, readr.
# Input: temperature-anomaly.filtered/temperature-anomaly.csv.
# Output: data/temperature_anomaly.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)

set.seed(1)

path <- here("_inputs", "data", "temperature-anomaly.filtered",
             "temperature-anomaly.csv")
world <- read_csv(path, col_types = cols(.default = col_character()))
stopifnot(all(world$Entity == "World"), !anyDuplicated(world$Year))
temperature <- world |>
  select(
    year = Year, anomaly_c = starts_with("Global average"),
    lower_c = starts_with("Lower bound"), upper_c = starts_with("Upper bound")
  )
write_csv(temperature, here("data", "temperature_anomaly.csv"))
