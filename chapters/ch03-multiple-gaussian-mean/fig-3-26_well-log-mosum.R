# Figure 3.26 (ch3:fig:wellMOSUM1)
# result-3-57
# result-3-58
# result-3-59
# Section 3.10.4, Moving sums.
# Compare well-log detections and spacings for two bandwidths.
# Packages: ggplot2, here, mosum, patchwork, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-26_well-log-mosum.pdf.
# Output: output/results/result-3-57_mosum-spacing.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(mosum)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
short <- mosum(x, G = 100)$cpts
long <- mosum(x, G = 200)$cpts
# The authors marked the seventh fit and the interval from fits 11 to 12.
poor <- long[7]
edges <- long[c(11, 12)]
bottom <- well_log_plot(x, long) +
  geom_vline(xintercept = poor, colour = "blue", linetype = 2,
             linewidth = 0.6) +
  geom_vline(xintercept = edges, colour = "#117634", linetype = 2) +
  annotate("point", x = poor, y = min(x), shape = 17, colour = "blue") +
  annotate("point", x = edges, y = max(x), shape = 25, fill = "#117634",
           colour = "#117634")
fig <- well_log_plot(x, short) / bottom
save_plot(here("output", "figures", "fig-3-26_well-log-mosum.pdf"),
          fig, width = 4.6063, height = 3.8385)
locations <- tibble(tau = long, spacing = c(NA_integer_, diff(long)),
                    flagged_location = long == poor,
                      marked_edge = long %in% edges)
inside <- short[short > edges[1] & short < edges[2]]
locations$short_splits_in_marked_gap <- length(inside)
write_csv(locations, here("output", "results", "result-3-57_mosum-spacing.csv"))
print(locations)
print(inside)
