# Figure 6.14 (ch6:fig:blocks_easy)
# result-6-23
# result-6-24
# result-6-25
# result-6-26
# result-6-27
# Section 6.7.4, Examples.
# Compare NSP interval widths before and after the second-stage search.
# Packages: dplyr, ggplot2, here, nsp, patchwork, purrr, readr, tibble.
# Input: data/blocks.csv.
# Output: output/figures/fig-6-14_nsp-two-stage.pdf.
# Output: output/results/result-6-23_two-stage-lengths.csv.
# Output: output/results/result-6-25_one-stage-lengths.csv.
# Output: output/results/result-6-26_initial-grid.csv.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(nsp)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

d <- read_csv(here("data", "blocks.csv"), show_col_types = FALSE)
n <- nrow(d)
d$x <- d$mean + rnorm(n)
truth <- which(diff(d$mean) != 0)
two <- nsp_poly(d$x, deg = 0, overlap = FALSE)
threshold <- two$threshold.used
sums <- c(0, cumsum(d$x))

# Implement the one-stage search in Section 6.7.4 with prefix sums.
# A constant passes all dyadic windows if their permitted means intersect.
significant <- function(s, e) {
  lower <- -Inf
  upper <- Inf
  widths <- 2^(0:floor(log2((e - s + 1) / 2)))
  for (w in widths) {
    starts <- s:(e - w + 1)
    means <- (sums[starts + w] - sums[starts]) / w
    allowance <- threshold / sqrt(w)
    lower <- max(lower, max(means) - allowance)
    upper <- min(upper, min(means) + allowance)
    if (lower > upper) return(TRUE)
  }
  FALSE
}
grid <- function(s, e, m = 1000) {
  k <- min(e - s + 1, ceiling((1 + sqrt(1 + 8 * m)) / 2))
  s - 1L + round(seq(1, e - s + 1, length.out = k))
}
search <- function(s, e) {
  if (s >= e) return(NULL)
  points <- grid(s, e)
  k <- length(points)
  for (gap in seq_len(k - 1L)) {
    for (i in seq_len(k - gap)) {
      left <- points[i]
      right <- points[i + gap]
      if (significant(left, right)) {
        return(bind_rows(tibble(starts = left, ends = right),
                         search(s, left), search(right, e)))
      }
    }
  }
  NULL
}
one <- search(1L, n)
initial <- tibble(min_spacing = min(diff(grid(1L, n))),
                  max_spacing = max(diff(grid(1L, n))),
                  first_width = one$ends[1] - one$starts[1])
widths <- function(ci) {
  ci |> arrange(starts) |>
    transmute(index = row_number(), starts, ends, width = ends - starts,
              true_changes = map2_int(starts, ends,
                function(s, e) sum(s <= truth & truth < e)))
}
refined <- widths(two$intervals)
coarse <- widths(one)
limit <- max(refined$width, coarse$width) * 1.05
panel <- function(d, title) {
  ggplot(d, aes(index, width)) + geom_col(fill = "steelblue", width = 0.7) +
    coord_cartesian(ylim = c(0, limit)) +
    labs(x = "Interval index", y = "Length", title = title) +
    theme_book(8, minor_grid = FALSE)
}
signal <- ggplot(d, aes(index, x)) + geom_line(colour = "#777777") +
  scale_y_continuous(labels = book_ticks) +
  labs(x = "Time", y = expression(X[i]), title = "Signal") +
  theme_book(8, minor_grid = FALSE)
fig <- signal / (panel(refined, "NSP") | panel(coarse, "NSP(1)"))
save_plot(here("output", "figures", "fig-6-14_nsp-two-stage.pdf"),
          fig, width = 4.1456, height = 4.3706)
write_csv(refined, here("output", "results",
          "result-6-23_two-stage-lengths.csv"))
print(refined)
write_csv(coarse, here("output", "results",
          "result-6-25_one-stage-lengths.csv"))
print(coarse)
write_csv(initial, here("output", "results",
          "result-6-26_initial-grid.csv"))
print(initial)
