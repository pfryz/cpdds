# Figure 3.16 (ch3:fig:sdll_01)
# result-3-29
# result-3-30
# Section 3.8.2, Steepest Drop to Low Levels.
# Compare SDLL selections and the fifteen largest path contrasts.
# Packages: breakfast, ggplot2, here, patchwork, readr, tibble.
# Input: data/multiscale.csv.
# Output: output/figures/fig-3-16_sdll-multiscale.pdf.
# Output: output/results/result-3-29_multiscale-counts.csv.
# Run time: a second.

library(breakfast)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "sdll_panels.R"))

data <- read_csv(here("data", "multiscale.csv"), show_col_types = FALSE)
easy <- sdll_panels(data$easy, data$mean)
difficult <- sdll_panels(data$difficult, data$mean)
fig <- wrap_plots(c(easy$plots, difficult$plots), ncol = 2)
ggsave(here("output", "figures", "fig-3-16_sdll-multiscale.pdf"),
       fig, width = 4.6063, height = 4.4681, device = book_pdf)
counts <- tibble(design = c("easy", "difficult"),
                 selected = c(easy$selected, difficult$selected),
                 shortfall = c(easy$shortfall, difficult$shortfall))
write_csv(counts,
          here("output", "results", "result-3-29_multiscale-counts.csv"))
print(counts)
