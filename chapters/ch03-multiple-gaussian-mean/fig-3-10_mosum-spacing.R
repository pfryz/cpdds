# Figure 3.10 (ch3:fig:MOSUM_bw)
# Section 3.5.1, Moving sums.
# Scan two evenly spaced signals at three bandwidths.
# Packages: ggplot2, here, mosum, patchwork, purrr, tibble.
# Input: Gaussian observations with three or seven changes.
# Output: output/figures/fig-3-10_mosum-spacing.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(mosum)
library(patchwork)
library(purrr)
library(tibble)

set.seed(2)
source(here("R", "theme_book.R"))
source(here("R", "mosum_plot.R"))

noise <- rnorm(400)
means <- list(rep(c(1, 2, 1, 0), each = 100) * 1.3,
              rep(rep(c(1, 2, 1, 0), 2), each = 50) * sqrt(2) * 1.3)
x <- map(means, function(mu) mu + noise)
plots <- map2(x, means, signal_panel)
for (h in c(100, 50, 25)) {
  fits <- map(x, known_variance_mosum, h = h, criterion = "epsilon")
  plots <- c(plots, map(fits, mosum_panel, limits = c(0, 15)))
}
fig <- wrap_plots(plots, ncol = 2)
ggsave(here("output", "figures", "fig-3-10_mosum-spacing.pdf"),
       fig, width = 3.6851, height = 6.1416, device = book_pdf)
