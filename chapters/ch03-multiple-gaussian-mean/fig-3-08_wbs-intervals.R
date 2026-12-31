# Figure 3.8 (ch3:fig:WBS_example)
# result-3-08
# Section 3.4.2, Wild binary segmentation.
# Select and prune random intervals by their maximum absolute CUSUM.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-3-08_wbs-intervals.pdf.
# Output: output/results/result-3-08_wbs-count.csv.
# Run time: a second.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

n <- 500
x <- rnorm(n) + rep(c(0, 0.8, 0), c(200, 100, 200))
intervals <- map(seq_len(500), function(i) {
  start <- sample.int(n - 2, 1)
  end <- start + sample.int(n - start, 1)
  profile <- abs(cusum_profile(x[start:end]))
  b <- which.max(profile)
  tibble(start, end, tau = start + b - 1L, value = profile[b])
}) |> list_rbind()
active <- intervals |> filter(value > 5) |> arrange(desc(value))
panels <- list()
selected <- list()
while (nrow(active) > 0) {
  winner <- active[1, ]
  contains <- active$start <= winner$tau & winner$tau < active$end
  active$discard <- contains & seq_len(nrow(active)) != 1L
  p <- ggplot(active, aes(x = start, xend = end, y = value, yend = value)) +
    geom_segment(aes(colour = discard, linetype = discard), linewidth = 0.3) +
    scale_linetype_manual(values = c(1, 2), guide = "none") +
    scale_colour_manual(values = c("black", "#858585"), guide = "none") +
    geom_point(data = winner, aes(tau, value), inherit.aes = FALSE,
               shape = 4, size = 1.5) +
    geom_vline(xintercept = winner$tau, colour = "red", linewidth = 0.35) +
    coord_cartesian(xlim = c(0, n), ylim = c(5, 6.6)) +
    labs(x = "t", y = "CUSUM") + theme_book(7, minor_grid = FALSE)
  panels[[length(panels) + 1L]] <- p
  selected[[length(selected) + 1L]] <- winner
  active <- active[!contains, ]
}
fig <- wrap_plots(panels, ncol = 1)
save_plot(here("output", "figures", "fig-3-08_wbs-intervals.pdf"),
          fig, width = 3.4547, height = 4.6061)
changes <- list_rbind(selected) |> select(start, end, tau, value)
write_csv(changes, here("output", "results", "result-3-08_wbs-count.csv"))
print(changes)
