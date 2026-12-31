# Figure 4.9 (Fig:ch4-calciumL1)
# result-4-07
# result-4-09
# result-4-10
# result-4-11
# result-4-12
# result-4-13
# Section 4.1.5, Example: Calcium imaging data.
# Compare spike paths selected to match the observed reference count.
# Packages: FastLZeroSpikeInference, genlasso, ggplot2, here, patchwork,
# purrr, readr and tibble.
# Input: data/calcium.csv.
# Output: output/figures/fig-4-09_calcium-spikes.pdf.
# Output: output/results/result-4-07_vr-unit.csv.
# Output: output/results/result-4-09_calcium-decay.csv.
# Output: output/results/result-4-10_spike-count.csv.
# Output: output/results/result-4-11_spike-threshold.csv.
# Output: output/results/result-4-12_spike-distances.csv.
# Output: output/results/fig-4-09_threshold-grid.csv.
# Run time: several seconds.

library(FastLZeroSpikeInference)
library(genlasso)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "calcium_spikes.R"))

d <- head(calcium_series(), 1000)
y <- d$fluorescence
truth <- which(d$spike_count > 0)
n <- length(y)
# Reconstructed illustration of the unit change in the smoothed L1 distance.
before <- vr_distance(c(250, 500), 250, n)
extra <- vr_distance(c(250, 500), c(250, 750), n)
unit <- tibble(correct_spike = -before, isolated_spike = extra - before)
write_csv(unit, here("output", "results",
          "result-4-07_vr-unit.csv"))
print(unit)
gamma <- 0.986
baseline <- 0
lasso <- calcium_lasso(y, gamma)
jumps <- diff(lasso$beta)
# The caption defines spikes by fluorescence increases. Use the largest
# penalty that gives the reference count when several path entries qualify.
fit_at_count <- function(cutoff) {
  counts <- colSums(jumps > cutoff)
  j <- which(counts == length(truth))[1]
  stopifnot(!is.na(j))
  list(signal = lasso$beta[, j], spikes = which(jumps[, j] > cutoff) + 1L,
       index = j)
}
plain <- fit_at_count(0)
threshold <- 0.26
post <- fit_at_count(threshold)
l0 <- spike_fit(spike_path(y, FALSE), 12)
fig <- calcium_panel(y, truth, plain, post) / calcium_panel(y, truth, l0)
ggsave(here("output", "figures", "fig-4-09_calcium-spikes.pdf"),
       fig, width = 4.6063, height = 4.6062, device = book_pdf)
settings <- tibble(gamma, baseline)
write_csv(settings, here("output", "results",
          "result-4-09_calcium-decay.csv"))
print(settings)
counts <- tibble(method = c("Reference", "L1", "L1 threshold", "L0"),
                 spikes = lengths(list(truth, plain$spikes, post$spikes,
                                       l0$spikes)))
write_csv(counts, here("output", "results",
          "result-4-10_spike-count.csv"))
print(counts)
cutoff <- tibble(threshold, path_index = post$index, source_index = 120,
                 source_count = sum(jumps[, 120] > threshold))
write_csv(cutoff, here("output", "results",
          "result-4-11_spike-threshold.csv"))
print(cutoff)
# The source defines this threshold grid, then overwrites it before scoring.
# Recheck the grid conditional on detecting the reference number of spikes.
grid <- map(seq(0.2, 0.4, by = 0.01), function(h) {
  candidates <- which(colSums(jumps > h) == length(truth))
  vr <- map_dbl(candidates, function(j) {
    vr_distance(truth, which(jumps[, j] > h) + 1L, n)
  })
  tibble(threshold = h, matched_paths = length(vr),
         best_vr = if (length(vr)) min(vr) else NA_real_)
}) |> list_rbind()
write_csv(grid, here("output", "results", "fig-4-09_threshold-grid.csv"))
print(grid)
estimates <- list(post$spikes, l0$spikes)
distances <- tibble(method = c("L1 threshold", "L0"),
                    vr = map_dbl(estimates, ~ vr_distance(truth, .x, n)),
                    source_alignment = map_dbl(estimates, function(s) {
                      vr_distance(truth + 1L, s, n)
                    }))
write_csv(distances, here("output", "results",
          "result-4-12_spike-distances.csv"))
print(distances)
