# Figure 1.5 (Fig:ch1-temp2) and result-1-02
# Section 1.1, Motivating examples.
# Locate and plot overlapping NSP intervals for changes in linear trend.
# Packages: dplyr, ggplot2, here, nsp, readr, tidyr.
# Input: data/temperature_anomaly.csv.
# Output: output/figures/fig-1-05_temperature-intervals.pdf.
# Output: output/results/result-1-02_trend-intervals.csv.
# Run time: under a minute.

library(dplyr)
library(ggplot2)
library(here)
library(nsp)
library(readr)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))

temperature <- read_csv(here("data", "temperature_anomaly.csv"),
                        show_col_types = FALSE)
fit <- nsp_poly(temperature$anomaly_c, deg = 1, alpha = 0.1, overlap = TRUE)
intervals <- fit$intervals |>
  transmute(interval = row_number(),
            start_year = temperature$year[starts],
            end_year = temperature$year[ends])
boundaries <- intervals |>
  pivot_longer(c(start_year, end_year), values_to = "year")

# Shade the intersections explicitly because the EPS must be opaque.
overlap <- intervals |>
  transmute(start_year, end_year = lag(end_year)) |>
  filter(start_year <= end_year)

# Half a year at either end lets each band cover the whole endpoint years.
fig <- ggplot(temperature, aes(year, anomaly_c)) +
  geom_rect(data = intervals, inherit.aes = FALSE,
            aes(xmin = start_year - 0.5, xmax = end_year + 0.5,
                ymin = -Inf, ymax = Inf), fill = "#FFEDF0") +
  geom_rect(data = overlap, inherit.aes = FALSE,
            aes(xmin = start_year - 0.5, xmax = end_year + 0.5,
                ymin = -Inf, ymax = Inf), fill = "#FFDFE4") +
  geom_vline(data = boundaries, aes(xintercept = year), linewidth = 0.165) +
  geom_ribbon(aes(ymin = lower_c, ymax = upper_c),
              fill = "#DBEBF4", colour = "#4B6478", linewidth = 0.18) +
  geom_line(colour = "#1f78b4", linewidth = 0.55) +
  labs(title = "Global Temperature Anomaly (relative to 1861–1890)",
       subtitle = "with uncertainty bounds and intervals of changes in trend",
       x = "Year", y = "Temperature anomaly (°C)") +
  theme_book(base_size = 7.7) +
  theme(plot.title = element_text(face = "bold"),
        plot.subtitle = element_text(colour = "grey30"))
save_plot(here("output", "figures", "fig-1-05_temperature-intervals.pdf"), fig,
          width = 4.4, height = 3.3)

dir.create(here("output", "results"), recursive = TRUE, showWarnings = FALSE)
write_csv(intervals,
          here("output", "results", "result-1-02_trend-intervals.csv"))
print(intervals)
cat("Number of intervals:", nrow(intervals), "\n")
