# Figure 6.12 (ch6:fig:nspcovid)
# result-6-17
# Section 6.7.4, Examples.
# Find intervals containing departures from a linear trend in reported cases.
# Packages: ggplot2, here, nsp, readr, tibble.
# Input: data/uk_covid_cases_by_report_date.csv.
# Output: output/figures/fig-6-12_covid.pdf.
# Output: output/results/result-6-17_covid-intervals.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(nsp)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "nsp_intervals.R"))
source(here("R", "theme_book.R"))

d <- read_csv(here("data", "uk_covid_cases_by_report_date.csv"),
              show_col_types = FALSE)
d$y <- 2 * sqrt(d$cases_by_report_date + 3 / 8)
fit <- nsp_poly(d$y, deg = 1, alpha = 0.1)
ci <- fit$intervals
result <- tibble(start = d$date[ci$starts], end = d$date[ci$ends])
fig <- ggplot(d, aes(date, y)) + nsp_bands(result$start, result$end) +
  geom_line(linewidth = 0.4) +
  scale_x_date(date_labels = "%b %Y", date_breaks = "1 month") +
  labs(x = "Date", y = "Cases (Anscombe-transformed)") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-6-12_covid.pdf"),
       fig, width = 4.6063, height = 3.6358, device = book_pdf)
write_csv(result, here("output", "results",
          "result-6-17_covid-intervals.csv"))
print(result)
