# Figure 4.2 (Fig:ch4-timings)
# Section 4.1.2, The FPOP family of algorithms.
# Measure the two algorithms on ten paired signals at each sample size.
# Packages: changepoint, dplyr, fpopw, ggplot2, here, purrr, readr,
# tibble and withr.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-4-02_pelt-fpop-timings.pdf.
# Output: output/results/fig-4-02_timing-replicates.csv.
# Run time: several minutes for 440 timings, seconds from the saved CSV.

library(changepoint)
library(dplyr)
library(fpopw)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

sizes <- 100 * 2^(0:10)
cache <- here("output", "results", "fig-4-02_timing-replicates.csv")
if (!file.exists(cache)) {
  # Each seed supplies a common prefix at every size and in both designs.
  signals <- map(1:10, function(seed) {
    withr::with_seed(seed, rnorm(max(sizes)))
  })
  time_fit <- function(expr) {
    start <- Sys.time()
    force(expr)
    as.numeric(difftime(Sys.time(), start, units = "secs"))
  }
  runs <- map(sizes, function(n) {
    imap(signals, function(x, k) {
      noise <- head(x, n)
      map(c("constant", "staircase"), function(design) {
        y <- noise
        if (design == "staircase") y <- y + ceiling(seq_len(n) / 100)
        penalty <- 2 * log(n)
        tibble(n = n, replicate = k, design = design,
               method = c("FPOP", "PELT"), seconds = c(
                 time_fit(Fpop(y, penalty)),
                 time_fit(cpt.mean(y, method = "PELT", penalty = "Manual",
                                   pen.value = penalty))))
      }) |> list_rbind()
    }) |> list_rbind()
  }) |> list_rbind()
  tmp <- tempfile(tmpdir = dirname(cache))
  write_csv(runs, tmp)
  stopifnot(file.rename(tmp, cache))
}
runs <- read_csv(cache, show_col_types = FALSE)
times <- summarise(runs, seconds = mean(seconds), .by = c(n, method, design))
print(times, n = Inf)
fig <- ggplot(times, aes(n, seconds, colour = method, linetype = design)) +
  geom_line() +
  geom_point(data = filter(times, method == "FPOP"), size = 1.25, shape = 16) +
  scale_x_log10() + scale_y_log10(labels = book_ticks) +
  scale_colour_manual(values = c(FPOP = "red", PELT = "black")) +
  scale_linetype_manual(values = c(constant = "solid", staircase = "dashed")) +
  labs(x = "n", y = "Elapsed time (sec)") + theme_book() +
  theme(legend.position = "none")
save_plot(here("output", "figures", "fig-4-02_pelt-fpop-timings.pdf"),
          fig, width = 4.6063, height = 3.0708)
