# Figure 3.19 (ch3:fig:wl200)
# Section 3.9.2, Design and functionality.
# Plot the best constrained segmentation with a minimum length of 200.
# Packages: changepoint, ggplot2, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-19_well-log-minimum-length.pdf.
# Run time: a second.

library(changepoint)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- cpt.mean(x, method = "PELT", penalty = "Manual", pen.value = 0,
                minseglen = 200)
fig <- well_log_plot(x, cpts(fit), points = FALSE, line_type = 1)
ggsave(here("output", "figures", "fig-3-19_well-log-minimum-length.pdf"),
       fig, width = 4.6063, height = 2.9960, device = book_pdf)
