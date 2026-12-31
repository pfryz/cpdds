# Figure 7.1 (ch7:fig-power_sparse_dense)
# Section 7.1.2, Sparse and dense changes in mean.
# Solve the exact half-power equations for sum and maximum CUSUM tests.
# Packages: dplyr, ggplot2, here, purrr, tibble, tidyr.
# Input: chi-squared distributions.
# Output: output/figures/fig-7-01_sparse-dense.pdf.
# Run time: a second.

library(dplyr)
library(ggplot2)
library(here)
library(purrr)
library(tibble)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))

p_grid <- unique(c(1:50, seq(55, 250, 5), seq(260, 1000, 10),
                   seq(1000, 10000, 1000)))
design <- expand_grid(p = p_grid, d = c(1, 2, 5, 10, 50)) |> filter(d <= p)
half_power <- function(p, d) {
  critical <- qchisq(0.99, df = p)
  total <- uniroot(function(v) pchisq(critical, p, ncp = v) - 0.5,
                   c(0, 2 * p + 100))$root
  max_critical <- qchisq(0.99^(1 / p), 1)
  log_remaining <- (p - d) * pchisq(max_critical, 1, log.p = TRUE)
  maximum <- uniroot(function(mu) {
    d * pchisq(max_critical, 1, ncp = mu^2, log.p = TRUE) +
      log_remaining - log(0.5)
  }, c(0, 20))$root
  tibble(p, d, sum = sqrt(total / d), maximum)
}
curves <- pmap(design, half_power) |> list_rbind() |>
  pivot_longer(c(sum, maximum), names_to = "test", values_to = "mu")
fig <- ggplot(curves, aes(p, mu, colour = factor(d), linetype = test)) +
  geom_line() + scale_x_log10() +
  scale_linetype_manual(values = c(sum = "solid", maximum = "dashed")) +
  scale_colour_manual(values = c("black", "red", "green", "darkblue",
                                  "lightblue")) +
  guides(colour = "none", linetype = "none") +
  labs(x = expression(p), y = expression(mu)) + theme_book(8)
ggsave(here("output", "figures", "fig-7-01_sparse-dense.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
