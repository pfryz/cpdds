# Figure 2.3 (Fig:ch2-3)
# result-2-04
# Section 2.1.2, Properties of the test.
# Show noisy CUSUM paths and the sampling distribution of their maximiser.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, tibble, tidyr.
# Input: simulated Gaussian noise.
# Output: output/figures/fig-2-03_cusum-localisation.pdf.
# Output: output/results/result-2-04_jump-location-scaling.csv.
# Run time: a few seconds.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

design <- tibble(n = c(100, 400, 100), jump = c(1, 1, 2))
panels <- list()
for (i in seq_len(nrow(design))) {
  n <- design$n[i]
  tau <- 0.4 * n
  mean_signal <- rep(c(design$jump[i], 0), c(tau, n - tau))
  paths <- vapply(seq_len(1000), function(j) {
    cusum_profile(rnorm(n) + mean_signal)
  }, numeric(n - 1L))
  k <- seq_len(n - 1L)
  expected <- tibble(k, contrast = cusum_profile(mean_signal))
  draws <- tibble(k = rep(k, 25), id = rep(seq_len(25), each = n - 1L),
                  contrast = as.vector(paths[, seq_len(25)]))
  make_trace <- function(local) {
    keep <- if (local) (tau - 25):(tau + 25) else k
    scale <- if (local) 1 else n
    ggplot(filter(draws, k %in% keep), aes(k / scale, contrast)) +
      geom_line(aes(group = id), colour = "#858585", linewidth = 0.18) +
      geom_line(data = filter(expected, k %in% keep), colour = "white",
                linewidth = 1.05) +
      geom_line(data = filter(expected, k %in% keep), linewidth = 0.7) +
      coord_cartesian(ylim = c(0, 12)) +
      labs(x = if (local) "Time" else "Rescaled time", y = "CUSUM") +
      theme_book(6.6, minor_grid = FALSE)
  }
  # The histograms use the maxima of the signed CUSUM paths.
  locations <- tibble(split = apply(paths, 2, which.max))
  histogram <- ggplot(locations, aes(split, after_stat(density))) +
    geom_histogram(bins = 20, colour = "black", fill = "white",
                   linewidth = 0.2) +
    labs(x = expression(hat(tau)), y = NULL) +
  theme_book(6.6, minor_grid = FALSE)
  panels <- c(panels, list(make_trace(FALSE), make_trace(TRUE), histogram))
}
save_plot(here("output", "figures", "fig-2-03_cusum-localisation.pdf"),
          wrap_plots(panels, ncol = 3), width = 4.6063, height = 4.6061)
scaling <- tibble(jump_ratio = 0.5, error_ratio = 1 / jump_ratio^2)
write_csv(scaling,
          here("output", "results", "result-2-04_jump-location-scaling.csv"))
print(scaling)
