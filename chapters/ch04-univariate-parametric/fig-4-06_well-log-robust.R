# Figure 4.6 (Fig:ch4-Well2b)
# result-4-01
# Section 4.1.3, Example: Well-log data (revisited).
# Compare robust and squared-error splits on the raw well log.
# Packages: changepoint, ggplot2, here, readr, robseg, tibble.
# Input: data/well_log_raw.csv.
# Output: output/figures/fig-4-06_well-log-robust.pdf.
# Output: output/results/result-4-01_biweight-penalty.csv.
# Run time: a second.

library(changepoint)
library(ggplot2)
library(here)
library(readr)
library(robseg)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

raw <- read_csv(here("data", "well_log_raw.csv"), show_col_types = FALSE)
x <- raw$measurement
sigma <- well_log_scale()
penalty <- 5e8
robust <- fpop_intern(x, "Outlier", lthreshold = 2 * sigma, pen.value = penalty)
tau <- head(robust$cpts, -1)
ls_fit <- cpt.mean(x, method = "PELT", penalty = "Manual", pen.value = penalty)
extra <- setdiff(cpts(ls_fit), tau)
fig <- well_log_plot(x) +
  geom_vline(xintercept = extra, colour = "lightblue", linetype = 2) +
  geom_vline(xintercept = tau, colour = "red", linetype = 2)
result <- tibble(penalty, sigma, robust_changes = length(tau),
                 squared_error_changes = length(cpts(ls_fit)))
write_csv(result, here("output", "results", "result-4-01_biweight-penalty.csv"))
print(result)
ggsave(here("output", "figures", "fig-4-06_well-log-robust.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
