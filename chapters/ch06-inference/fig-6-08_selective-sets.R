# Figure 6.8 (Fig:ch6-psi_diff)
# result-6-10
# Section 6.5.4, Increasing power by conditioning on less information.
# Display the strong conditioning interval and additional admissible values.
# Packages: ChangepointInference, dplyr, ggplot2, here, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-08_selective-sets.pdf.
# Output: output/results/result-6-10_additional-intervals.csv.
# Run time: a second.

library(ChangepointInference)
library(dplyr)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "selective_inference.R"))

s <- conditioning_example()
cells <- mutate(s$cells, colour = if_else(row_number() == s$cell, "red",
                                         "#1677AB"))
accepted <- filter(cells, contained == 1)
phi <- seq(-4, 4, length.out = 801)
# The package expresses the conditioning cells in raw mean-difference units.
density <- dnorm(phi, sd = sqrt(sum(s$nu^2)))
fig <- ggplot(tibble(phi, density), aes(phi, density)) +
  scale_x_continuous(labels = book_ticks) +
  geom_line() + geom_vline(xintercept = c(-s$phi, s$phi), colour = "#858585") +
  geom_segment(aes(x = pmax(-4, min_mean), xend = pmin(4, max_mean),
                   colour = colour, linewidth = colour),
               data = filter(accepted, min_mean < 4),
               y = 0, yend = 0, inherit.aes = FALSE) +
  scale_linewidth_manual(values = c("red" = 1.7, "#1677AB" = 0.75),
                        guide = "none") +
  scale_colour_identity() + labs(x = expression(phi), y = "Density") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-6-08_selective-sets.pdf"),
          fig, width = 4.1456, height = 2.7636)
blue <- filter(accepted, colour == "#1677AB")
result <- tibble(additional = sum(blue$min_mean != lag(blue$max_mean,
                                                       default = NaN),
                                  na.rm = TRUE) + 1L)
write_csv(result, here("output", "results",
          "result-6-10_additional-intervals.csv"))
print(result)
