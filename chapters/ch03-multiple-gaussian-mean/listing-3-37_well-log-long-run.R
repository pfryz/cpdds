# listing-3-37
# Section 3.10.5, Well-log data.
# Inflate the PELT penalty for serial dependence.
# Packages: changepoint, here, readr.
# Input: data/well_log_clean.csv and data/well_log_raw.csv.
# Output: printed on the console.
# Run time: a few seconds.

library(changepoint)
library(here)
library(readr)

set.seed(1)
source(here("R", "well_log.R"))

x <- clean_well_log()
res <- well_log_residuals()
noise <- res$residual[res$keep]
sigma <- sqrt(mean(noise^2))
rho <- as.numeric(acf(noise, plot = FALSE)$acf)
inflation <- 1 + 2 * sum(rho[2:9])
fit <- cpt.mean(x, method = "PELT", penalty = "Manual",
                pen.value = 2 * inflation * sigma^2 * log(length(x)))
print(cpts(fit))
