# Figure 3.13 (ch3:fig:04)
# result-3-17
# Section 3.5.2, Isolate-Detect.
# Compare CUSUM maxima on two intervals ending just after the first jump.
# Packages: ggplot2, here, readr, tibble.
# Input: the simulated nearby-change example in Figure 3.7.
# Output: output/figures/fig-3-13_isolate-detect.pdf.
# Output: output/results/result-3-17_isolate-location.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(4)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "nearby_changes.R"))

x <- nearby_mean(20) + rnorm(200)
scan <- function(start) {
  tibble(b = start:89, value = abs(cusum_profile(x[start:90])))
}
wide <- scan(1)
narrow <- scan(71)
fig <- ggplot(tibble(time = seq_along(x), x), aes(time, x)) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(linewidth = 0.35) +
  geom_line(data = wide, aes(b, value), colour = "blue", linetype = 2) +
  geom_line(data = narrow, aes(b, value), colour = "red", linetype = 3) +
  geom_vline(xintercept = 80, colour = "brown", linetype = 2) +
  coord_cartesian(ylim = c(-2.5, 6)) + labs(x = "Time", y = "Value") +
  theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-3-13_isolate-detect.pdf"),
          fig, width = 3.4547, height = 2.3073)
peak <- wide[which.max(wide$value), ]
write_csv(peak, here("output", "results", "result-3-17_isolate-location.csv"))
print(peak)
