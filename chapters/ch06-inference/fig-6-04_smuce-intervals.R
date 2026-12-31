# Figure 6.4 (ch6:fig:teeth30smuce)
# result-6-07
# Section 6.4, SMUCE.
# Compare the location intervals with the nineteen known true splits.
# Packages: ggplot2, here, purrr, readr, stepR, tibble.
# Input: data/teeth30.csv.
# Output: output/figures/fig-6-04_smuce-intervals.pdf.
# Output: output/results/result-6-07_spurious-intervals.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(purrr)
library(readr)
library(stepR)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "smuce.R"))

d <- teeth30_data()
fit <- stepFit(d$observed, q = smuce_quantile(0.05), confband = TRUE)
bands <- head(jumpint(fit), -1)
ci <- tibble(start = bands$rightEndLeftBound, end = bands$rightEndRightBound)
tau <- which(diff(d$mean) != 0)
ci$contains_change <- map2_lgl(ci$start, ci$end, ~ any(tau >= .x & tau <= .y))
fig <- ggplot() +
  # Outline each interval so its extent does not depend on the pale fill.
  geom_rect(aes(xmin = start, xmax = end, ymin = -Inf, ymax = Inf), data = ci,
            fill = "#E3ECF4", colour = "#32668F", linewidth = 0.31) +
  geom_line(aes(index, observed), data = d, colour = "#838383",
            linewidth = 0.27) +
  # A narrow white edge separates the step from the observations in print.
  geom_line(aes(index, mean), data = d, colour = "white", linewidth = 1.18) +
  geom_line(aes(index, mean), data = d, colour = "#AA0000", linewidth = 0.7) +
  scale_y_continuous(labels = \(x) sub("^-", "\u2212", x)) +
  labs(x = "Time", y = "Value") + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-6-04_smuce-intervals.pdf"),
          fig, width = 4.1456, height = 3.2721)
result <- tibble(intervals = nrow(ci), empty = sum(!ci$contains_change))
write_csv(result, here("output", "results",
          "result-6-07_spurious-intervals.csv"))
print(result)
