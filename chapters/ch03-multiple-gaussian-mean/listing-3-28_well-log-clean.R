# listing-3-28
# Section 3.10.1, Well-log data.
# Filter large well-log residuals.
# Packages: here, readr, tibble.
# Input: both well-log CSVs.
# Output: printed on the console.
# Run time: a few seconds.

library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "well_log.R"))

d <- well_log_residuals()
clean <- d[d$keep, ]
stopifnot(isTRUE(all.equal(clean$x, clean_well_log())))
print(tibble(total = nrow(d), retained = nrow(clean)))
