# Figure 8.2 (Fig:ch8-FOCuS_prune)
# result-8-03
# Section 8.3.1, Functional pruning.
# Compare the two slope extrema at candidate change times 10 and 14.
# Packages: ggplot2, here, patchwork, purrr, readr, tibble.
# Input: seeded Gaussian random walk.
# Output: output/figures/fig-8-02_focus-pruning.pdf.
# Output: output/results/result-8-03_pruned-candidates.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

n <- 20
d <- tibble(t = 0:n, s = c(0, cumsum(rnorm(n) - 0.1)))
analyse <- function(tau) {
  at <- d$s[tau + 1]
  other <- d[d$t != tau, ]
  slope <- (other$s - at) / (other$t - tau)
  left <- max(slope[other$t < tau])
  right <- min(slope[other$t > tau])
  best <- other[c(which(slope == left & other$t < tau),
                  which(slope == right & other$t > tau)), ]
  best$colour <- c("red", "blue")
  plot <- ggplot(other, aes(t, s)) +
    scale_y_continuous(labels = book_ticks) +
    geom_segment(aes(xend = tau, yend = at), colour = "#858585",
                 linewidth = 0.25) +
    geom_segment(aes(xend = tau, yend = at, colour = colour,
                     linetype = colour), data = best, linewidth = 0.7) +
    scale_linetype_manual(values = c(red = 1, blue = 2), guide = "none") +
    geom_line(data = d) + scale_colour_identity() +
    labs(x = "t", y = expression(S[t])) + theme_book(8)
  list(plot = plot, result = tibble(tau, largest_left = left,
                                    smallest_right = right,
                                    pruned = left >= right))
}
runs <- map(c(10, 14), analyse)
fig <- runs[[1]]$plot | runs[[2]]$plot
save_plot(here("output", "figures", "fig-8-02_focus-pruning.pdf"),
          fig, width = 4.6063, height = 3.0708)
result <- map(runs, "result") |> list_rbind()
write_csv(result, here("output", "results",
          "result-8-03_pruned-candidates.csv"))
print(result)
