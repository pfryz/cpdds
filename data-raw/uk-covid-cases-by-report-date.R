# data-uk-covid-cases-by-report-date, Figure 6.12
# Example of Narrowest Significance Pursuit
# Use the reporting series on dates common to the two dashboard extracts.
# Packages: dplyr, here, readr.
# Input: data_2022-Jan-20 (1).csv and (2).csv.
# Output: data/uk_covid_cases_by_report_date.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)

set.seed(1)

report <- read_csv(here("_inputs", "data", "data_2022-Jan-20 (2).csv"),
                   show_col_types = FALSE)
specimen <- read_csv(here("_inputs", "data", "data_2022-Jan-20 (1).csv"),
                     show_col_types = FALSE)
common <- report |>
  semi_join(specimen, by = "date") |>
  arrange(date)
# The authors take observations 488 onwards in the sorted common dates.
cases <- common |>
  filter(date >= as.Date("2021-06-01")) |>
  select(date, cases_by_report_date = newCasesByPublishDate)
stopifnot(identical(cases$date, common$date[488:nrow(common)]))
write_csv(cases, here("data", "uk_covid_cases_by_report_date.csv"))
