# Figure 7.2 (ch7:fig-mLR)
# Section 7.2.2, Mixture likelihood.
# Compare the exact component log likelihood ratios with their approximation.
# Packages: ggplot2, here, tidyr.
# Input: analytic mixture model.
# Output: output/figures/fig-7-02_mixture-statistic.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "mixture_tests.R"))

d <- expand_grid(cusum = seq(0, 6, by = 0.01), p0 = 10^-(1:4))
d$exact <- mixture_lr(d$cusum, d$p0)
d$approximate <- pmax(0, 2 * log(d$p0) + d$cusum^2)
fig <- ggplot(d, aes(cusum, colour = factor(p0))) +
  geom_line(aes(y = exact)) +
  geom_line(aes(y = approximate), linetype = "dashed") +
  # Label the exact curves directly where they are separated.
  geom_label(aes(y = exact, label = formatC(p0, format = "fg", flag = "#",
                                         digits = 1, width = 1)),
             data = d[d$cusum == 5.5, ], size = 1.9, linewidth = 0,
             label.padding = grid::unit(0.08, "lines"), colour = "black") +
  scale_colour_manual(values = c("0.1" = "black", "0.01" = "red",
                                  "0.001" = "#117634", "1e-04" = "blue"),
                      guide = "none") +
  labs(x = expression(C[tau*j]), y = expression(mLR[tau*j])) + theme_book(8)
save_plot(here("output", "figures", "fig-7-02_mixture-statistic.pdf"),
          fig, width = 4.6063, height = 3.0708)
