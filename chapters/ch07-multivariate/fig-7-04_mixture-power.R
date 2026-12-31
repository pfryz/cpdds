# Figure 7.4 (ch7:fig-power_mixture)
# Section 7.3, Thresholding approaches.
# Calibrate mixture tests for three choices of the affected fraction.
# Packages: dplyr, ggplot2, here, Iso, purrr, readr, tibble, withr.
# Input: seeded Gaussian CUSUM statistics.
# Output: output/figures/fig-7-04_mixture-power.pdf.
# Output: output/results/fig-7-04_mixture-power.csv.
# Run time: under a minute.

library(dplyr)
library(ggplot2)
library(here)
library(Iso)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "mixture_tests.R"))

sizes <- c(seq(10, 50, 10), seq(100, 250, 50), seq(300, 1000, 100), 2500, 5000)
cache <- here("output", "results", "fig-7-04_mixture-power.csv")
if (!file.exists(cache)) {
  power <- map(sizes, function(p) {
    null <- normal_cusums(p)
    z <- normal_cusums(p, 100000)
    map(c(2, 10, 50)[c(2, 10, 50) <= p], function(d) {
      fractions <- c(matched = d / p, fixed = 0.25, sparse = 1 / p)
      imap(fractions, function(p0, rule) {
        critical <- quantile(colSums(mixture_lr(null, p0)), 0.99)
        changed <- z[seq_len(d), , drop = FALSE]
        fixed <- colSums(mixture_lr(z[-seq_len(d), , drop = FALSE], p0))
        loss <- function(eta) {
          score <- fixed + colSums(mixture_lr(changed + eta / sqrt(d), p0))
          power <- mean(score > critical)
          (power - 0.5)^2 + sign(power - 0.5) * eta / 10000
        }
        search <- optimise(loss, c(1, 6) * d^(1 / 4))
        tibble(p, d, rule, p0, eta = search$minimum)
      }) |> list_rbind()
    }) |> list_rbind()
  }) |> list_rbind()
  temp <- tempfile(tmpdir = dirname(cache))
  write_csv(power, temp)
  stopifnot(file.rename(temp, cache))
}
power <- read_csv(cache, show_col_types = FALSE) |> arrange(d, rule, p) |>
  mutate(smoothed = Iso::pava(eta), .by = c(d, rule))
fig <- ggplot(power, aes(p, smoothed, colour = factor(d), linetype = rule)) +
  geom_line(linewidth = 0.4) +
  geom_point(aes(shape = factor(d)), size = 1.05) +
  scale_shape_manual(values = c(16, 18, 4), guide = "none") +
  scale_x_log10() + coord_cartesian(ylim = c(0, 15.2)) +
  scale_colour_manual(values = c("black", "red", "#117634"), guide = "none") +
  scale_linetype_manual(values = c(matched = "solid", fixed = "dashed",
                                   sparse = "dotted"), guide = "none") +
  labs(x = "p", y = expression(eta)) + theme_book(8)
save_plot(here("output", "figures", "fig-7-04_mixture-power.pdf"),
          fig, width = 4.1456, height = 2.7636)
