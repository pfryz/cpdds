# Figure 6.7 (Fig:ch6-psi_ex)
# result-6-09
# Section 6.5.4, Increasing power by conditioning on less information.
# Draw the two limiting traces around the selected binary split.
# Packages: ChangepointInference, ggplot2, here, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-07_selective-data.pdf.
# Output: output/results/result-6-09_selected-split.csv.
# Run time: a second.

library(ChangepointInference)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "selective_inference.R"))

s <- conditioning_example()
bounds <- unlist(s$cells[s$cell, c("min_mean", "max_mean")], use.names = FALSE)
move_to <- function(phi) s$x + (phi - s$phi) * s$nu / sum(s$nu^2)
idx <- which(s$nu != 0)
d <- tibble(time = seq_along(s$x), x = s$x)
local <- tibble(time = idx, lo = move_to(bounds[1])[idx],
                hi = move_to(bounds[2])[idx])
fig <- ggplot(d, aes(time)) +
  scale_y_continuous(labels = book_ticks) +
  geom_vline(xintercept = s$tau, colour = "#777777") +
  geom_vline(xintercept = s$tau + c(-25, 25), colour = "#777777",
             linetype = 2) +
  geom_line(aes(y = lo), data = local, colour = "#1677AB", linetype = 2) +
  geom_line(aes(y = x), linewidth = 0.4) +
  # The smaller change nearly coincides with the observations.
  geom_line(aes(y = hi), data = local, colour = "red", linetype = 3,
            linewidth = 0.35) +
  geom_point(aes(y = hi), data = local, shape = 21, colour = "red",
             fill = "white", size = 0.78, stroke = 0.38) +
  coord_cartesian(xlim = c(50, 150)) +
  labs(x = "Time", y = NULL) + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-6-07_selective-data.pdf"),
          fig, width = 4.1456, height = 2.7636)
result <- tibble(tau = s$tau, observed_phi = s$phi, lower = bounds[1],
                 upper = bounds[2])
write_csv(result, here("output", "results",
          "result-6-09_selected-split.csv"))
print(result)
