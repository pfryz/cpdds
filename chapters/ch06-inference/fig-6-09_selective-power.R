# Figure 6.9 (Fig:ch6-psi_power)
# Section 6.5.4, Increasing power by conditioning on less information.
# Classify selected changes using the strict tolerance in the null.
# Packages: ChangepointInference, ggplot2, here, patchwork, purrr, readr,
#   tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-09_selective-power.pdf.
# Output: output/results/fig-6-09_selective-p-values.csv.
# Run time: several minutes uncached.

library(ChangepointInference)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "selective_inference.R"))
source(here("R", "binary_selective_tail.R"))

n <- 500
tau <- 50
h <- 30
cache <- here("output", "results", "fig-6-09_selective-p-values.csv")
if (!file.exists(cache)) {
  runs <- map(seq_len(1000), function(i) {
    x <- rnorm(n) + (seq_len(n) <= tau)
    fit <- changepoint_inference(x, "BS-fixed", 2, window_size = h, sig = 1)
    estimate <- fit$change_pts
    p <- fit$pvals
    edge <- which(estimate < h | estimate > n - h)
    p[edge] <- map_dbl(estimate[edge], ~ binary_selective_tail(x, .x, h))
    stopifnot(all(is.finite(p)), all(p >= 0 & p <= 1))
    tibble(replicate = i, estimate, p,
           distance = abs(estimate - tau), within = distance < h)
  }) |> list_rbind()
  tmp <- tempfile(tmpdir = dirname(cache))
  write_csv(runs, tmp)
  stopifnot(file.rename(tmp, cache))
}
runs <- read_csv(cache, show_col_types = FALSE)
stopifnot(all(runs$within == (runs$distance < h)))
fig <- pvalue_qq(runs$p[!runs$within]) | pvalue_qq(runs$p[runs$within])
ggsave(here("output", "figures", "fig-6-09_selective-power.pdf"),
       fig, width = 4.1456, height = 2.4182, device = book_pdf)
print(table(within = runs$within))
print(sum(runs$distance == h))
print(table(within = runs$within, finite_p = is.finite(runs$p)))
