# Figure 4.13 (ch4:fig:not)
# Section 4.2.1, Binary segmentation: A warning.
# Locate the strongest single-knot contrast on a two-knot trapezoid.
# Packages: ggplot2, here, patchwork, purrr, tibble.
# Input: noiseless trapezoid.
# Output: output/figures/fig-4-13_not-contrasts.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "slope_contrast.R"))

x <- c(1:100, rep(100, 100), 100:1)
time <- seq_along(x)
# Project the hinge off the intercept and the linear trend, as in Section 2.2.
contrast_vector <- function(tau) {
  v <- -lm.fit(cbind(1, time), pmax(time - tau, 0))$residuals
  v / sqrt(sum(v^2))
}
candidates <- c(50, 100, 150, 200, 250)
curves <- map(candidates, function(tau) {
  tibble(time, value = contrast_vector(tau), tau = factor(tau, candidates))
}) |> list_rbind()
score <- c(0, -slope_contrast(x), 0)
knots <- which(diff(x, differences = 2) != 0) + 1L
peak <- which(abs(score - max(score)) < 1e-9)
d <- tibble(time, x, score)
style <- theme_book(7, minor_grid = FALSE)
p1 <- ggplot(d, aes(time, x)) + geom_line() + labs(x = "Time", y = "Value") +
  style
# Each contrast has a distinct symbol at its knot and in the key.
knots_plot <- curves[curves$time == candidates[curves$tau], ]
colours <- c("#30123B", "#117DAC", "#428323", "#C45209", "#7A0403")
p2 <- ggplot(curves, aes(time, value, colour = tau)) +
  geom_line(aes(linetype = tau), linewidth = 0.41, show.legend = FALSE) +
  scale_linetype_manual(values = c("solid", "44", "13", "72", "4212"),
                        name = expression(tau), guide = "none") +
  geom_point(data = knots_plot, aes(shape = tau), size = 1.5) +
  scale_colour_manual(values = colours, name = expression(tau)) +
  scale_shape_manual(values = c(16, 17, 15, 18, 8), name = expression(tau)) +
  scale_y_continuous(labels = \(x) sub("^-", "\u2212", sprintf("%.1f", x))) +
  coord_cartesian(ylim = c(-0.25, 0.1)) + labs(x = "Time", y = expression(v)) +
  guides(colour = guide_legend(nrow = 1), shape = guide_legend(nrow = 1)) +
  style + theme(legend.position = "bottom",
                legend.key.width = grid::unit(0.1, "in"),
                legend.text = element_text(size = 5))
p3 <- ggplot(d, aes(time, score)) + geom_line() +
  geom_vline(xintercept = knots, colour = "red") +
  geom_vline(xintercept = peak, colour = "blue", linetype = 2) +
  labs(x = "Time", y = "Contrast") + style
fig <- p1 | p2 | p3
save_plot(here("output", "figures", "fig-4-13_not-contrasts.pdf"),
          fig, width = 4.6063, height = 2.3232)
