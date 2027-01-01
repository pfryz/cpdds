# Figure 4.3 (Fig:ch4-Qfunctions)
# Section 4.1.2, The FPOP family of algorithms.
# Compare functions obtained by restricting the preceding mean.
# Packages: ggplot2, here, patchwork, purrr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-03_constrained-costs.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(tibble)

set.seed(2)
source(here("R", "theme_book.R"))
source(here("R", "fpop_quadratics.R"))

x <- rnorm(100)
q <- fpop_quadratics(x, 2 * log(length(x)))
theta <- seq(-2, 1, length.out = 500)
cost <- map_dbl(theta, function(b) min(q$a * (b - q$mu)^2 + q$cost))
# Include jumps of exactly 0.5 in the constrained minimum.
minimum_jump <- map_dbl(theta, function(b) min(cost[abs(theta - b) >= 0.5]))
d <- tibble(theta, cost, increasing = cummin(cost), minimum_jump)
base <- ggplot(d, aes(theta, cost)) + geom_line(linewidth = 0.8) +
  scale_x_continuous(labels = book_ticks) +
  labs(x = expression(theta), y = NULL) + theme_book(8, minor_grid = FALSE)
fig <- (base + geom_line(aes(y = increasing), colour = "red", linetype = 2)) |
  (base + geom_line(aes(y = minimum_jump), colour = "blue", linetype = 2))
save_plot(here("output", "figures", "fig-4-03_constrained-costs.pdf"),
          fig, width = 4.6063, height = 3.0708)
