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
  geom_rect(aes(xmin = start, xmax = end, ymin = -Inf, ymax = Inf), data = ci,
            fill = "steelblue", alpha = 0.15) +
  geom_vline(xintercept = c(ci$start, ci$end), colour = "steelblue",
             linewidth = 0.3, alpha = 0.5) +
  geom_line(aes(index, observed), data = d, colour = "grey") +
  geom_line(aes(index, mean), data = d, colour = "red") +
  labs(x = "Time", y = "Value") + theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-6-04_smuce-intervals.pdf"),
       fig, width = 4.1456, height = 3.2721, device = book_pdf)
result <- tibble(intervals = nrow(ci), empty = sum(!ci$contains_change))
write_csv(result, here("output", "results",
          "result-6-07_spurious-intervals.csv"))
print(result)
