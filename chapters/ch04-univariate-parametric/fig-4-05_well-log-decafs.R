# Figure 4.5 (Fig:ch4-Well2)
# Section 4.1.3, Example: Well-log data (revisited).
# Fit the cleaned series with default DeCAFS parameters.
# Packages: DeCAFS, ggplot2, here, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-4-05_well-log-decafs.pdf.
# Run time: a second.

library(DeCAFS)
library(ggplot2)
library(here)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
fit <- DeCAFS(x)
tau <- fit$changepoints
d <- tibble(time = seq_along(x), mean = fit$signal,
            segment = cumsum(time %in% (tau + 1L)))
fig <- well_log_plot(x, tau) +
  geom_line(aes(time, mean, group = segment), data = d, colour = "lightblue",
            linewidth = 0.65)
ggsave(here("output", "figures", "fig-4-05_well-log-decafs.pdf"),
       fig, width = 4.6063, height = 3.0708, device = book_pdf)
