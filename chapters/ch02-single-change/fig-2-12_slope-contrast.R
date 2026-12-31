# Figure 2.12 (Fig:ch2-slope1)
# Section 2.2.4, Change in slope.
# Compare the mean and slope likelihood profiles on a common noise path.
# Packages: ggplot2, here, tibble.
# Input: simulated Gaussian noise.
# Output: output/figures/fig-2-12_slope-contrast.pdf.
# Run time: under a second.

library(ggplot2)
library(here)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

source(here("R", "slope_contrast.R"))
x <- rnorm(1000)
mean_lr <- tibble(tau = seq_len(999), lr = cusum_profile(x)^2)
slope_lr <- tibble(tau = 2:999, lr = slope_contrast(x)^2)
fig <- ggplot(mean_lr, aes(tau, lr)) +
  geom_line(colour = "red", linetype = "dashed") +
  geom_line(data = slope_lr, linewidth = 0.7) +
  labs(x = expression(tau), y = expression(LR[tau])) +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-2-12_slope-contrast.pdf"),
          fig, width = 3.4547, height = 2.3031)
