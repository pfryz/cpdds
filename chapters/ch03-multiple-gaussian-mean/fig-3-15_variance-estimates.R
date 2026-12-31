# Figure 3.15 (ch3:fig:sig_est)
# result-3-18
# result-3-19
# result-3-20
# result-3-22
# result-3-23
# result-3-24
# result-3-25
# result-3-26
# result-3-27
# result-3-28
# Section 3.7, Estimating the noise variance.
# Fit Gaussian and Laplace signals by PELT under different scale estimates.
# Packages: changepoint, dplyr, ggplot2, here, patchwork, purrr, readr, tibble,
# withr.
# Input: 100 simulated Gaussian and Laplace samples per noise law.
# Output: output/figures/fig-3-15_variance-estimates.pdf.
# Output: output/results/result-3-18_mad-gaussian.csv.
# Output: output/results/result-3-19_mad-laplace.csv.
# Output: output/results/result-3-22_laplace-realisation.csv.
# Output: output/results/result-3-23_variance-detection.csv.
# Output: output/results/result-3-25_oracle-detection.csv.
# Output: output/results/result-3-26_mean-count.csv.
# Output: output/results/result-3-28_residual-variance.csv.
# Run time: a few seconds.

library(changepoint)
library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "theme_book.R"))

mu <- rep(c(0, 2, 0), each = 100)
n <- length(mu)
generate <- function(i) with_seed(i, {
  gaussian <- mu + rnorm(n)
  laplace <- mu + rexp(n) * sample(c(-1, 1), n, replace = TRUE) / sqrt(2)
  list(gaussian = gaussian, laplace = laplace)
})
fit_mean <- function(x, variance) {
  fit <- cpt.mean(x, penalty = "Manual", pen.value = 2 * variance * log(n),
                  method = "PELT")
  cpts(fit)
}
simulate <- function(i) {
  x <- generate(i)
  mad_g <- mad(diff(x$gaussian))^2 / 2
  mad_l <- mad(diff(x$laplace))^2 / 2
  median_fit <- map_dbl(seq_len(n), function(t) {
    median(x$laplace[max(1, t - 32):min(n, t + 32)])
  })
  residual_var <- var(x$laplace - median_fit)
  oracle_locations <- fit_mean(x$laplace, 1)
  residual <- fit_mean(x$laplace, residual_var)
  tibble(i, mad_g, mad_l, residual_var,
         gaussian = length(fit_mean(x$gaussian, mad_g)),
         laplace = length(fit_mean(x$laplace, mad_l)),
         oracle = length(oracle_locations),
         same = identical(oracle_locations, residual))
}
runs <- map(seq_len(100), simulate) |> list_rbind()
one <- runs[1, ]
x <- generate(1)
fitted_mean <- function(x, tau) {
  group <- cumsum(seq_along(x) %in% (tau + 1L))
  ave(x, group)
}
panel <- function(x, variance, show_oracle = FALSE) {
  d <- tibble(time = seq_len(n), x, fit = fitted_mean(x, fit_mean(x, variance)))
  p <- ggplot(d, aes(time, x)) + geom_line(linewidth = 0.35) +
    scale_y_continuous(labels = book_ticks) +
    geom_segment(aes(x = time - 0.5, xend = time + 0.5, y = fit, yend = fit),
                 colour = "red", linewidth = 0.55)
  if (show_oracle) {
    d$oracle <- fitted_mean(x, fit_mean(x, 1))
    # Draw each constant stretch at once so the dashes continue across it.
    stretches <- d |>
      group_by(run = consecutive_id(oracle)) |>
      summarise(start = min(time) - 0.5, end = max(time) + 0.5,
                oracle = first(oracle))
    p <- p + geom_segment(aes(x = start, xend = end,
                              y = oracle, yend = oracle), data = stretches,
                          colour = "#004A23", linewidth = 1, linetype = "32")
  }
  p + labs(x = "Time", y = NULL) + theme_book(8, minor_grid = FALSE)
}
fig <- panel(x$gaussian, one$mad_g) + panel(x$laplace, one$mad_l, TRUE)
save_plot(here("output", "figures", "fig-3-15_variance-estimates.pdf"),
          fig, width = 4.6063, height = 3.0708)
folder <- here("output", "results")
outputs <- list(
  "result-3-18_mad-gaussian.csv" = select(one, variance = mad_g),
  "result-3-19_mad-laplace.csv" = select(one, mad_l, residual_var),
  "result-3-22_laplace-realisation.csv" = select(one, changes = oracle),
  "result-3-23_variance-detection.csv" = summarise(runs,
    gaussian = sum(gaussian == 2), laplace = sum(laplace == 2)),
  "result-3-25_oracle-detection.csv" = summarise(runs,
    correct = sum(oracle == 2)),
  "result-3-26_mean-count.csv" = summarise(runs, mad = mean(laplace),
                                           oracle = mean(oracle)),
  "result-3-28_residual-variance.csv" = summarise(runs, identical = sum(same))
)
iwalk(outputs, function(table, file) write_csv(table, file.path(folder, file)))
print(outputs)
