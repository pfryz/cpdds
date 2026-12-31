# Figure 3.17 (ch3:fig:sdll)
# result-3-31
# result-3-32
# Section 3.8.2, Steepest Drop to Low Levels.
# Compare SDLL selections and the fifteen largest path contrasts.
# Packages: breakfast, ggplot2, here, patchwork, readr, tibble.
# Input: data/teeth.csv.
# Output: output/figures/fig-3-17_sdll-teeth.pdf.
# Output: output/results/result-3-31_teeth-counts.csv.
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

data <- read_csv(here("data", "teeth.csv"), show_col_types = FALSE)
fits <- function(design) {
  d <- data[data$design == design, ]
  sdll_panels(d$observed, d$mean)
}
easy <- fits("sdll_easy")
difficult <- fits("sdll_difficult")
fig <- wrap_plots(c(easy$plots, difficult$plots), ncol = 2)
ggsave(here("output", "figures", "fig-3-17_sdll-teeth.pdf"),
       fig, width = 4.6063, height = 4.4681, device = book_pdf)
counts <- tibble(design = c("easy", "difficult"),
                 selected = c(easy$selected, difficult$selected),
                 shortfall = c(easy$shortfall, difficult$shortfall))
write_csv(counts, here("output", "results", "result-3-31_teeth-counts.csv"))
print(counts)
