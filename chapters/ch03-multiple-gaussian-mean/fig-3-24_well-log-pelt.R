# Figure 3.24 (Fig:ch3-Well_PELT)
# result-3-48
# Section 3.10.2, Penalised cost.
# Compare the noise-scaled PELT fit with the best thirteen-change fit.
# Packages: changepoint, ggplot2, here, patchwork, readr, tibble.
# Input: both well-log CSVs.
# Output: output/figures/fig-3-24_well-log-pelt.pdf.
# Output: output/results/result-3-48_pelt-count.csv.
# Run time: a second.

library(changepoint)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
sigma <- well_log_scale()
pelt <- cpt.mean(x, method = "PELT", penalty = "Manual",
                 pen.value = 2 * sigma^2 * log(length(x)))
fixed <- cpt.mean(x, method = "SegNeigh", penalty = "None", Q = 14)
fig <- well_log_plot(x, cpts(pelt)) / well_log_plot(x, cpts(fixed))
ggsave(here("output", "figures", "fig-3-24_well-log-pelt.pdf"),
       fig, width = 4.6063, height = 3.8385, device = book_pdf)
count <- tibble(changes = length(cpts(pelt)))
write_csv(count, here("output", "results", "result-3-48_pelt-count.csv"))
print(count)
