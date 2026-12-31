# Figure 5.2 (Fig:ch5-nonpar-02)
# result-5-02
# Section 5.3.3, Implementation details and comparisons.
# Compare quantile signs with the Mann-Whitney scan.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated exponential observations.
# Output: output/figures/fig-5-02_quantile-changes.pdf.
# Output: output/results/result-5-02_quantile-location.csv.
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

x <- c(rexp(200) - log(2), -(rexp(200) - log(2)))
at_quantile <- function(p) abs(cusum_profile(sign(x - quantile(x, p))))
median_score <- at_quantile(0.5)
upper <- at_quantile(0.8)
mw <- abs(rank_score(x))
top <- rank_panel(x, expression(X[i])) |
  rank_panel(median_score, expression(CUSUM(sign(X[i] - median(bold(X))))))
bottom <- rank_panel(upper, expression(CUSUM(sign(X[i] - q[0.8])))) |
  rank_panel(mw, expression("|" * D[1] * "|"))
fig <- top / bottom
ggsave(here("output", "figures", "fig-5-02_quantile-changes.pdf"),
       fig, width = 4.1456, height = 4.1209, device = book_pdf)
result <- tibble(method = c("median signs", "80% quantile signs",
                           "Mann-Whitney"),
                 location = c(which.max(median_score), which.max(upper),
                              which.max(mw)))
write_csv(result, here("output", "results",
                       "result-5-02_quantile-location.csv"))
print(result)
