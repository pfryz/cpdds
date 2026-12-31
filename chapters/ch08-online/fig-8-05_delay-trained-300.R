# Figure 8.5 (Fig:ch8_ADD_m1000_n300)
# result-8-11
# result-8-12
# result-8-13
# result-8-14
# result-8-15
# Section 8.3.3, Comparison of FOCuS, MOSUM and Page-CUSUM.
# Compare average detection delays for a change after 300 observations.
# Packages: dplyr, focus, ggplot2, here, purrr, readr, tibble, tidyr, withr.
# Input: seeded Gaussian streams.
# Output: output/figures/fig-8-05_delay-trained-300.pdf.
# Output: output/results/result-8-11_trained-wide.csv.
# Output: output/results/result-8-14_trained-reduced.csv.
# Output: output/results/ch8-null-maxima.csv.
# Output: output/results/fig-8-05_delay-simulation.csv.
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
cache <- here("output", "results", "fig-8-05_delay-simulation.csv")
d <- online_delays("trained", 300, TRUE, eta, critical, cache)
fig <- delay_plot(d, online_grids()$trained, limits = c(0.5, 1.25),
                  log_y = FALSE)
ggsave(here("output", "figures", "fig-8-05_delay-trained-300.pdf"),
       fig, width = 4.1456, height = 2.7636, device = book_pdf)
wide <- filter(calibration, baseline == "estimated", grid == "wide")
write_csv(wide, here("output", "results",
          "result-8-11_trained-wide.csv"))
print(wide)
write_csv(critical, here("output", "results",
          "result-8-14_trained-reduced.csv"))
print(critical)
