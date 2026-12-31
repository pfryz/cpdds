# Figure 2.2 (Fig:ch2-2)
# result-2-01, result-2-02, result-2-03
# Section 2.1.2, Properties of the test.
# Calibrate trimmed scans and evaluate the midpoint power bound.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, tidyr.
# Input: simulated noise and the cached null draws from Figure 2.1.
# Output: output/figures/fig-2-02_minimum-length.pdf.
# Output: output/results/result-2-01_sample-size.csv.
# Output: output/results/result-2-02_power-bound.csv.
# Run time: a few minutes.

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

sizes <- c(100, 1000, 10000)
proportions <- (0:25) / 100
simulate_thresholds <- function(n) {
  k <- seq_len(n - 1L)
  weight <- sqrt(n / (k * (n - k)))
  min_length <- pmax(1L, as.integer(proportions * n))
  # A reverse running maximum covers all successively smaller search sets.
  half <- seq_len(n / 2)
  simulate <- function(i) {
    sums <- cumsum(rnorm(n))
    lr <- ((sums[k] - k / n * sums[n]) * weight)^2
    symmetric <- pmax(lr[half], lr[n - half])
    rev(cummax(rev(symmetric)))[min_length]
  }
  lr <- vapply(seq_len(100000), simulate, numeric(length(proportions)))
  tibble(n, proportion = proportions, cutoff = apply(lr, 1, quantile, 0.99))
}
thresholds <- list_rbind(map(sizes, simulate_thresholds))
cache <- here("output", "results", "fig-2-01_null-maxima.csv")
null <- read_csv(cache, show_col_types = FALSE)
threshold <- quantile(null$lr[null$n == 1000], 0.99)
curve <- tibble(jump = (1:100) / 100,
                bound = pchisq(threshold, 1, ncp = 1000 * jump^2 / 4,
                               lower.tail = FALSE))
left <- ggplot(thresholds, aes(proportion, cutoff, colour = factor(n))) +
  geom_line(aes(linetype = factor(n))) +
  scale_linetype_manual(values = c("solid", "dashed", "dotted")) +
  scale_colour_manual(values = c("black", "red", "#117634")) +
  labs(x = "Minimum segment proportion", y = "Threshold") +
  coord_cartesian(ylim = c(0, 15.2)) + theme_book(8, minor_grid = FALSE) +
  theme(legend.position = "none")
right <- ggplot(curve, aes(jump, bound)) + geom_line() +
  labs(x = "Size of change in mean", y = "Power") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-02_minimum-length.pdf"),
          left + right, width = 4.1456, height = 2.7636)

# Fixed noncentrality requires n times the squared jump to stay constant.
scaling <- tibble(jump_ratio = 0.5, sample_size_ratio = 1 / jump_ratio^2)
bounds <- filter(curve, jump %in% c(0.2, 0.4))
write_csv(scaling, here("output", "results", "result-2-01_sample-size.csv"))
write_csv(bounds, here("output", "results", "result-2-02_power-bound.csv"))
print(scaling)
print(bounds)
