# Figure 8.1 (Fig:ch8-FOCuS_quadratics)
# result-8-01
# result-8-02
# Section 8.3, Functional pruning.
# Identify the quadratics forming the upper envelope for positive shifts.
# Packages: ggplot2, here, purrr, readr, tibble.
# Input: seeded twenty-point example.
# Output: output/figures/fig-8-01_focus-envelope.pdf.
# Output: output/results/result-8-01_active-quadratics.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

n <- 20
x <- c(rnorm(n - 1), 1.2)
tau <- 0:(n - 1)
a <- -(n - tau)
b <- 2 * rev(cumsum(rev(x)))
theta <- seq(0.0025, 2.5, by = 0.0025)
curves <- map(tau + 1L, function(i) {
  tibble(theta, tau = tau[i], q = a[i] * theta^2 + b[i] * theta)
}) |> list_rbind()
envelope <- tibble(theta, q = apply(matrix(curves$q, ncol = n), 1, max))
fig <- ggplot(curves, aes(theta, q)) +
  geom_line(aes(group = tau), colour = "#858585", linewidth = 0.25) +
  geom_line(data = envelope, linewidth = 0.7) +
  coord_cartesian(ylim = c(-0.25, 3)) +
  labs(x = expression(theta), y = expression(Q[t](theta))) + theme_book(8)
save_plot(here("output", "figures", "fig-8-01_focus-envelope.pdf"),
          fig, width = 4.1456, height = 2.7636)
# Divide by positive theta. Each winning line must exceed all other lines.
result <- map(tau + 1L, function(i) {
  slope <- a[i] - a
  intercept <- b - b[i]
  lower <- max(c(0, intercept[slope > 0] / slope[slope > 0]))
  upper <- min(c(Inf, intercept[slope < 0] / slope[slope < 0]))
  if (lower >= upper) return(NULL)
  tibble(tau = tau[i], lower, upper)
}) |> list_rbind()
write_csv(result, here("output", "results",
          "result-8-01_active-quadratics.csv"))
print(result)
