# Figure 3.1 (fig:ch3-basis-vectors), Section 3.2, Linear model choice.
# Draw the unit step contrasts for splits every ten observations.
# Packages: ggplot2, here, purrr, tibble.
# Input: the analytical step basis for n = 250.
# Output: output/figures/fig-3-01_basis-vectors.pdf. Run time: a second.

library(ggplot2)
library(here)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "step_basis.R"))
source(here("R", "theme_book.R"))

n <- 250
splits <- seq(10, 240, by = 10)
basis <- map(splits, function(j) {
  tibble(i = seq_len(n), value = step_basis(n, j), split = factor(j, splits))
}) |> list_rbind()
# The jump position identifies j. Mark it on each curve and in the key.
jumps <- basis[basis$i == splits[basis$split], ]
labels <- paste("j =", splits)
fig <- ggplot(basis, aes(i, value, colour = split)) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(linewidth = 0.35) +
  geom_point(data = jumps, aes(shape = split), size = 1.15) +
  scale_shape_manual(values = rep(c(16, 17, 15, 18), 6), labels = labels,
                     name = "Basis Vector") +
  scale_colour_manual(values = grDevices::hcl(seq(270, -50, length.out = 24),
                                              c = 58, l = 42),
                      labels = labels) +
  labs(x = "i", y = "Value", colour = "Basis Vector") +
  theme_book(7, minor_grid = FALSE) +
  theme(legend.key.height = grid::unit(0.087, "in"),
        legend.text = element_text(size = 5)) +
  guides(colour = guide_legend(ncol = 1), shape = guide_legend(ncol = 1))
save_plot(here("output", "figures", "fig-3-01_basis-vectors.pdf"), fig,
          width = 4.6063, height = 3.1037)
