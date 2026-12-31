# Figure 3.4 (Fig:ch3-CROPS)
# result-3-02
# result-3-03
# result-3-04
# Section 3.3.6, Computing optimal segmentations.
# Trace the lower envelope of penalised residual sums of squares.
# Packages: changepoint, ggplot2, here, readr, tibble.
# Input: simulated Gaussian data with two changes.
# Output: output/figures/fig-3-04_crops.pdf.
# Output: output/results/result-3-02_crops-endpoints.csv.
# Run time: a second.

library(changepoint)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

x <- rnorm(500) + rep(c(0, 1, 0), c(200, 50, 250))
fit <- cpt.mean(x, method = "SegNeigh", Q = 5, penalty = "None")
splits <- cpts.full(fit)
rss <- function(tau) {
  group <- cumsum(seq_along(x) %in% (tau + 1L))
  sum((x - ave(x, group))^2)
}
counts <- 0:4
cost <- c(rss(integer()), apply(splits, 1, function(row) rss(na.omit(row))))
intersection <- function(i, j) (cost[i + 1] - cost[j + 1]) / (j - i)
first <- intersection(0, 4)
later <- c(intersection(0, 2), intersection(2, 4))
lines <- tibble(changes = counts, from = cost + 5 * counts,
                to = cost + 25 * counts)
fig <- ggplot(lines) +
  geom_segment(aes(x = 5, xend = 25, y = from, yend = to,
                   colour = changes %% 2 == 0), linewidth = 0.6) +
  scale_colour_manual(values = c("grey", "black"), guide = "none") +
  geom_vline(xintercept = first, colour = "red", linetype = 3) +
  geom_vline(xintercept = later, colour = "blue", linetype = 3) +
  geom_text(aes(x = 25, y = to - 2, label = changes), size = 2) +
  labs(x = "Penalty", y = "Penalised Cost") + theme_book(7, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-3-04_crops.pdf"),
       fig, width = 3.6851, height = 2.4567, device = book_pdf)
penalty <- c(5, 25, first)
endpoints <- tibble(penalty, changes = vapply(penalty, function(p) {
  counts[which.min(cost + p * counts)]
}, integer(1)))
write_csv(endpoints,
          here("output", "results", "result-3-02_crops-endpoints.csv"))
print(endpoints)
