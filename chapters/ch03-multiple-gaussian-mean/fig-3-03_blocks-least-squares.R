# Figure 3.3 (ch3:fig:blobox), Section 3.3.1, Known number of changes.
# Compare the worst of eleven location errors over six sample sizes.
# Packages: changepoint, ggplot2, here, patchwork, purrr, readr, tibble, withr.
# Input: data/blocks.csv, the 2,048-point Donoho and Johnstone signal.
# Outputs: output/figures/fig-3-03_blocks-least-squares.pdf and
# output/results/fig-3-03_blocks-location-errors.csv.
# Run time: several minutes from scratch. The cached plot takes seconds.

library(changepoint)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "theme_book.R"))
blocks <- read_csv(here("data", "blocks.csv"), show_col_types = FALSE)$mean
sizes <- 500 * 2^(0:5)
sample_blocks <- function(n) {
  rows <- round(seq(1, length(blocks), length.out = n))
  blocks[rows]
}
fixed_count <- function(x) {
  cpts(cpt.mean(x, penalty = "None", method = "SegNeigh", Q = 12))
}
mu <- sample_blocks(500)
example <- tibble(time = seq_along(mu), mu, x = mu + 10 * rnorm(500))
split <- fixed_count(example$x)

# If an optimal penalised fit has eleven changes, it also minimises RSS
# among all fits with eleven changes. Fall back to Segment Neighbourhood
# whenever no penalty tried gives eleven changes.
least_squares <- function(x) {
  lower <- 0
  upper <- Inf
  penalty <- 100 * log(length(x))
  for (i in seq_len(16)) {
    fit <- cpt.mean(x, penalty = "Manual", pen.value = penalty,
                    method = "PELT", minseglen = 1)
    split <- cpts(fit)
    count <- length(split)
    if (count == 11L) return(split)
    if (count > 11L) lower <- penalty else upper <- penalty
    penalty <- if (is.infinite(upper)) 2 * lower else (lower + upper) / 2
  }
  fixed_count(x)
}
cache <- here("output", "results", "fig-3-03_blocks-location-errors.csv")
if (!file.exists(cache)) {
  simulate <- function(n) {
    mu <- sample_blocks(n)
    truth <- which(diff(mu) != 0)
    # The original reset seed 1 at the start of each sample size.
    errors <- with_seed(1, map_int(seq_len(250), function(i) {
      x <- mu + 10 * rnorm(n)
      split <- least_squares(x)
      stopifnot(length(split) == length(truth))
      max(abs(truth - split))
    }))
    tibble(n, replicate = seq_along(errors), max_error = errors)
  }
  draws <- list_rbind(map(sizes, simulate))
  temp <- tempfile(tmpdir = dirname(cache))
  write_csv(draws, temp)
  stopifnot(file.rename(temp, cache))
}
draws <- read_csv(cache, show_col_types = FALSE)
stopifnot(nrow(draws) == 1500, all(table(factor(draws$n, sizes)) == 250))
left <- ggplot(example, aes(time, x)) +
  geom_line(colour = "#777777", linewidth = 0.25) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(aes(y = mu), linewidth = 0.7) +
  geom_vline(xintercept = split, colour = "red", linetype = 2,
             linewidth = 0.35) +
  labs(x = "i", y = "Value") + theme_book(8, minor_grid = FALSE)
right <- ggplot(draws, aes(factor(n, sizes), max_error)) +
  geom_boxplot(outlier.size = 0.6) + coord_cartesian(ylim = c(1, 100)) +
  labs(x = "n", y = expression(max[j] * "|" * tau[j]^0 - hat(tau)[j] * "|")) +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-3-03_blocks-least-squares.pdf"),
          left + right, width = 4.6063, height = 2.8066)
