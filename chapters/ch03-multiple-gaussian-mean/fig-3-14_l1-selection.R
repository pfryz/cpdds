# Figure 3.14 (ch3:fig:L1)
# Section 3.6, Penalising total variation.
# Compare two monotone fits with the same total variation.
# Packages: ggplot2, here, Iso, patchwork, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-3-14_l1-selection.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(Iso)
library(patchwork)
library(tibble)

set.seed(8)
source(here("R", "theme_book.R"))

x <- (rnorm(200) + rep(c(0, 2), each = 100))[51:150]
ends <- c(mean(x[1:50]), mean(x[51:100]))
step <- rep(ends, each = 50)
# Fix the endpoint levels while fitting the central observations by isotonic
# regression. Both candidate fits then pay the same total-variation penalty.
middle <- pmin(ends[2], pmax(ends[1], Iso::pava(x[41:60])))
stairs <- c(rep(ends[1], 40), middle, rep(ends[2], 40))
stopifnot(isTRUE(all.equal(sum(abs(diff(step))), sum(abs(diff(stairs))))),
          sum((x - stairs)^2) < sum((x - step)^2))
panel <- function(fit) {
  d <- tibble(time = seq_along(x), x, fit)
  ggplot(d, aes(time, x)) + geom_line(linewidth = 0.35) +
    scale_y_continuous(labels = book_ticks) +
    geom_segment(aes(x = time - 0.5, xend = time + 0.5, y = fit, yend = fit),
                 colour = "red", linewidth = 0.55) +
    labs(x = "Time", y = NULL) + theme_book(8, minor_grid = FALSE)
}
fig <- panel(step) + panel(stairs)
save_plot(here("output", "figures", "fig-3-14_l1-selection.pdf"),
          fig, width = 4.6063, height = 3.0708)
