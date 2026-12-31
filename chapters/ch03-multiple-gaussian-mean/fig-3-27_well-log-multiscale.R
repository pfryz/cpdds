# Figure 3.27 (ch3:fig:wellMOSUM2)
# result-3-60
# Section 3.10.4, Moving sums.
# Compare a single elevated threshold over one and several bandwidths.
# Packages: ggplot2, here, mosum, patchwork, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-27_well-log-multiscale.pdf.
# Output: output/results/result-3-60_mosum-missed.csv.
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
one <- mosum(x, G = 100, threshold = "custom", threshold.custom = 10)$cpts
many <- multiscale.bottomUp(x, G = c(25, 50, 100, 200), threshold = "custom",
                           threshold.function = function(G, n, alpha) 10)$cpts
fig <- well_log_plot(x, one) / well_log_plot(x, many)
ggsave(here("output", "figures", "fig-3-27_well-log-multiscale.pdf"),
       fig, width = 4.6063, height = 3.8385, device = book_pdf)
locations <- tibble(tau = sort(union(one, many)),
                    bandwidth_100 = tau %in% one, multiscale = tau %in% many)
write_csv(locations, here("output", "results", "result-3-60_mosum-missed.csv"))
print(locations)
