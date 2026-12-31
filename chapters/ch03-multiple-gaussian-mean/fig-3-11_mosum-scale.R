# Figure 3.11 (ch3:fig:MOSUM_bw2)
# Section 3.5.1, Moving sums.
# Compare bandwidths for an isolated jump and two closely spaced jumps.
# Packages: ggplot2, here, mosum, patchwork, purrr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-3-11_mosum-scale.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(mosum)
library(patchwork)
library(purrr)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "mosum_plot.R"))

mu <- rep(c(-0.5, 0, 1, 0), c(200, 200, 25, 25)) * 1.25
x <- mu + rnorm(length(mu))
fits <- map(c(100, 50, 25), function(h) known_variance_mosum(x, h))
plots <- c(list(signal_panel(x, mu)), map(fits, mosum_panel, limits = c(0, 7)))
fig <- wrap_plots(plots, ncol = 2)
ggsave(here("output", "figures", "fig-3-11_mosum-scale.pdf"),
       fig, width = 4.6063, height = 4.6062, device = book_pdf)
