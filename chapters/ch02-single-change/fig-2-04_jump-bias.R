# Figure 2.4 (Fig:ch2-4)
# result-2-05, result-2-06, result-2-07, result-2-08, result-2-09, result-2-10
# Section 2.1.2, Properties of the test.
# Estimate the jump conditional on passing the likelihood-ratio threshold.
# Packages: dplyr, ggplot2, here, purrr, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-2-04_jump-bias.pdf.
# Output: output/results/result-2-05_detection-power.csv.
# Output: output/results/result-2-08_jump-bias.csv.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(2)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

design <- tibble(n = c(100, 400, 100), jump = c(0.5, 0.5, 1))
simulate <- function(n, jump) {
  mu <- rep(c(jump, 0), each = n / 2)
  estimates <- numeric(10000)
  detected <- 0L
  trials <- 0L
  while (detected < length(estimates)) {
    x <- rnorm(n) + mu
    fit <- single_change(x)
    trials <- trials + 1L
    if (fit$lr > 2 * log(n)) {
      detected <- detected + 1L
      estimates[detected] <- mean(x[seq_len(fit$tau)]) -
        mean(x[(fit$tau + 1L):n])
    }
  }
  tibble(n, jump, estimate = estimates, trials)
}
draws <- list_rbind(map2(design$n, design$jump, simulate)) |>
  mutate(scenario = factor(paste(n, jump),
                           levels = paste(design$n, design$jump)))
power <- draws |>
  summarise(detected = n(), trials = first(trials),
            power = detected / trials, .by = c(scenario, n, jump))
bias <- draws |>
  summarise(mean_estimate = mean(estimate),
            relative_bias = mean_estimate / first(jump) - 1,
            .by = c(scenario, n, jump))
fig <- ggplot(draws, aes(estimate, after_stat(density))) +
  scale_x_continuous(labels = book_ticks) +
  geom_histogram(bins = 50, colour = "black", fill = "white", linewidth = 0.2) +
  geom_vline(data = bias, aes(xintercept = jump), colour = "red") +
  facet_wrap(vars(scenario), nrow = 1, scales = "fixed") +
  labs(x = expression(hat(Delta)^"*"), y = NULL) +
  theme_book(8, minor_grid = FALSE) +
  theme(strip.text = element_blank())
save_plot(here("output", "figures", "fig-2-04_jump-bias.pdf"),
          fig, width = 4.6063, height = 3.0708)
write_csv(power, here("output", "results", "result-2-05_detection-power.csv"))
write_csv(bias, here("output", "results", "result-2-08_jump-bias.csv"))
print(power)
print(bias)
