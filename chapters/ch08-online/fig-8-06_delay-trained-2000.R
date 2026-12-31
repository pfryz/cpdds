# Figure 8.6 (Fig:ch8_ADD_m1000_n2000)
# Section 8.3.3, Comparison of FOCuS, MOSUM and Page-CUSUM.
# Compare average detection delays for a change after 2000 observations.
# Packages: dplyr, focus, ggplot2, here, purrr, readr, tibble, tidyr, withr.
# Input: seeded Gaussian streams.
# Output: output/figures/fig-8-06_delay-trained-2000.pdf.
# Output: output/results/ch8-null-maxima.csv.
# Output: output/results/fig-8-06_delay-simulation.csv.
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
critical <- filter(calibration, baseline == "estimated", grid == "trained")
eta <- exp(seq(log(0.1 * sqrt(2)), log(3.2 * sqrt(2)),
               length.out = 26))
cache <- here("output", "results", "fig-8-06_delay-simulation.csv")
d <- online_delays("trained", 2000, TRUE, eta, critical, cache)
fig <- delay_plot(d, online_grids()$trained, limits = c(0.9, 2.1),
                  log_y = FALSE)
ggsave(here("output", "figures", "fig-8-06_delay-trained-2000.pdf"),
       fig, width = 4.1456, height = 2.7636, device = book_pdf)
