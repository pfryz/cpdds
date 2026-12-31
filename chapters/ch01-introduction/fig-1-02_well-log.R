# Figure 1.2 (Fig:ch1-wellog)
# Section 1.1, Motivating examples.
# Plot the full borehole record, retaining the original outliers.
# Packages: ggplot2, here, readr.
# Input: data/well_log_raw.csv.
# Output: output/figures/fig-1-02_well-log.pdf.
# Run time: under a minute.

library(ggplot2)
library(here)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))

well_log <- read_csv(here("data", "well_log_raw.csv"), show_col_types = FALSE)
fig <- ggplot(well_log, aes(depth_index, measurement)) +
  geom_line(linewidth = 0.275) +
  labs(
    title = "Well-Log Data",
    subtitle = paste("Univariate measurements from borehole;",
                     "multiple changes in mean present"),
    x = "Depth index (observation number)", y = "NMR measurement"
  ) +
  theme_book(base_size = 6.05, grey_panel = TRUE)
ggsave(here("output", "figures", "fig-1-02_well-log.pdf"), fig,
       width = 4.4, height = 3.3, units = "in", device = book_pdf,
       create.dir = TRUE)
