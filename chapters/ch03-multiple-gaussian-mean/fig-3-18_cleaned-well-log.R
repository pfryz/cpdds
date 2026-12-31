# Figure 3.18 (ch3:fig:wl)
# Section 3.9, Software comparisons.
# Plot the cleaned borehole trace in observation order.
# Packages: ggplot2, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-18_cleaned-well-log.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
fig <- well_log_plot(x, points = FALSE)
ggsave(here("output", "figures", "fig-3-18_cleaned-well-log.pdf"),
       fig, width = 4.6063, height = 2.9960, device = book_pdf)
