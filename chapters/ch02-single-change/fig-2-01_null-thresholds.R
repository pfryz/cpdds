# Figure 2.1 (Fig:ch2-1), Section 2.1.2, Properties of the test.
# Compare three null calibrations and locate spurious changes.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, tidyr.
# Input: simulated independent Gaussian noise.
# Outputs: output/figures/fig-2-01_null-thresholds.pdf and
# output/results/fig-2-01_null-maxima.csv (50,000 maxima and locations).
# Run time: about four minutes from scratch, seconds with the supplied CSV.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))
sizes <- 10^(2:6)
cache <- here("output", "results", "fig-2-01_null-maxima.csv")
if (!file.exists(cache)) {
  simulate_size <- function(n) {
    tau <- seq_len(n - 1L)
    fraction <- tau / n
    weight <- sqrt(n / (tau * (n - tau)))
    maxima <- map(seq_len(10000), function(i) {
      sums <- cumsum(rnorm(n))
      cusum <- (sums[tau] - fraction * sums[n]) * weight
      split <- which.max(abs(cusum))
      c(lr = cusum[split]^2, split = split)
    })
    values <- do.call(rbind, maxima)
    tibble(n, replicate = seq_len(nrow(values)), lr = values[, "lr"],
           split = as.integer(values[, "split"]))
  }
  draws <- list_rbind(map(sizes, simulate_size))
  dir.create(dirname(cache), recursive = TRUE, showWarnings = FALSE)
  tmp <- tempfile(tmpdir = dirname(cache))
  write_csv(draws, tmp)
  stopifnot(file.rename(tmp, cache))
}
draws <- read_csv(cache, show_col_types = FALSE)
stopifnot(all(table(factor(draws$n, levels = sizes)) == 10000L))

prob <- c(0.95, 0.99, 0.999)
thresholds <- draws |>
  group_by(n) |>
  reframe(probability = prob, simulated = quantile(lr, prob, names = FALSE))
a <- 1 / sqrt(2 * log(log(thresholds$n)))
b <- 1 / a + a * log(log(log(thresholds$n))) / 2
thresholds <- thresholds |>
  mutate(gumbel = (b - a * log(-log(probability) * sqrt(pi) / 2))^2,
         yao = (a * (log(log(log(n))) + log(2)) +
                  qnorm(probability^(1 / (2 * log(n / 2)))))^2) |>
  pivot_longer(simulated:yao, names_to = "method", values_to = "threshold")

left <- ggplot(thresholds, aes(n, threshold, linetype = method,
                               colour = factor(probability))) +
  geom_line(linewidth = 0.35) +
  geom_point(aes(shape = factor(probability)), size = 1.15) +
  scale_shape_manual(values = c(15, 16, 17)) +
  geom_line(data = tibble(n = sizes), aes(n, 2 * log(n)), inherit.aes = FALSE,
            colour = "#1677AB", linewidth = 0.65, linetype = "dotdash") +
  scale_linetype_manual(values = c(simulated = 1, gumbel = 2, yao = 3)) +
  scale_colour_manual(values = c("black", "red", "#117634")) +
  scale_x_log10() + coord_cartesian(ylim = c(0, 35)) +
  labs(x = "n", y = "Threshold") + theme_book(8, minor_grid = FALSE) +
  theme(legend.position = "none")

# The authors used LR > 2 for the locations in this panel.
locations <- filter(draws, n == 10000, lr > 2)
right <- ggplot(locations, aes(split / n, after_stat(density))) +
  geom_histogram(binwidth = 0.01, colour = "black", fill = "white",
                 linewidth = 0.25) +
  labs(x = "Proportion along time series", y = "Density") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-01_null-thresholds.pdf"),
          left + right, width = 4.1456, height = 2.7636)
