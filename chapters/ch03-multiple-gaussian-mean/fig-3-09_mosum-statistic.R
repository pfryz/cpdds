# Figure 3.9 (ch3:fig:MOSUM1)
# result-3-13
# result-3-14
# result-3-15
# Section 3.5.1, Moving sums.
# Compare the observed and noiseless MOSUM under one and two changes.
# Packages: ggplot2, here, mosum, patchwork, purrr, tibble, readr.
# Input: Gaussian noise shared by two piecewise-constant means.
# Output: output/figures/fig-3-09_mosum-statistic.pdf.
# Output: output/results/result-3-13_mosum-single.csv.
# Output: output/results/result-3-14_merged-location.csv.
# Output: output/results/result-3-15_mosum-two.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(mosum)
library(patchwork)
library(purrr)
library(tibble)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "mosum_plot.R"))

n <- 400
noise <- rnorm(n)
means <- list(rep(c(0, 1), each = 200) / sqrt(2),
              rep(c(0, 0.8, 1.6), c(200, 80, 120)) / sqrt(2))
x <- map(means, function(mu) mu + noise)
fits <- map(x, known_variance_mosum, h = 100)
noiseless <- map(means, known_variance_mosum, h = 100)
scan_panel <- function(i) {
  d <- tibble(time = seq_len(n), stat = fits[[i]]$stat,
              signal = noiseless[[i]]$stat)
  p <- ggplot(d, aes(time, stat)) + geom_line() +
    scale_y_continuous(labels = book_ticks) +
    geom_line(aes(y = signal), colour = "red", linetype = 2) +
    geom_hline(yintercept = 4, colour = "blue") +
    labs(x = "Time", y = "MOSUM") + theme_book(8, minor_grid = FALSE)
  if (i == 2L) {
    return(p + geom_vline(xintercept = which.max(d$stat), colour = "darkblue",
                          linetype = 2))
  }
  above <- d[d$stat > 4, ]
  p + geom_segment(data = above, aes(x = time - 0.5, xend = time + 0.5,
                                     y = 0, yend = 0), colour = "darkblue")
}
panels <- c(map2(x, means, signal_panel), map(1:2, scan_panel))
fig <- wrap_plots(panels, ncol = 2)
save_plot(here("output", "figures", "fig-3-09_mosum-statistic.pdf"),
          fig, width = 4.6063, height = 4.6062)
single <- tibble(tau = which.max(noiseless[[1]]$stat))
merged <- tibble(tau = which.max(fits[[2]]$stat))
runs <- rle(fits[[2]]$stat > 4)
regions <- tibble(regions = sum(runs$values), selected = length(fits[[2]]$cpts))
write_csv(single, here("output", "results", "result-3-13_mosum-single.csv"))
write_csv(merged, here("output", "results", "result-3-14_merged-location.csv"))
write_csv(regions, here("output", "results", "result-3-15_mosum-two.csv"))
print(single)
print(merged)
print(regions)
