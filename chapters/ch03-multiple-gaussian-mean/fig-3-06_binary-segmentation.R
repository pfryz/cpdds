# Figure 3.6 (ch3:fig:01)
# result-3-05
# result-3-06
# Section 3.4.1, Binary segmentation.
# Compare two spacings of opposite jumps under the same noise.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-3-06_binary-segmentation.pdf.
# Output: output/results/result-3-05_cusum-global.csv.
# Output: output/results/result-3-06_cusum-missed.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(4)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "nearby_changes.R"))

noise <- rnorm(200)
wide <- nearby_mean(80)
narrow <- nearby_mean(20)
left <- nearby_plot(wide, wide + noise)
right <- nearby_plot(narrow, narrow + noise)
ggsave(here("output", "figures", "fig-3-06_binary-segmentation.pdf"),
       left + right, width = 4.6063, height = 2.8066, device = book_pdf)
wide_peak <- tibble(tau = which.max(abs(cusum_profile(wide + noise))))
narrow_peak <- tibble(tau = which.max(abs(cusum_profile(narrow + noise))))
write_csv(wide_peak, here("output", "results", "result-3-05_cusum-global.csv"))
write_csv(narrow_peak,
          here("output", "results", "result-3-06_cusum-missed.csv"))
print(wide_peak)
print(narrow_peak)
