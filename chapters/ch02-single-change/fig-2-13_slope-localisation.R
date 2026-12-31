# Figure 2.13 (Fig:ch2-slope2)
# result-2-28
# Section 2.2.4, Change in slope.
# Compare one-knot and two-knot slope contrasts on the same noise path.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian noise.
# Output: output/figures/fig-2-13_slope-localisation.pdf.
# Output: output/results/result-2-28_noiseless-slope.csv.
# Run time: a few seconds.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))

source(here("R", "slope_contrast.R"))
x <- rnorm(1000)
one <- c(1:500, 499:0) / 600
two <- c(1:400, rep(400, 200), 399:0) / 200
draw_path <- function(mu) {
  d <- tibble(time = seq_along(mu), observed = mu + x, mu)
  ggplot(d, aes(time, observed)) + geom_line(linewidth = 0.3) +
    scale_y_continuous(labels = book_ticks) +
    geom_line(aes(y = mu), colour = "red", linewidth = 0.73) +
    labs(x = "Time", y = NULL) + theme_book(8, minor_grid = FALSE)
}
draw_contrast <- function(mu, knots) {
  d <- tibble(tau = 2:999, observed = abs(slope_contrast(x + mu)),
              expected = abs(slope_contrast(mu)))
  ggplot(d, aes(tau, observed)) + geom_line(linewidth = 0.35) +
    geom_line(aes(y = expected), colour = "red", linewidth = 0.73) +
    geom_vline(xintercept = knots, colour = "blue", linetype = 2) +
    labs(x = expression(tau), y = expression(abs(v^T * X))) +
  theme_book(8, minor_grid = FALSE)
}
fig <- (draw_path(one) + draw_path(two)) /
  (draw_contrast(one, 500) + draw_contrast(two, c(400, 600)))
save_plot(here("output", "figures", "fig-2-13_slope-localisation.pdf"),
          fig, width = 4.6063, height = 4.6062)
peak <- tibble(tau = (2:999)[which.max(abs(slope_contrast(two)))])
write_csv(peak, here("output", "results", "result-2-28_noiseless-slope.csv"))
print(peak)
