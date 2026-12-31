# Figure 7.3 (ch7:fig-power_thresholds)
# Section 7.3, Thresholding approaches.
# Estimate power for mixture likelihood, SBS and the sparse SUBSET statistic.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, tidyr, withr.
# Input: simulated Gaussian CUSUM statistics.
# Output: output/figures/fig-7-03_threshold-power.pdf.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(tidyr)
library(withr)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "mixture_tests.R"))

p <- 100
p0 <- 0.01
null <- aggregate_cusums(normal_cusums(p), p0)
critical <- apply(null, 2, quantile, 0.99)
z <- normal_cusums(p, 100000)
panel <- function(d, heterogeneous) {
  # The source draws the direction after the final power replicate each time.
  direction <- if (heterogeneous) {
    withr::with_seed(101000, {rnorm(p); rnorm(d)})
  } else {
    rep(1, d)
  }
  direction <- direction / sqrt(sum(direction^2))
  baseline <- aggregate_cusums(z[-seq_len(d), , drop = FALSE], p0)
  power <- map(seq(0.1, 10, by = 0.1), function(eta) {
    shifted <- z[seq_len(d), , drop = FALSE] + eta * direction
    score <- baseline + aggregate_cusums(shifted, p0)
    rates <- colMeans(sweep(score, 2, critical, ">"))
    tibble(eta, method = names(rates), power = unname(rates))
  }) |> list_rbind()
  ggplot(power, aes(eta, power, colour = method, linetype = method)) +
    geom_line(aes(linewidth = method)) +
    scale_linewidth_manual(values = c(mixture = 0.4, sbs = 0.5, subset = 0.75),
                           guide = "none") +
    scale_linetype_manual(values = c(mixture = 1, sbs = 2, subset = 3),
                          guide = "none") +
    scale_colour_manual(values = c(mixture = "black", sbs = "red",
                                    subset = "#117634"), guide = "none") +
    labs(x = expression(eta), y = "Power", title = paste("d =", d)) +
    theme_book(8)
}
sizes <- c(2, 5, 25)
plots <- c(map(sizes, panel, FALSE), map(sizes, panel, TRUE))
fig <- wrap_plots(plots, nrow = 2)
save_plot(here("output", "figures", "fig-7-03_threshold-power.pdf"),
          fig, width = 4.6063, height = 3.8385)
