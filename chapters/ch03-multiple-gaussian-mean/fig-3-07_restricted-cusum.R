# Figure 3.7 (ch3:fig:02)
# result-3-07
# Section 3.4.2, Wild binary segmentation.
# Compare the full scan with an interval surrounding the middle jump.
# Packages: ggplot2, here, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-3-07_restricted-cusum.pdf.
# Output: output/results/result-3-07_localised-cusum.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(4)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "nearby_changes.R"))

mu <- nearby_mean(20)
x <- mu + rnorm(length(mu))
window <- 66:135
fig <- nearby_plot(mu, x, window)
ggsave(here("output", "figures", "fig-3-07_restricted-cusum.pdf"),
       fig, width = 3.4547, height = 2.3073, device = book_pdf)
peak <- tibble(tau = window[which.max(abs(cusum_profile(x[window])))])
write_csv(peak, here("output", "results", "result-3-07_localised-cusum.csv"))
print(peak)
