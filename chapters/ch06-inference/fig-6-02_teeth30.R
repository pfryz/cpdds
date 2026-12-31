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
fig <- ggplot(d, aes(index)) + geom_line(aes(y = observed), colour = "grey") +
  geom_line(aes(y = mean), colour = "red") + labs(x = "Time", y = "Value") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-6-02_teeth30.pdf"),
       fig, width = 4.1456, height = 3.2721, device = book_pdf)
