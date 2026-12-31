# Figure 2.8 (Fig:ch2-8)
# Section 2.1.6, Impact of model error.
# Estimate false alarms before and after long-run variance inflation.
# Packages: dplyr, ggplot2, here, purrr, tibble.
# Input: simulated stationary Gaussian AR(1) series.
# Output: output/figures/fig-2-08_ar-false-positives.pdf.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

rhos <- seq(0, 0.9, by = 0.05)
null_draws <- function(rho) {
  map_dbl(seq_len(1000), function(i) {
    x <- if (rho == 0) rnorm(1000) else {
      as.numeric(arima.sim(list(ar = rho), 1000, sd = sqrt(1 - rho^2)))
    }
    single_change(x)$lr
  })
}
maxima <- map(rhos, null_draws)
cutoff <- quantile(maxima[[1]], 0.95)
rates <- tibble(rho = rhos, unadjusted = map_dbl(maxima, ~ mean(.x > cutoff)),
                adjusted = map2_dbl(maxima, rhos, function(lr, rho) {
                  mean(lr > cutoff * (1 + rho) / (1 - rho))
                }))
fig <- ggplot(rates, aes(rho, unadjusted)) + geom_line(linewidth = 0.75) +
  geom_line(aes(y = adjusted), colour = "red", linetype = 2, linewidth = 0.75) +
  geom_hline(yintercept = 0.05, colour = "blue", linetype = 3) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1)) +
  labs(x = expression(rho[1]), y = "False positive rate") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-2-08_ar-false-positives.pdf"),
       fig, width = 3.6851, height = 2.4567, device = book_pdf)
