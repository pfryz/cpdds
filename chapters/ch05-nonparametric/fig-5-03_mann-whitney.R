# Figure 5.3 (Fig:ch5-nonpar-03)
# result-5-03
# Section 5.3.3, Implementation details and comparisons.
# Compare three variance-change models with different centres.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian and exponential observations.
# Output: output/figures/fig-5-03_mann-whitney.pdf.
# Output: output/results/result-5-03_null-rank-prob.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(5)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

gaussian <- c(rnorm(300), 3 * rnorm(300))
mean_fixed <- c(rexp(300) - 1, 3 * (rexp(300) - 1))
median_fixed <- c(rexp(300) - log(2), 3 * (rexp(300) - log(2)))
pair <- function(x) {
  rank_panel(x, expression(X[i])) |
    rank_panel(abs(rank_score(x)), expression("|" * D[1] * "|"), c(0, 6))
}
fig <- pair(gaussian) / pair(mean_fixed) / pair(median_fixed)
ggsave(here("output", "figures", "fig-5-03_mann-whitney.pdf"),
       fig, width = 4.1456, height = 4.1209, device = book_pdf)
# Independent centred Gaussian variables have a centred Gaussian difference.
sd_difference <- sqrt(1 + 9)
result <- tibble(left_greater = pnorm(0, sd = sd_difference,
                                   lower.tail = FALSE),
                 right_greater = pnorm(0, sd = sd_difference))
write_csv(result, here("output", "results", "result-5-03_null-rank-prob.csv"))
print(result)
