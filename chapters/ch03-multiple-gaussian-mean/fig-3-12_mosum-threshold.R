# Figure 3.12 (ch3:fig:03)
# result-3-16
# Section 3.5.1, Moving sums.
# Locate the peaks of the short-bandwidth absolute moving sum.
# Packages: ggplot2, here, readr, tibble.
# Input: the simulated nearby-change example in Figure 3.7.
# Output: output/figures/fig-3-12_mosum-threshold.pdf.
# Output: output/results/result-3-16_mosum-peaks.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(4)
source(here("R", "nearby_changes.R"))
source(here("R", "theme_book.R"))

mu <- nearby_mean(20)
x <- mu + rnorm(length(mu))
n <- length(x)
h <- 10
k <- h:(n - h)
sums <- c(0, cumsum(x))
value <- abs(2 * sums[k + 1] - sums[k - h + 1] - sums[k + h + 1]) /
  sqrt(2 * h)
scan <- numeric(n)
scan[k] <- value
cutoff <- sqrt(4 * log(n))
d <- tibble(time = seq_len(n), scan)
fig <- ggplot(d, aes(time, scan)) + geom_line(linewidth = 0.4) +
  geom_hline(yintercept = cutoff, colour = "red", linetype = 2) +
  coord_cartesian(ylim = c(0, 5)) + labs(x = "Time", y = "|MOSUM|") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-3-12_mosum-threshold.pdf"),
       fig, width = 3.4547, height = 2.3073, device = book_pdf)
# Compare the largest peak in each true location's half-spacing window.
truth <- which(diff(mu) != 0)
tau <- vapply(truth, function(b) {
  window <- (b - h + 1):(b + h - 1)
  window[which.max(scan[window])]
}, integer(1))
peaks <- tibble(truth, tau, statistic = scan[tau], cutoff)
write_csv(peaks, here("output", "results", "result-3-16_mosum-peaks.csv"))
print(peaks)
