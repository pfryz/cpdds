# Figure 2.11 (Fig:ch2-MeanVar)
# result-2-25, result-2-26, result-2-27
# Section 2.2.3, Change in mean and variance.
# Estimate null thresholds and the locations of significant variance splits.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian noise.
# Output: output/figures/fig-2-11_mean-variance.pdf.
# Output: output/results/result-2-25_minimum-length-proportion.csv.
# Output: output/results/result-2-26_minimum-length-thresholds.csv.
# Run time: a few seconds.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

n <- 1000
tau <- 2:(n - 2)
trimmed <- tau >= 10 & tau <= n - 10
profile <- function(x) {
  sums <- cumsum(x)
  squares <- cumsum(x^2)
  # In each segment maximise over its own mean and variance.
  log_cost <- function(size, total, sq) {
    size * log(sq / size - (total / size)^2)
  }
  log_cost(n, sums[n], squares[n]) -
    log_cost(tau, sums[tau], squares[tau]) -
    log_cost(n - tau, sums[n] - sums[tau], squares[n] - squares[tau])
}
calibration <- vapply(seq_len(1000), function(i) {
  lr <- profile(rnorm(n))
  c(lr[1], lr[match(500, tau)], max(lr), max(lr[trimmed]))
}, numeric(4))
thresholds <- tibble(min_length = c(2, 10),
                     threshold = apply(calibration[3:4, ], 1, quantile, 0.95))
qq <- tibble(reference = sort(rchisq(1000, 2)), edge = sort(calibration[1, ]),
             middle = sort(calibration[2, ]))
accepted <- integer(1000)
i <- 0L
while (i < length(accepted)) {
  lr <- profile(rnorm(n))
  split <- which.max(lr)
  if (lr[split] > thresholds$threshold[1]) {
    i <- i + 1L
    accepted[i] <- tau[split]
  }
}
left <- ggplot(qq, aes(reference, edge)) + geom_point(size = 0.6) +
  geom_point(aes(y = middle), colour = "red", size = 0.85, shape = 1) +
  geom_abline() +
  labs(x = expression(chi[2]^2), y = expression(LR[tau])) +
  theme_book(8, minor_grid = FALSE)
right <- ggplot(tibble(accepted), aes(accepted, after_stat(density))) +
  geom_histogram(binwidth = 1, fill = "white", colour = "black",
                 linewidth = 0.2) +
  labs(x = expression(hat(tau)), y = "Frequency") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-11_mean-variance.pdf"),
          left + right, width = 4.6063, height = 3.0708)
edges <- tibble(proportion = mean(accepted %in% c(2, n - 2)))
folder <- here("output", "results")
write_csv(edges, file.path(folder, "result-2-25_minimum-length-proportion.csv"))
write_csv(thresholds,
          file.path(folder, "result-2-26_minimum-length-thresholds.csv"))
print(edges)
print(thresholds)
