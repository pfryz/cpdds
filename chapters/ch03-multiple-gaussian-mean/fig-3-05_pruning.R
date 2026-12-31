# Figure 3.5 (Fig:ch3-PRUNE)
# Section 3.3.6, Computing optimal segmentations.
# Evaluate the optimal-partitioning recursion at every possible last split.
# Packages: ggplot2, here, patchwork, tibble.
# Input: simulated Gaussian data with a change after 160.
# Output: output/figures/fig-3-05_pruning.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

n <- 200
mu <- rep(c(2, 0), c(160, 40))
x <- mu + rnorm(n)
penalty <- 10
sums <- c(0, cumsum(x))
squares <- c(0, cumsum(x^2))
best <- numeric(n + 1L)
best[1] <- -penalty
for (t in seq_len(n)) {
  k <- seq_len(t) - 1L
  rss <- squares[t + 1] - squares[k + 1] -
    (sums[t + 1] - sums[k + 1])^2 / (t - k)
  conditional <- best[k + 1] + rss + penalty
  best[t + 1] <- min(conditional)
}
left <- ggplot(tibble(time = seq_len(n), x, mu), aes(time, x)) +
  geom_point(size = 0.5) +
  geom_line(aes(y = mu, group = mu), colour = "red") +
  labs(x = NULL, y = NULL) + theme_book(8, minor_grid = FALSE)
right <- ggplot(tibble(k, cost = conditional - min(conditional)),
                aes(k, cost)) + geom_line(linewidth = 0.4) +
  geom_hline(yintercept = penalty, colour = "red") +
  labs(x = "Most Recent Change", y = "Conditional Cost") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-3-05_pruning.pdf"),
       left + right, width = 4.6063, height = 3.0708, device = book_pdf)
