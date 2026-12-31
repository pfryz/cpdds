# Figure 5.1 (Fig:ch5-nonpar-01)
# Section 5.1, Introduction.
# Compare level and sign contrasts before and after exponentiation.
# Packages: ggplot2, here, patchwork.
# Input: simulated Student observations.
# Output: output/figures/fig-5-01_rank-invariance.pdf.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)

set.seed(3)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

x <- rep(0:1, each = 150) + rt(300, 3) / sqrt(3)
y <- exp(x)
contrast <- function(x) abs(cusum_profile(x))
signs <- function(x) sign(x - median(x))
stopifnot(identical(signs(x), signs(y)))
top <- rank_panel(x, expression(X[i])) | rank_panel(y, expression(exp(X[i])))
middle <- rank_panel(contrast(x), expression(CUSUM(X[i]))) |
  rank_panel(contrast(y), expression(CUSUM(exp(X[i]))))
bottom <- rank_panel(contrast(signs(x)),
                     expression(CUSUM(sign(X[i] - median(bold(X)))))) |
  rank_panel(contrast(signs(y)),
             expression(CUSUM(sign(exp(X[i]) - median(exp(bold(X)))))))
fig <- top / middle / bottom
ggsave(here("output", "figures", "fig-5-01_rank-invariance.pdf"),
       fig, width = 4.1456, height = 4.7298, device = book_pdf)
