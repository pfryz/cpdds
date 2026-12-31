# Figure 3.21 (ch3:fig:555)
# Section 3.9.2, Design and functionality.
# Inspect the well log between two neighbouring candidate changes.
# Packages: ggplot2, here, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-21_well-log-555.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
d <- tibble(time = 425:693, x = x[425:693])
fig <- ggplot(d, aes(time, x)) + geom_line(linewidth = 0.3) +
  geom_vline(xintercept = 555, colour = "red") +
  labs(x = "Time", y = "Response") + theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-3-21_well-log-555.pdf"),
       fig, width = 4.6063, height = 2.9960, device = book_pdf)
