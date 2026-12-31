# Figure 2.9 (Fig:ch2-6)
# Section 2.1.6, Impact of model error.
# Compare locations of false positives under Gaussian and Student noise.
# Packages: dplyr, ggplot2, here, patchwork, purrr, tibble.
# Input: simulated Gaussian and unit-variance Student t(5) samples.
# Output: output/figures/fig-2-09_heavy-tails.pdf.
# Run time: under a minute.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

n <- 1000
# A minimum length of 25 admits splits from 25 through 975, inclusive.
eligible <- 25:(n - 25)
simulate <- function(law) {
  splits <- vapply(seq_len(100000), function(i) {
    x <- if (law == "Gaussian") rnorm(n) else rt(n, 5) * sqrt(3 / 5)
    lr <- cusum_profile(x)^2
    full <- which.max(lr)
    trimmed <- eligible[which.max(lr[eligible])]
    c(if (lr[full] > 10.8) full else NA_integer_,
      if (lr[trimmed] > 10.45) trimmed else NA_integer_)
  }, integer(2))
  tibble(law, full = splits[1, ], trimmed = splits[2, ])
}
splits <- list_rbind(map(c("Gaussian", "Student"), simulate))
histogram <- function(split) {
  d <- tibble(law = splits$law, location = split) |>
    filter(!is.na(location))
  ggplot(d, aes(location)) +
    geom_histogram(data = filter(d, law == "Student"), bins = 40,
                   colour = "black", fill = "#28789E", linewidth = 0.25) +
    geom_histogram(data = filter(d, law == "Gaussian"), bins = 40,
                   colour = "black", fill = "pink", linewidth = 0.25) +
    stat_bin(data = filter(d, law == "Gaussian"), bins = 40, geom = "point",
             aes(y = after_stat(ifelse(count > 0, count, NA_real_))),
             size = 0.55, na.rm = TRUE) +
    coord_cartesian(ylim = c(0, 2000)) +
    labs(x = expression(hat(tau)), y = "Count") +
  theme_book(8, minor_grid = FALSE)
}
fig <- histogram(splits$full) + histogram(splits$trimmed)
save_plot(here("output", "figures", "fig-2-09_heavy-tails.pdf"),
          fig, width = 4.6063, height = 3.0708)
