# Figure 8.7 (Fig:ch8-GRBs)
# Section 8.4, Detecting gamma-ray bursts.
# Compare two bin widths for two observed bursts.
# Packages: ggplot2, here, patchwork, readr.
# Input: data/grb_081101167.csv and data/grb_081122614.csv.
# Output: output/figures/fig-8-07_gamma-ray-bursts.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))

panel <- function(file, lo, hi, bottom, top) {
  d <- read_csv(here("data", file), show_col_types = FALSE)
  fine <- d[d$bin_width_s == 0.2, ]
  coarse <- d[d$bin_width_s == 2, ]
  offset <- fine$time_s[1]
  ggplot() + annotate("rect", xmin = lo, xmax = hi, ymin = bottom,
                      ymax = top, fill = "#EBEBEB", colour = "#595959",
                      linewidth = 0.28) +
    geom_line(aes(time_s - offset, counts_per_s), data = fine,
              linewidth = 0.3) +
    geom_line(aes(time_s - offset, counts_per_s), data = coarse,
              colour = "#1677AB", linewidth = 0.85) +
    labs(x = "Time (s)", y = "Counts per second") + theme_book(8)
}
fig <- panel("grb_081101167.csv", 20, 25, 600, 1000) /
  panel("grb_081122614.csv", 28, 30, 1500, 2600)
save_plot(here("output", "figures", "fig-8-07_gamma-ray-bursts.pdf"),
          fig, width = 4.6063, height = 4.6062)
