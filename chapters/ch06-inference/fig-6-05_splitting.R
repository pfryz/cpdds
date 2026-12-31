# Figure 6.5 (Fig:ch6-QQ)
# Section 6.5.2, Double dipping and sample splitting.
# Compare null p-values with data reuse and odd/even sample splitting.
# Packages: ChangepointInference, ggplot2, here, patchwork, purrr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-05_splitting.pdf.
# Run time: several seconds.

library(ChangepointInference)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "selective_inference.R"))

p <- map(seq_len(1000), function(i) {
  x <- rnorm(1000)
  odd <- seq(1, 1000, by = 2)
  tau <- changepoint_estimates(x, "BS", 2)$change_pts
  from_odd <- changepoint_estimates(x[odd], "BS", 2)$change_pts
  test <- function(y, b, h) {
    2 * pnorm(-abs(sum(local_contrast(length(y), b, h) * y)))
  }
  tibble(reuse = map_dbl(tau, ~ test(x, .x, 10)),
         split = map_dbl(from_odd, ~ test(x[-odd], .x, 5)))
}) |> list_rbind()
fig <- pvalue_qq(p$reuse) | pvalue_qq(p$split)
ggsave(here("output", "figures", "fig-6-05_splitting.pdf"),
       fig, width = 4.6063, height = 2.6870, device = book_pdf)
