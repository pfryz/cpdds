# Figure 8.4 (Fig:ch8_ADD_2)
# result-8-08
# result-8-09
# result-8-10
# Section 8.3.3, Comparison of FOCuS, MOSUM and Page-CUSUM.
# Compare average detection delays for a change after 300 observations.
# Packages: dplyr, focus, ggplot2, here, purrr, readr, tibble, tidyr, withr.
# Input: seeded Gaussian streams.
# Output: output/figures/fig-8-04_delay-short-grid.pdf.
# Output: output/results/result-8-08_short-grid-thresholds.csv.
# Output: output/results/result-8-10_delay-range.csv.
# Output: output/results/ch8-null-maxima.csv.
# Output: output/results/fig-8-04_delay-simulation.csv.
# Run time: several minutes uncached, seconds with the saved simulations.

library(dplyr)
library(focus)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)
library(tidyr)
library(withr)

set.seed(1)
source(here("R", "online_gaussian.R"))
source(here("R", "online_delays.R"))
source(here("R", "theme_book.R"))

calibration <- gaussian_calibration()
critical <- filter(calibration, baseline == "known", grid == "short")
eta <- exp(seq(log(0.1 / sqrt(2)), log(3.2 * sqrt(2)),
               length.out = 25))
cache <- here("output", "results", "fig-8-04_delay-simulation.csv")
d <- online_delays("short", 300, FALSE, eta, critical, cache)
fig <- delay_plot(d, online_grids()$short, limits = c(0.9, 2.0), log_y = FALSE)
ggsave(here("output", "figures", "fig-8-04_delay-short-grid.pdf"),
       fig, width = 4.1456, height = 2.7636, device = book_pdf)
write_csv(critical, here("output", "results",
          "result-8-08_short-grid-thresholds.csv"))
print(critical)
wide <- pivot_wider(d[c("eta", "method", "add")], names_from = method,
                    values_from = add)
# Save every connected run of sampled shifts where Page-CUSUM is faster.
faster <- wide$page < wide$focus
runs <- rle(faster)
ends <- cumsum(runs$lengths)
starts <- ends - runs$lengths + 1L
intervals <- tibble(lower = wide$eta[starts[runs$values]],
                    upper = wide$eta[ends[runs$values]])
write_csv(intervals, here("output", "results",
          "result-8-10_delay-range.csv"))
print(intervals)
