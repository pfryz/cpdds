# Figure 7.6 (ch7:fig-power_Inspect)
# Section 7.4, Inspect.
# Find the CUSUM signal size giving half power in Gaussian noise.
# Packages: dplyr, ggplot2, here, InspectChangepoint, purrr, readr, RSpectra,
#   tibble, withr.
# Input: simulated Gaussian observations and the shared null calibration.
# Output: output/figures/fig-7-06_inspect-power.pdf.
# Output: output/results/fig-7-05_inspect-null.csv.
# Output: output/results/fig-7-06_inspect-power.csv.
# Run time: tens of minutes uncached, seconds with the saved curves.

library(dplyr)
library(ggplot2)
library(here)
library(InspectChangepoint)
library(purrr)
library(readr)
library(RSpectra)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "inspect_null.R"))
source(here("R", "inspect_power.R"))
source(here("R", "theme_book.R"))

cache <- here("output", "results", "fig-7-06_inspect-power.csv")
n <- 100
p <- 1000
sparsity <- 2^(0:9)
multiples <- c(0.5, 0.75, 1, 1.25, 1.5)
results <- if (file.exists(cache)) {
  read_csv(cache, show_col_types = FALSE)
} else {
  tibble()
}
if (nrow(results) < length(sparsity) * length(multiples)) {
  null <- inspect_null() |> filter(!split)
  noise <- map(seq_len(250), function(i) {
    x <- withr::with_seed(100000 + i, matrix(rnorm(p * n), nrow = p))
    cusum.transform(x)
  })
  # A unit mean jump at n/2 has expected CUSUM sqrt(n)/2 at that split.
  unit <- as.numeric(cusum.transform(rep(c(0, 1), each = n / 2)))
  unit <- unit / max(unit)
  for (mult in multiples) {
    calibration <- filter(null, multiple == mult)
    lambda <- unique(calibration$lambda)
    critical <- unname(quantile(calibration$stat, 0.99))
    for (d in sparsity) {
      if (nrow(results) && any(results$multiple == mult & results$d == d)) next
      parts <- map(noise, inspect_parts, d = d, lambda = lambda)
      power <- function(eta) {
        shift <- eta * unit / sqrt(d)
        mean(map_dbl(parts, inspect_shifted, shift, lambda) > critical)
      }
      lo <- 0
      hi <- 5
      while (power(hi) < 0.5) {
        lo <- hi
        hi <- 2 * hi
      }
      while (hi - lo > 0.1) {
        mid <- (lo + hi) / 2
        if (power(mid) >= 0.5) hi <- mid else lo <- mid
      }
      row <- tibble(d, multiple = mult, lambda, critical, lo, hi,
                    power_lo = power(lo), power_hi = power(hi),
                    eta = (lo + hi) / 2)
      results <- bind_rows(results, row)
      tmp <- tempfile(tmpdir = dirname(cache))
      write_csv(results, tmp)
      stopifnot(file.rename(tmp, cache))
      message("Completed d = ", d, ", lambda / lambda0 = ", mult)
    }
  }
}
stopifnot(nrow(results) == 50L, !anyDuplicated(results[c("d", "multiple")]),
          all(results$power_lo < 0.5), all(results$power_hi >= 0.5))
fig <- ggplot(results, aes(d, eta, colour = factor(multiple))) +
  geom_line(aes(linetype = factor(multiple))) +
  scale_linetype_manual(values = c("solid", "44", "13", "72", "4212"),
                        guide = "none") +
  scale_x_log10() +
  scale_colour_manual(values = c("black", "red", "#117634", "darkblue",
                                  "#1677AB"), guide = "none") +
  labs(x = "d", y = expression(eta)) + theme_book(8)
save_plot(here("output", "figures", "fig-7-06_inspect-power.pdf"),
          fig, width = 4.1456, height = 2.7636)
