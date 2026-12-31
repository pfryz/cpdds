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
fig <- ggplot(basis, aes(i, value, colour = split)) +
  geom_line(linewidth = 0.4, alpha = 0.85) +
  scale_colour_viridis_d(option = "turbo", labels = paste("j =", splits)) +
  labs(x = "i", y = "Value", colour = "Basis Vector") +
  theme_book(7, minor_grid = FALSE) +
  theme(legend.key.height = grid::unit(0.087, "in"),
        legend.text = element_text(size = 5)) +
  guides(colour = guide_legend(ncol = 1, override.aes = list(linewidth = 1)))
ggsave(here("output", "figures", "fig-3-01_basis-vectors.pdf"), fig,
       width = 4.6063, height = 3.1037, device = book_pdf)
