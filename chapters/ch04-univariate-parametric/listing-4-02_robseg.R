# listing-4-02
# Section 4.1.3, Example: Well-log data (revisited).
# Apply biweight loss to the raw well log.
# Packages: here, readr, robseg.
# Input: data/well_log_raw.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(here)
library(readr)
library(robseg)

set.seed(1)
source(here("R", "well_log.R"))

raw <- read_csv(here("data", "well_log_raw.csv"), show_col_types = FALSE)
fit <- fpop_intern(raw$measurement, "Outlier",
                   lthreshold = 2 * well_log_scale(), pen.value = 5e8)
print(fit$cpts)
