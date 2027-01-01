# data-uk-covid-cases-by-report-date, Figure 6.12
# Example of Narrowest Significance Pursuit
# Use the reporting series on dates common to the two dashboard extracts.
# Packages: dplyr, here, readr.
# Input: data_2022-Jan-20 (1).csv and data_2022-Jan-20 (2).csv.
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
# Retain the daily counts for the analysis window in Figure 6.12.
cases <- common |>
  filter(between(date, as.Date("2021-06-01"), as.Date("2022-01-19"))) |>
  select(date, cases_by_report_date = newCasesByPublishDate)
stopifnot(nrow(cases) == 233L, all(diff(cases$date) == 1))
write_csv(cases, here("data", "uk_covid_cases_by_report_date.csv"))
