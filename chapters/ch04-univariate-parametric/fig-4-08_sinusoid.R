# Figure 4.8 (Fig:ch4-tf2)
# result-4-06
# Section 4.1.4, L1 relaxations.
# Compare penalised piecewise-linear fits with trend filtering.
# Packages: cpop, dplyr, genlasso, ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-08_sinusoid.pdf.
# Output: output/results/fig-4-08_cpop-errors.csv.
# Output: output/results/result-4-06_sinusoid-count.csv.
# Run time: one to three minutes.

library(cpop)
library(dplyr)
library(genlasso)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "trend_filter.R"))

n <- 1200
mu <- 2 * sin(seq_len(n) * 11 * pi / n) + 2
y <- mu + rnorm(n)
bic <- cpop(y, beta = 2 * log(n), sd = 1)
linear <- trendfilter(y, ord = 1, minlam = 4)
quadratic <- trendfilter(y, ord = 2, minlam = 4)
l0 <- cpop_errors(y, mu, "fig-4-08_cpop-errors.csv")
l1 <- trend_errors(linear, mu, 1)
l2 <- trend_errors(quadratic, mu, 2)
errors <- bind_rows(cpop = l0, linear = l1, quadratic = l2, .id = "method")
best <- slice_min(errors, mse, n = 1, with_ties = FALSE, by = method)
print(best)
write_csv(select(best, method, changes, mse), here("output", "results",
          "result-4-06_sinusoid-count.csv"))
first <- trend_panel(y, mu, estimate(bic)$y_hat)
second <- trend_panel(y, mu, linear$fit[, which.min(l1$mse)])
third <- trend_panel(y, mu, quadratic$fit[, which.min(l2$mse)])
fourth <- trend_error_plot(errors, 81)
fig <- (first | second) / (third | fourth)
ggsave(here("output", "figures", "fig-4-08_sinusoid.pdf"),
       fig, width = 4.6063, height = 4.6062, device = book_pdf)
