# Figure 4.10 (Fig:ch4-calcium-monotonicity)
# result-4-14
# Section 4.1.5, Example: Calcium imaging data.
# Compare geometric-decay fits with signed and positive jumps.
# Packages: FastLZeroSpikeInference, ggplot2, here, readr, tibble.
# Input: data/calcium.csv.
# Output: output/figures/fig-4-10_calcium-positivity.pdf.
# Output: output/results/result-4-14_negative-spikes.csv.
# Run time: a second.

library(FastLZeroSpikeInference)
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
signed <- spike_fit(spike_path(y, FALSE), 12)
positive <- spike_fit(spike_path(y, TRUE), 11)
stopifnot(length(signed$spikes) == length(truth),
          length(positive$spikes) == length(truth))
fig <- calcium_panel(y, truth, signed, positive)
ggsave(here("output", "figures", "fig-4-10_calcium-positivity.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
summary <- tibble(negative_jumps = length(signed$negative),
                  positive_jumps = length(signed$spikes))
write_csv(summary, here("output", "results",
          "result-4-14_negative-spikes.csv"))
print(summary)
