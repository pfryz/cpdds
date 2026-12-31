# data-teeth, Figures 3.17, 3.22 (ch3:fig:sdll, ch3:fig:teeth) and Table 3.1
# Model selection and computation time
# Keep each teeth design with its own time index and noise level.
# Packages: dplyr, here, readr, tibble.
# Input: Chapter 3 teeth definitions.
# Output: data/teeth.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)
library(tibble)

set.seed(1)

short_mean <- rep(0:1, each = 10, times = 10)
timing_mean <- rep(0:1, each = 10, times = 500)
sdll_mean <- rep(0:1, each = 30, times = 5)
# The two plotting blocks restart at seed 1, sharing their first 200 errors.
noise <- rnorm(300)
selection <- tibble(design = "selection", index = seq_along(short_mean),
                    mean = short_mean, observed = short_mean + noise[1:200] / 2)
timing <- tibble(design = "timing", index = seq_along(timing_mean),
                 mean = timing_mean, observed = NA_real_)
sdll_easy <- tibble(design = "sdll_easy", index = seq_along(sdll_mean),
                    mean = sdll_mean, observed = sdll_mean + 0.8 * noise)
sdll_difficult <- sdll_easy |>
  mutate(design = "sdll_difficult", observed = sdll_mean + noise)
write_csv(bind_rows(selection, timing, sdll_easy, sdll_difficult),
          here("data", "teeth.csv"))
