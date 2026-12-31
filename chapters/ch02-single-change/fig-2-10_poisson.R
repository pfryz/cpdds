# Figure 2.10 (Fig:ch2-Poisson)
# result-2-23, result-2-24
# Section 2.2.1, Change in mean for count data.
# Compare the Poisson and variance-stabilised Gaussian change tests.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, withr.
# Input: simulated Poisson observations.
# Output: output/figures/fig-2-10_poisson.pdf.
# Output: output/results/result-2-23_poisson-power.csv.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(11)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

profiles <- function(x) {
  n <- length(x)
  k <- seq_len(n - 1)
  sums <- cumsum(x)
  # A zero count contributes zero to the maximised Poisson log likelihood.
  log_term <- function(count, length) count * log(pmax(count, 1) / length)
  lr <- 2 * (log_term(sums[k], k) + log_term(sums[n] - sums[k], n - k) -
               log_term(sums[n], n))
  y <- 2 * sqrt(x + 3 / 8)
  tibble(k, poisson = lr, gaussian = cusum_profile(y / sd(y))^2)
}
example <- profiles(rpois(1000, 0.1))
maxima <- function(x) {
  curves <- profiles(x)
  c(poisson = max(curves$poisson), gaussian = max(curves$gaussian))
}
calibration <- vapply(seq_len(1000), function(i) {
  maxima(with_seed(i, rpois(1000, 0.1)))
}, numeric(2))
threshold <- apply(calibration, 1, quantile, 0.95)
# The alternative follows directly after null replication 1,000 in the source.
alternative <- with_seed(1000, {
  invisible(rpois(1000, 0.1))
  vapply(seq_len(1000), function(i) {
    maxima(c(rpois(500, 0.075), rpois(500, 0.125)))
  }, numeric(2))
})
pairs <- as_tibble(t(alternative))
left <- ggplot(example, aes(k, gaussian)) +
  geom_line(aes(y = poisson), linewidth = 0.35) +
  geom_line(colour = "red", linetype = "dashed") +
  labs(x = expression(tau), y = expression(LR[tau])) +
  theme_book(8, minor_grid = FALSE)
right <- ggplot(pairs, aes(poisson, gaussian)) + geom_point(size = 0.9) +
  geom_hline(yintercept = threshold[2], colour = "blue") +
  geom_vline(xintercept = threshold[1], colour = "blue") +
  geom_abline(slope = 1, intercept = 0, colour = "red") +
  labs(x = "Poisson test statistic", y = "Gaussian test statistic") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-10_poisson.pdf"),
          left + right, width = 4.6063, height = 3.0708)
power <- tibble(method = names(threshold), threshold = unname(threshold),
                power = rowMeans(alternative > threshold))
write_csv(power, here("output", "results", "result-2-23_poisson-power.csv"))
print(power)
