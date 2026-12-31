# Figure 4.4 (Fig:ch4L2-L0loss)
# Section 4.1.2, The FPOP family of algorithms.
# Draw the smaller of the quadratic cost and the fixed jump penalty.
# Packages: ggplot2, here, tibble.
# Input: penalties 10 and 1.
# Output: output/figures/fig-4-04_hybrid-penalty.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

jump <- seq(-6, 6, length.out = 500)
d <- tibble(jump, penalty = pmin(jump^2, 10))
fig <- ggplot(d, aes(jump, penalty)) + geom_line(linewidth = 0.8) +
  scale_x_continuous(labels = book_ticks) +
  labs(x = expression(theta[t+1] - theta[t]), y = "Penalty") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-4-04_hybrid-penalty.pdf"),
          fig, width = 4.1456, height = 2.7636)
