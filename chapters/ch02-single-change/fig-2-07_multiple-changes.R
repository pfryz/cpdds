# Figure 2.7 (Fig:ch2-mult)
# Section 2.1.4, Detecting a single change when there are multiple
# change-points.
# Compare scanning the full series with scanning its first two segments.
# Packages: ggplot2, here, patchwork, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-2-07_multiple-changes.pdf.
# Run time: a few seconds.

library(ggplot2)
library(here)
library(patchwork)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

mu <- rep(0.8 * c(1, 0, 0.25, 0.75), each = 100)
x <- mu + rnorm(length(mu))
observations <- tibble(t = seq_along(x), x, mu)
left <- ggplot(observations, aes(t, x)) + geom_line(linewidth = 0.35) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(aes(y = mu), colour = "red", linewidth = 0.7) +
  labs(x = "Time", y = NULL) + theme_book(7, minor_grid = FALSE)
profile <- function(end, changes) {
  i <- seq_len(end)
  curves <- tibble(t = seq_len(end - 1), lr = cusum_profile(x[i])^2,
                   expected = 1 + cusum_profile(mu[i])^2)
  ggplot(curves, aes(t, lr)) + geom_line(linewidth = 0.35) +
    geom_line(aes(y = expected), colour = "red", linewidth = 0.73) +
    geom_vline(xintercept = changes, colour = "blue", linetype = 2) +
    coord_cartesian(ylim = c(0, 32)) +
    labs(x = expression(tau), y = expression(LR[tau])) +
  theme_book(7, minor_grid = FALSE)
}
middle <- profile(400, c(100, 200, 300))
right <- profile(200, 100)
save_plot(here("output", "figures", "fig-2-07_multiple-changes.pdf"),
          left + middle + right, width = 4.6063, height = 2.3031)
