# Figure 3.2 (fig:ch3-basis-vectors-2), Section 3.2, Linear model choice.
# Decompose a two-change signal into its constant and two step components.
# Packages: ggplot2, here, tibble, tidyr.
# Input: piecewise-constant signal with jumps after 60 and 180.
# Output: output/figures/fig-3-02_basis-expansion.pdf. Run time: a second.

library(ggplot2)
library(here)
library(tibble)
library(tidyr)

set.seed(1)
source(here("R", "step_basis.R"))
source(here("R", "theme_book.R"))

x <- rep(c(0, 2, -4), c(60, 120, 70))
n <- length(x)
basis <- vapply(c(0, 60, 180), function(j) step_basis(n, j), numeric(n))
beta <- lm.fit(basis, x)$coefficients
components <- sweep(basis, 2, beta, "*")
stopifnot(max(abs(rowSums(components) - x)) < 1e-10)
data <- tibble(i = seq_len(n), x)
parts <- tibble(i = seq_len(n), level = components[, 1],
                first = components[, 2], second = components[, 3]) |>
  pivot_longer(-i, names_to = "component", values_to = "value")
fig <- ggplot(data, aes(i, x)) + geom_line(linewidth = 0.45) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(data = parts, aes(y = value, colour = component,
                                linetype = component), linewidth = 0.45) +
  scale_colour_manual(breaks = c("level", "first", "second"),
                      values = c(level = "red", first = "#117634",
                                 second = "blue"),
                      labels = expression(beta[0] * bold(e)^0,
                                          beta[60] * bold(e)^60,
                                          beta[180] * bold(e)^180)) +
  scale_linetype_manual(breaks = c("level", "first", "second"),
                      values = c(level = "22", first = "52",
                                 second = "92"),
                      labels = expression(beta[0] * bold(e)^0,
                                          beta[60] * bold(e)^60,
                                          beta[180] * bold(e)^180)) +
  coord_cartesian(ylim = c(-4.5, 2.5)) +
  labs(y = "Value", colour = NULL, linetype = NULL) +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-3-02_basis-expansion.pdf"), fig,
          width = 4.6063, height = 3.1037)
