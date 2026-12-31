# Table 3.1 (ch3:tab:speed)
# Section 3.9.1, Speed considerations.
# Time eleven methods on the well log and on ten independent simulated pairs.
# Packages: breakfast, changepoint, dplyr, here, mosum, purrr, readr, tibble.
# Input: data/well_log_clean.csv and data/teeth.csv.
# Output: output/results/result-3-33_package-timings.csv.
# Output: output/results/result-3-33_timing-replicates.csv.
# Run time: several minutes for the benchmark, seconds with the replicate CSV.

library(breakfast)
library(changepoint)
library(dplyr)
library(here)
library(mosum)
library(purrr)
library(readr)
library(tibble)

set.seed(1)

well <- read_csv(here("data", "well_log_clean.csv"), show_col_types = FALSE)
teeth <- read_csv(here("data", "teeth.csv"), show_col_types = FALSE)
mu <- teeth$mean[teeth$design == "timing"]
# Measure model selection on the already computed path, as in Table 3.1.
time_methods <- function(x) {
  n <- length(x)
  penalty <- 2 * (mad(diff(x)) / sqrt(2))^2 * log(n)
  elapsed <- function(expr) unname(system.time(force(expr))["elapsed"]) * 1000
  ms <- c(
    PELT = elapsed(cpt.mean(x, penalty = "Manual", pen.value = penalty,
                            method = "PELT")),
    CROPS = elapsed(cpt.mean(x, penalty = "CROPS",
                             pen.value = penalty * c(1, 20), method = "PELT")),
    MOSUM1 = elapsed(mosum(x, G = ceiling(log(n)))),
    MOSUM2 = elapsed(mosum(x, G = round(n^(2 / 3)))),
    WBS = elapsed(sol.wbs(x)), WBS2 = elapsed(wbs2 <- sol.wbs2(x)),
    NOT = elapsed(not <- sol.not(x)), TGUH = elapsed(tguh <- sol.tguh(x)),
    sSIC = elapsed(model.ic(not)), thresholding = elapsed(model.thresh(tguh)),
    SDLL = elapsed(model.sdll(wbs2))
  )
  tibble(method = names(ms), elapsed_ms = unname(ms))
}
folder <- here("output", "results")
cache <- file.path(folder, "result-3-33_timing-replicates.csv")
if (!file.exists(cache)) {
  # Generate every input before any method can reset the random seed.
  inputs <- map(seq_len(10), function(i) {
    list(well_log = well$measurement, null = rnorm(length(mu)),
         frequent = mu + rnorm(length(mu)) / 5)
  })
  runs <- imap(inputs, function(signals, i) {
    imap(signals, function(x, design) {
      time_methods(x) |> mutate(design = design, replicate = i)
    }) |> list_rbind()
  }) |> list_rbind()
  temp <- tempfile(tmpdir = folder)
  write_csv(runs, temp)
  stopifnot(file.rename(temp, cache))
}
runs <- read_csv(cache, show_col_types = FALSE)
stopifnot(nrow(runs) == 330L)
table <- runs |> summarise(mean_ms = mean(elapsed_ms), .by = c(method, design))
write_csv(table, file.path(folder, "result-3-33_package-timings.csv"))
print(table, n = nrow(table))
