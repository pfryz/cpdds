# Figure 3.22 (ch3:fig:teeth)
# Section 3.9.3, Accuracy and performance.
# Plot the alternating signal used to compare sSIC and SDLL.
# Packages: ggplot2, here, readr, tibble.
# Input: data/teeth.csv.
# Output: output/figures/fig-3-22_teeth.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

data <- read_csv(here("data", "teeth.csv"), show_col_types = FALSE)
d <- data[data$design == "selection", ]
fig <- ggplot(d, aes(index, observed)) + geom_line(linewidth = 0.3) +
  scale_y_continuous(labels = book_ticks) +
  labs(x = "Time", y = "Value") + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-3-22_teeth.pdf"),
          fig, width = 3.6851, height = 2.3969)
