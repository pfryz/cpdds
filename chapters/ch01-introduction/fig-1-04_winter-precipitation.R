# Figure 1.4 (Fig:ch1-precip)
# Section 1.1, Motivating examples.
# Plot the winter rainfall totals throughout the book's observation window.
# Packages: ggplot2, here, readr.
# Input: data/winter_precipitation.csv.
# Output: output/figures/fig-1-04_winter-precipitation.pdf.
# Run time: under a minute.

library(ggplot2)
library(here)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))

winter <- read_csv(here("data", "winter_precipitation.csv"),
                   show_col_types = FALSE)
fig <- ggplot(winter, aes(year, winter_mm)) +
  geom_line(colour = "#2c3e50", linewidth = 0.385) +
  geom_point(colour = "#1f78b4", size = 0.66, stroke = 0.275) +
  labs(title = "England & Wales Winter Precipitation Totals",
       subtitle = "Seasonal precipitation (winter - DJF) in millimeters",
       x = "Year", y = "Winter precipitation (mm)") +
  theme_book(base_size = 7.7) +
  theme(plot.title = element_text(face = "bold"),
        plot.subtitle = element_text(colour = "grey30"))
ggsave(here("output", "figures", "fig-1-04_winter-precipitation.pdf"), fig,
       width = 4.4, height = 3.3, units = "in", device = book_pdf,
       create.dir = TRUE)
