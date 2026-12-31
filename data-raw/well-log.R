# data-well-log-raw and data-well-log-clean (Figures 1.2 and 3.18)
# Motivating examples and Well-log data
# Keep the original depth indices when applying the moving-median filter.
# Packages: here, readr, tibble.
# Input: data/oil.dat.
# Output: data/well_log_raw.csv, data/well_log_clean.csv.
# Run time: under a minute.

library(here)
library(readr)
library(tibble)

set.seed(1)

x <- scan(here("data", "oil.dat"), quiet = TRUE)
depth <- seq_along(x)
raw <- tibble(depth_index = depth, measurement = x)

# Section 3.9. The end windows shrink at the top and bottom of the borehole.
n <- length(x)
local_median <- vapply(depth, function(i) {
  median(x[max(1L, i - 25L):min(n, i + 25L)])
}, numeric(1))
keep <- abs(x - local_median) < 7500
clean <- tibble(
  index = seq_len(sum(keep)),
  depth_index = depth[keep],
  measurement = x[keep]
)
stopifnot(nrow(raw) == 4050L, nrow(clean) == 3956L)
write_csv(raw, here("data", "well_log_raw.csv"))
write_csv(clean, here("data", "well_log_clean.csv"))
