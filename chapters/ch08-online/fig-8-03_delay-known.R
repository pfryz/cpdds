# Figure 8.3 (Fig:ch8_ADD_1)
# result-8-05
# result-8-06
# result-8-07
# Section 8.3.3, Comparison of FOCuS, MOSUM and Page-CUSUM.
# Compare average detection delays for a change after 300 observations.
# Packages: dplyr, focus, ggplot2, here, purrr, readr, tibble, tidyr, withr.
# Input: seeded Gaussian streams.
# Output: output/figures/fig-8-03_delay-known.pdf.
# Output: output/results/result-8-05_known-thresholds.csv.
# Output: output/results/ch8-null-maxima.csv.
# Output: output/results/fig-8-03_delay-simulation.csv.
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
critical <- filter(calibration, baseline == "known", grid == "wide")
eta <- exp(seq(log(0.1 / sqrt(2)), log(3.2 * sqrt(2)),
               length.out = 37))
cache <- here("output", "results", "fig-8-03_delay-simulation.csv")
d <- online_delays("wide", 300, FALSE, eta, critical, cache)
fig <- delay_plot(d, online_grids()$wide, limits = NULL, log_y = TRUE)
ggsave(here("output", "figures", "fig-8-03_delay-known.pdf"),
       fig, width = 4.1456, height = 2.7636, device = book_pdf)
write_csv(critical, here("output", "results",
          "result-8-05_known-thresholds.csv"))
print(critical)
