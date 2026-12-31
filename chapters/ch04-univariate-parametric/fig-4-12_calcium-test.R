# Figure 4.12 (Fig:ch4-calcium-gfpop2)
# result-4-18
# result-4-19
# result-4-20
# result-4-21
# Section 4.1.5, Example: Calcium imaging data.
# Choose penalties on the first half and evaluate the second half.
# Packages: dplyr, FastLZeroSpikeInference, gfpop, ggplot2, here, purrr, readr,
#           tibble.
# Input: data/calcium.csv.
# Output: output/figures/fig-4-12_calcium-test.pdf.
# Output: output/results/result-4-18_test-spikes.csv.
# Output: output/results/result-4-19_test-distances.csv.
# Output: output/results/result-4-21_geometric-cutoff.csv.
# Run time: several seconds.

library(FastLZeroSpikeInference)
library(gfpop)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "calcium_spikes.R"))

data <- calcium_series()
n <- nrow(data) / 2
train <- data[seq_len(n), ]
test <- data[n + seq_len(n), ]
truth <- which(train$spike_count > 0)
# Penalties are selected using training observations and their spike bins.
penalties <- seq(0.5, 3, by = 0.1)
score <- map_dbl(penalties, function(penalty) {
  fit <- gfpop(train$fluorescence, decay_graph(penalty), type = "mean")
  vr_distance(truth, which(fit$states == "spike"), n)
})
penalty <- penalties[which.min(score)]
# The supplied analysis fixes this jump threshold before the test fit.
threshold <- 0.5
path <- spike_path(train$fluorescence, TRUE)
geo_score <- map_dbl(path$path_fits, function(fit) {
  trace <- rev(fit$estimated_calcium)
  vr_distance(truth, which(diff(trace) > threshold) + 1L, n)
})
lambda <- path$path_stats$lambda[which.min(geo_score)]
mon <- gfpop(test$fluorescence, decay_graph(penalty), type = "mean")
geo <- estimate_spikes(test$fluorescence, gam = 0.986, lambda = lambda,
                       constraint = TRUE, estimate_calcium = TRUE)
red <- list(signal = mon$parameters, spikes = which(mon$states == "spike"))
blue <- list(signal = geo$estimated_calcium,
             spikes = which(diff(geo$estimated_calcium) > threshold) + 1L)
truth <- which(test$spike_count > 0)
fig <- calcium_panel(test$fluorescence, truth, red, blue, ymax = NA_real_,
                     y_breaks = seq(0, max(test$fluorescence), by = 2.5)) +
  # The fits would otherwise cover the observations above the old limit.
  geom_point(data = \(d) dplyr::filter(d, fluorescence > 10),
             size = 0.25)
save_plot(here("output", "figures", "fig-4-12_calcium-test.pdf"),
          fig, width = 4.6063, height = 3.0708)
counts <- tibble(bins = n, seconds = n / 100, occupied_bins = length(truth),
                 reference_spikes = sum(test$spike_count))
write_csv(counts, here("output", "results",
          "result-4-18_test-spikes.csv"))
print(counts)
estimates <- list(red$spikes, blue$spikes)
# Also evaluate the stored choices in the authors' plotting script.
old_lambda <- path$path_stats$lambda[97]
old_geo <- estimate_spikes(test$fluorescence, gam = 0.986, lambda = old_lambda,
                           constraint = TRUE, estimate_calcium = TRUE)
old_mon <- gfpop(test$fluorescence, decay_graph(1.1), type = "mean")
old_estimates <- list(which(old_mon$states == "spike"),
                      which(diff(old_geo$estimated_calcium) > threshold) + 1L)
comparison <- tibble(method = c("monotone", "geometric"),
                     penalty = c(penalty, lambda),
                     training_vr = c(min(score), min(geo_score)),
                     estimated_spikes = lengths(estimates),
                     vr = map_dbl(estimates, ~ vr_distance(truth, .x, n)),
                     source_alignment = map_dbl(estimates, function(s) {
                       vr_distance(truth + 1L, s, n)
                     }),
                     source_penalty = c(1.1, old_lambda),
                     source_vr = map_dbl(old_estimates, function(s) {
                       vr_distance(truth + 1L, s, n)
                     }))
write_csv(comparison, here("output", "results",
          "result-4-19_test-distances.csv"))
print(comparison)
cutoff <- tibble(threshold)
write_csv(cutoff, here("output", "results",
          "result-4-21_geometric-cutoff.csv"))
print(cutoff)
