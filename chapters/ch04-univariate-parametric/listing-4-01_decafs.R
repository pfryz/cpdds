# listing-4-01
# Section 4.1.3, Example: Well-log data (revisited).
# Fit DeCAFS to cleaned borehole measurements.
# Packages: DeCAFS, here.
# Input: data/well_log_clean.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(DeCAFS)
library(here)

set.seed(1)
source(here("R", "well_log.R"))

fit <- DeCAFS(clean_well_log())
print(fit$changepoints)
