# Figure 3.28 (Fig:ch3-Well_Robust1)
# Section 3.10.5, Accounting for dependence.
# Inflate the PELT penalty using eight sample autocorrelations.
# Packages: changepoint, ggplot2, here, readr, tibble.
# Input: both well-log CSVs.
# Output: output/figures/fig-3-28_well-log-inflated-penalty.pdf.
# Run time: a second.

library(changepoint)
library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
d <- well_log_residuals()
residual <- d$residual[d$keep]
rho <- as.numeric(acf(residual, plot = FALSE)$acf)
inflation <- 1 + 2 * sum(rho[2:9])
sigma_sq <- mean(residual^2)
fit <- cpt.mean(x, method = "PELT", penalty = "Manual",
                pen.value = 2 * inflation * sigma_sq * log(length(x)))
fig <- well_log_plot(x, cpts(fit))
ggsave(here("output", "figures", "fig-3-28_well-log-inflated-penalty.pdf"),
       fig, width = 4.6063, height = 2.6870, device = book_pdf)
