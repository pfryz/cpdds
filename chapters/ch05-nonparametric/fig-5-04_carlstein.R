# Figure 5.4 (Fig:ch5-carlstein)
# result-5-04
# Section 5.5.4, Implementation details and examples.
# Compare signed and absolute aggregation across empirical thresholds.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated Student observations.
# Output: output/figures/fig-5-04_carlstein.pdf.
# Output: output/results/result-5-04_variance-location.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

level <- rep(0:1, c(100, 200)) + rt(300, 3)
spread <- rep(c(1, 3), c(200, 100)) * rt(300, 3)
top <- rank_panel(level, expression(X[i]), tau = 100) |
  rank_panel(spread, expression(X[i]), tau = 200)
panels <- function(modulus, label) {
  rank_panel(carlstein(level, modulus), label, c(-0.3, 1.6), 100) |
    rank_panel(carlstein(spread, modulus), label, c(-0.3, 1.6), 200)
}
fig <- top / panels(TRUE, "Carlstein (modulus)") /
  panels(FALSE, "Carlstein (signed)")
ggsave(here("output", "figures", "fig-5-04_carlstein.pdf"),
       fig, width = 4.1456, height = 4.1209, device = book_pdf)
at_change <- row_cusums(outer(spread, spread, ">="), FALSE)[, 200]
result <- tibble(positive = sum(at_change > 1e-12),
                 negative = sum(at_change < -1e-12),
                 zero = sum(abs(at_change) <= 1e-12))
write_csv(result, here("output", "results",
                       "result-5-04_variance-location.csv"))
print(result)
