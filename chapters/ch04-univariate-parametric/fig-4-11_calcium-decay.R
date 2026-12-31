# Figure 4.11 (Fig:ch4-calcium-gfpop)
# result-4-15
# result-4-16
# result-4-17
# Section 4.1.5, Example: Calcium imaging data.
# Compare two models of fluorescence decay between positive spikes.
# Packages: FastLZeroSpikeInference, gfpop, ggplot2, here, readr, tibble.
# Input: data/calcium.csv.
# Output: output/figures/fig-4-11_calcium-decay.pdf.
# Output: output/results/result-4-15_graph-penalty.csv.
# Output: output/results/result-4-16_decay-timings.csv.
# Run time: a second.

library(FastLZeroSpikeInference)
library(gfpop)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "calcium_spikes.R"))

d <- head(calcium_series(), 1000)
y <- d$fluorescence
truth <- which(d$spike_count > 0)
penalty <- 1.2
graph <- decay_graph(penalty)
start <- Sys.time()
monotone <- gfpop(y, graph, type = "mean")
graph_time <- as.numeric(difftime(Sys.time(), start, units = "secs"))
start <- Sys.time()
path <- spike_path(y, TRUE)
path_time <- as.numeric(difftime(Sys.time(), start, units = "secs"))
geometric <- spike_fit(path, 11)
red <- list(signal = monotone$parameters,
            spikes = which(monotone$states == "spike"))
fig <- calcium_panel(y, truth, red, geometric)
ggsave(here("output", "figures", "fig-4-11_calcium-decay.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
settings <- tibble(penalty, reference = length(truth),
                   monotone = length(red$spikes),
                   geometric = length(geometric$spikes))
write_csv(settings, here("output", "results",
          "result-4-15_graph-penalty.csv"))
print(settings)
timings <- tibble(method = c("monotone", "geometric path"),
                  seconds = c(graph_time, path_time))
write_csv(timings, here("output", "results",
          "result-4-16_decay-timings.csv"))
print(timings)
