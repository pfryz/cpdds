# Figure 4.1 (Fig:ch4-FPOP)
# Section 4.1.2, The FPOP family of algorithms.
# Show how a new change and a new observation update the lower envelope.
# Packages: dplyr, ggplot2, here, patchwork, purrr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-01_fpop.pdf.
# Run time: a second.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "fpop_quadratics.R"))

x <- rnorm(100)
beta <- 2 * log(length(x))
q <- add_observation(fpop_quadratics(x, beta), rnorm(1))
new_q <- prune_quadratics(q, beta, 101)
level <- min(q$cost) + beta

panel <- function(q, colours, show_all = FALSE, horizontal = FALSE) {
  q <- mutate(q, lo = pmax(-3.2, lo), hi = pmin(2, hi), ink = colours)
  # Use the same pattern on a quadratic and the interval where it wins.
  q$pattern <- c("solid", "42", "13", "4212")
  curves <- function(full) {
    map(seq_len(nrow(q)), function(i) {
      theta <- if (full) seq(-3.2, 2, length.out = 1000) else
        seq(q$lo[i], q$hi[i], length.out = 500)
      tibble(theta, value = q$a[i] * (theta - q$mu[i])^2 + q$cost[i],
             interval = i, ink = q$ink[i], pattern = q$pattern[i])
    }) |> list_rbind()
  }
  p <- ggplot() + coord_cartesian(xlim = c(-3.2, 2), ylim = c(80, 96))
  if (show_all) {
    p <- p + geom_line(aes(theta, value, group = interval), data = curves(TRUE))
  }
  p <- p + geom_line(aes(theta, value, group = interval, colour = ink,
                         linetype = pattern),
                     data = curves(FALSE), linewidth = 0.6) +
    geom_segment(aes(x = lo, xend = hi, y = 80, yend = 80, colour = ink,
                     linetype = pattern),
                 data = q, linewidth = 0.85) + scale_colour_identity() +
    scale_x_continuous(labels = book_ticks) +
    scale_linetype_identity() +
    labs(x = expression(theta), y = expression(Q[s*","*lambda](theta))) +
    theme_book(8, minor_grid = FALSE)
  if (horizontal) p <- p + geom_hline(yintercept = level)
  p
}
before <- c("darkgreen", "#1677AB", "red", "blue")
after <- c("black", "#1677AB", "red", "#858585")
top <- panel(q, before, show_all = TRUE) | panel(q, before, horizontal = TRUE)
fig <- top / (panel(new_q, after) | panel(add_observation(new_q, -0.1), after))
save_plot(here("output", "figures", "fig-4-01_fpop.pdf"),
          fig, width = 4.6063, height = 4.6062)
