# Figure 4.14 (Fig:ch4-not-example)
# Section 4.2.2, Narrowest-Over-Threshold and other isolation approaches.
# Fit NOT and select a continuous piecewise-linear mean by sSIC.
# Packages: breakfast, ggplot2, here.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-14_not-fit.pdf.
# Run time: a second.

library(breakfast)
library(ggplot2)
library(here)

set.seed(123)
source(here("R", "theme_book.R"))
source(here("R", "not_slope.R"))

d <- not_slope_data()
path <- sol.not(d$x, type = "lin.cont", M = 10000, systematic.intervals = TRUE)
fit <- model.ic(path)
d$estimate <- fit$est
tau <- c(100, 200, 300, 400)
fig <- ggplot(d, aes(time)) +
  geom_point(aes(y = x), size = 0.5, colour = "#818181") +
  geom_line(aes(y = f), linewidth = 0.7) +
  geom_line(aes(y = estimate), colour = "blue", linetype = 2) +
  geom_vline(xintercept = tau, linewidth = 0.45) +
  geom_vline(xintercept = fit$cpts, colour = "red", linetype = 2,
             linewidth = 0.45) +
  labs(x = "Time", y = "Value",
       title = "NOT Detection of Change-Points in Slope",
       caption = paste("Black solid: true signal and change-points",
                       "| Dashed blue: estimated signal",
                       "| Dashed red: estimated change-points")) +
  theme_book(8) + theme(plot.caption = element_text(size = 5, hjust = 0.5))
save_plot(here("output", "figures", "fig-4-14_not-fit.pdf"),
          fig, width = 4.6063, height = 2.9960)
