# Figure 6.2 (ch6:fig:teeth30)
# Section 6.4, SMUCE.
# Show the true alternating mean and the recorded noisy realisation.
# Packages: ggplot2, here.
# Input: data/teeth30.csv.
# Output: output/figures/fig-6-02_teeth30.pdf.
# Run time: a second.

library(ggplot2)
library(here)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "smuce.R"))

d <- teeth30_data()
fig <- ggplot(d, aes(index)) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(aes(y = observed), colour = "#838383", linewidth = 0.27) +
  geom_line(aes(y = mean), colour = "white", linewidth = 1.18) +
  geom_line(aes(y = mean), colour = "#AA0000", linewidth = 0.7) +
  labs(x = "Time", y = "Value") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-6-02_teeth30.pdf"),
          fig, width = 4.1456, height = 3.2721)
