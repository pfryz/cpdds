# Figure 2.5 (Fig:ch2-Grid1)
# Figure 2.6 (Fig:ch2-Grid2)
# result-2-11, result-2-12, result-2-13, result-2-14, result-2-15
# Section 2.1.3, Searching over a subset of change locations.
# Compare full and geometric scans with identical Gaussian draws.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, tidyr,
# withr.
# Input: simulated Gaussian noise.
# Output: output/figures/fig-2-05_grid-statistic.pdf.
# Output: output/figures/fig-2-06_grid-power.pdf.
# Output: output/results/result-2-11_grid-size.csv.
# Output: output/results/result-2-12_bonferroni.csv.
# Output: output/results/result-2-14_monte-carlo.csv.
# Run time: about a minute.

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
source(here("R", "single_change.R"))

n <- 10000
grid <- geometric_grid(n, 0.25)
k <- seq_len(n - 1L)
weight <- sqrt(n / (k * (n - k)))
lr <- cusum_profile(rnorm(n))^2
example <- tibble(k, lr)
left <- ggplot(example, aes(k, lr)) +
  geom_line(colour = "#777777", linewidth = 0.35) +
  geom_point(data = example[grid, ], colour = "red", size = 0.65) +
  labs(x = "t", y = expression(LR[t])) + theme_book(8, minor_grid = FALSE)

# Reuse the authors' seed for each replication to isolate the grid change.
null_draw <- function(i) {
  x <- with_seed(i, rnorm(n))
  lr <- cusum_profile(x)^2
  tibble(full = max(lr), grid = max(lr[grid]))
}
null <- list_rbind(map(seq_len(1000), null_draw))
right <- ggplot(null, aes(full, grid)) + geom_point(size = 0.4) +
  labs(x = "Max LR", y = "Grid LR") + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-05_grid-statistic.pdf"),
          left + right, width = 4.6063, height = 3.0708)

bonferroni <- tibble(method = c("full", "grid"),
                     threshold = qchisq(0.05 / c(n - 1, length(grid)),
                                        1, lower.tail = FALSE))
mc <- tibble(method = c("full", "grid"),
             threshold = c(quantile(null$full, 0.95),
                           quantile(null$grid, 0.95)))
locations <- seq(50, n / 2, by = 50)
power_draw <- function(i) {
  x <- with_seed(i + 1000L, rnorm(n))
  noise <- cusum_profile(x)
  # The mean changes by 0.1 after tau. Add its CUSUM to the noise CUSUM.
  maxima <- vapply(locations, function(tau) {
    signal <- 0.1 * (pmax(k - tau, 0) - k * ((n - tau) / n)) * weight
    lr <- (noise + signal)^2
    c(max(lr), max(lr[grid]))
  }, numeric(2))
  tibble(tau = locations, full = maxima[1, ], grid = maxima[2, ])
}
alternatives <- list_rbind(map(seq_len(1000), power_draw))
power <- alternatives |>
  pivot_longer(c(full, grid), names_to = "method", values_to = "lr") |>
  left_join(rename(bonferroni, bonf = threshold), by = "method") |>
  left_join(rename(mc, simulated = threshold), by = "method") |>
  summarise(Bonferroni = mean(lr > bonf), Monte_Carlo = mean(lr > simulated),
            .by = c(tau, method)) |>
  pivot_longer(Bonferroni:Monte_Carlo, names_to = "calibration",
               values_to = "power")
# At print size adjacent circles would touch. Stagger the two rows of
# markers to preserve the solid and dashed lines near the upper limit.
markers <- power |>
  filter(method == "grid",
         tau %% 400 == if_else(calibration == "Bonferroni", 150, 350))
fig <- ggplot(power, aes(tau, power, colour = method, linetype = calibration)) +
  geom_line(linewidth = 0.5) +
  geom_point(data = markers, size = 1.1, shape = 16) +
  scale_colour_manual(values = c(full = "black", grid = "red")) +
  scale_linetype_manual(values = c(Bonferroni = 2, Monte_Carlo = 1)) +
  labs(x = expression(tau[0]), y = "Power") +
  theme_book(7, minor_grid = FALSE) +
  theme(legend.position = "none")
save_plot(here("output", "figures", "fig-2-06_grid-power.pdf"),
          fig, width = 3.2244, height = 2.1494)
size <- tibble(n, epsilon = 0.25, points = length(grid))
write_csv(size, here("output", "results", "result-2-11_grid-size.csv"))
write_csv(bonferroni, here("output", "results", "result-2-12_bonferroni.csv"))
write_csv(mc, here("output", "results", "result-2-14_monte-carlo.csv"))
print(size)
print(bonferroni)
print(mc)
