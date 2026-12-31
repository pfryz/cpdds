# Figure 2.14 (Fig:ch2-slope3)
# result-2-29
# Section 2.2.6, Change in mean in correlated noise.
# Compare detection and localisation with and without AR(1) whitening.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble.
# Input: simulated stationary AR(1) noise.
# Output: output/figures/fig-2-14_ar-power.pdf.
# Output: output/results/result-2-29_ar-crossover.csv.
# Run time: under a minute.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(2)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

n <- 80
tau <- seq_len(n - 1)
true_split <- 20
mu <- 2 * (seq_len(n) <= true_split)
simulate <- function(rho) {
  # Section 2.2.6. The precision matrix Q is tridiagonal.
  diagonal <- c(1, rep(1 + rho^2, n - 2), 1)
  sum_q <- (2 + (n - 2) * (1 - rho)) / (1 + rho)
  ones_step <- (1 + (n - tau - 1) * (1 - rho)) / (1 + rho)
  step_step <- (1 + (n - tau - 1) * (1 - rho)^2) / (1 - rho^2)
  denom <- sqrt(step_step - ones_step^2 / sum_q)
  contrasts <- function(x) {
    qx <- (diagonal * x - rho * (c(0, x[-n]) + c(x[-1], 0))) / (1 - rho^2)
    tail_sum <- rev(cumsum(rev(qx)))[-1]
    ar <- (tail_sum - ones_step * sum(qx) / sum_q) / denom
    cbind(ar, independent = cusum_profile(x))
  }
  shift <- contrasts(mu)
  replications <- vapply(seq_len(2000), function(i) {
    innovations <- rnorm(n)
    innovations[-1] <- innovations[-1] * sqrt(1 - rho^2)
    x <- as.numeric(stats::filter(innovations, rho, method = "recursive"))
    null <- contrasts(x)
    alt <- (null + shift)^2
    split <- apply(alt, 2, which.max)
    c(max(null[, 1]^2), max(null[, 2]^2),
      alt[split[1], 1], alt[split[2], 2], split)
  }, numeric(6))
  cutoff <- apply(replications[1:2, ], 1, quantile, 0.99)
  detected <- replications[3:4, ] > cutoff
  both <- detected[1, ] & detected[2, ]
  errors <- abs(replications[5:6, ] - true_split)
  tibble(rho, method = c("AR", "CUSUM"), threshold = unname(cutoff),
         power = rowMeans(detected), mae_all = rowMeans(errors),
         jointly_detected = sum(both), mae_joint = rowMeans(errors[, both]))
}
curve <- list_rbind(map((0:19) * 0.05, simulate))
panel <- function(values, label) {
  d <- mutate(curve, value = values)
  ggplot(d, aes(rho, value, colour = method, linetype = method)) +
    geom_line(linewidth = 0.75) +
    scale_colour_manual(values = c(AR = "black", CUSUM = "red")) +
    scale_linetype_manual(values = c(AR = 1, CUSUM = 2)) +
    labs(x = expression(rho), y = label) + theme_book(8, minor_grid = FALSE) +
    theme(legend.position = "none")
}
fig <- panel(curve$power, "Power") + panel(curve$mae_all, "Accuracy")
ggsave(here("output", "figures", "fig-2-14_ar-power.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
write_csv(curve, here("output", "results", "result-2-29_ar-crossover.csv"))
print(curve, n = nrow(curve))
