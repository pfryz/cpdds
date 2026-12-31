# Figure 6.13 (ch6:fig:blocks)
# result-6-18
# result-6-19
# result-6-20
# result-6-21
# result-6-22
# Section 6.7.4, Examples.
# Compare the coverage of significant intervals with and without overlap.
# Packages: ggplot2, here, nsp, patchwork, purrr, readr, tibble.
# Input: data/blocks.csv.
# Output: output/figures/fig-6-13_nsp-overlap.pdf.
# Output: output/results/result-6-18_blocks-no-overlap.csv.
# Output: output/results/result-6-20_blocks-overlap.csv.
# Run time: a few seconds.

library(ggplot2)
library(here)
library(nsp)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "nsp_intervals.R"))
source(here("R", "theme_book.R"))

d <- read_csv(here("data", "blocks.csv"), show_col_types = FALSE)
d$x <- d$mean + 10 * rnorm(nrow(d))
truth <- which(diff(d$mean) != 0)
analyse <- function(overlap, title) {
  ci <- nsp_poly(d$x, deg = 0, overlap = overlap)$intervals
  count <- covered_changes(ci, truth)
  coverage <- tibble(truth, covering_intervals = count, intervals = nrow(ci),
                     covered = sum(count > 0), missed = sum(count == 0))
  plot <- ggplot(d, aes(index, x)) + nsp_bands(ci$starts, ci$ends) +
    scale_y_continuous(labels = book_ticks) +
    geom_line(colour = "#777777", linewidth = 0.3) +
    geom_vline(xintercept = truth, colour = "blue", linewidth = 0.4,
               linetype = 2) +
    labs(x = "Time", y = expression(X[i]), title = title) +
    theme_book(8, minor_grid = FALSE)
  list(plot = plot, coverage = coverage)
}
no <- analyse(FALSE, "No overlap")
yes <- analyse(TRUE, "With overlap")
fig <- no$plot / yes$plot
save_plot(here("output", "figures", "fig-6-13_nsp-overlap.pdf"),
          fig, width = 4.1456, height = 4.7790)
write_csv(no$coverage, here("output", "results",
          "result-6-18_blocks-no-overlap.csv"))
print(no$coverage)
write_csv(yes$coverage, here("output", "results",
          "result-6-20_blocks-overlap.csv"))
print(yes$coverage)
