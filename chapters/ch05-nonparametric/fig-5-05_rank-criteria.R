# Figure 5.5 (Fig:ch5-nonpar-04)
# result-5-05
# Section 5.5.4, Implementation details and examples.
# Compare the signed criteria with and without ties.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: one constant sequence and one simulated Gaussian sequence.
# Output: output/figures/fig-5-05_rank-criteria.pdf.
# Output: output/results/result-5-05_constant-ties.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

panel <- function(x, zero_line = FALSE) {
  d <- tibble(time = seq_along(x)[-length(x)], mw = rank_score(x),
              carlstein = carlstein(x, FALSE))
  p <- ggplot(d, aes(time)) + geom_line(aes(y = mw)) +
    geom_line(aes(y = carlstein), colour = "red", linetype = 2) +
    coord_cartesian(ylim = c(0, 3)) + labs(x = "Time", y = "Value") +
    theme_book(8, minor_grid = FALSE)
  if (zero_line) p <- p + geom_hline(yintercept = 0, linetype = 2)
  p
}
constant <- rep(1, 10)
fig <- panel(constant) | panel(1 + rnorm(10), TRUE)
save_plot(here("output", "figures", "fig-5-05_rank-criteria.pdf"),
          fig, width = 4.1456, height = 2.9092)
result <- tibble(split = 1:9, carlstein = carlstein(constant, FALSE),
                 mann_whitney = rank_score(constant))
write_csv(result, here("output", "results", "result-5-05_constant-ties.csv"))
print(result)
