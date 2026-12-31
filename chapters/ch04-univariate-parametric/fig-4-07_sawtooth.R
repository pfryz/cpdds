# Figure 4.7 (Fig:ch4-tf1)
# result-4-02
# result-4-03
# result-4-04
# result-4-05
# Section 4.1.4, L1 relaxations.
# Compare penalised piecewise-linear fits with trend filtering.
# Packages: cpop, dplyr, genlasso, ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-07_sawtooth.pdf.
# Output: output/results/fig-4-07_cpop-errors.csv.
# Output: output/results/result-4-02_sawtooth-model-size.csv.
# Output: output/results/result-4-04_sawtooth-timings.csv.
# Run time: one to three minutes.

library(cpop)
library(dplyr)
library(genlasso)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(2)
source(here("R", "theme_book.R"))
source(here("R", "trend_filter.R"))

n <- 1200
mu <- sawtooth_mean()
y <- mu + rnorm(n)
start <- Sys.time()
bic <- cpop(y, beta = 2 * log(n), sd = 1)
bic_time <- as.numeric(difftime(Sys.time(), start, units = "secs"))
start <- Sys.time()
linear <- trendfilter(y, ord = 1, minlam = 4)
tf_time <- as.numeric(difftime(Sys.time(), start, units = "secs"))
timings <- tibble(method = c("CPOP", "trend filtering"),
                  seconds = c(bic_time, tf_time))
print(timings)
write_csv(timings, here("output", "results",
                       "result-4-04_sawtooth-timings.csv"))
l0 <- cpop_errors(y, mu, "fig-4-07_cpop-errors.csv")
l1 <- trend_errors(linear, mu, 1)
errors <- bind_rows(cpop = l0, linear = l1,
                    .id = "method")
best <- slice_min(errors, mse, n = 1, with_ties = FALSE, by = method)
print(best)
write_csv(select(best, method, changes, mse), here("output", "results",
          "result-4-02_sawtooth-model-size.csv"))
first <- trend_panel(y, mu, estimate(bic)$y_hat)
second <- trend_panel(y, mu, linear$fit[, which.min(l1$mse)])
correct <- filter(l1, changes == 11)
third <- trend_panel(y, mu, linear$fit[, correct$index[which.min(correct$mse)]])
fourth <- trend_error_plot(errors, 75) +
  geom_vline(xintercept = 11, colour = "blue", linetype = 2)
fig <- (first | second) / (third | fourth)
ggsave(here("output", "figures", "fig-4-07_sawtooth.pdf"),
       fig, width = 4.6063, height = 4.6062, device = book_pdf)
