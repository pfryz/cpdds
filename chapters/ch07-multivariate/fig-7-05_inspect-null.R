# Figure 7.5 (ch7:fig-Inspect_Histograms)
# Section 7.4, Inspect.
# Compare null distributions using all observations and sample splitting.
# Packages: dplyr, ggplot2, here, InspectChangepoint, patchwork, purrr, readr,
#   RSpectra, tibble, withr.
# Input: seeded independent Gaussian series.
# Output: output/figures/fig-7-05_inspect-null.pdf.
# Output: output/results/fig-7-05_inspect-null.csv.
# Run time: a few minutes uncached.

library(dplyr)
library(ggplot2)
library(here)
library(InspectChangepoint)
library(patchwork)
library(purrr)
library(readr)
library(RSpectra)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "inspect_null.R"))
source(here("R", "theme_book.R"))

null <- inspect_null()
panel <- function(mult, split_data) {
  d <- filter(null, multiple == mult, split == split_data)
  title <- if (!split_data) bquote(lambda == .(round(d$lambda[1], 2)))
  label <- if (mult == 0.25) {
    if (split_data) "Sample splitting" else "Non-sample splitting"
  }
  ggplot(d, aes(stat)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = 0.2,
                   fill = "grey85", colour = "black", linewidth = 0.3) +
    labs(x = "Test statistic", y = label, title = title) +
    theme_book(8, minor_grid = FALSE)
}
multiples <- c(0.25, 1, 1.5)
plots <- c(map(multiples, panel, FALSE), map(multiples, panel, TRUE))
fig <- wrap_plots(plots, nrow = 2)
ggsave(here("output", "figures", "fig-7-05_inspect-null.pdf"),
       fig, width = 4.6063, height = 3.8385, device = book_pdf)
