# Figure 6.1 (Fig:ch6-histpsi)
# result-6-01
# Section 6.2, Challenges of multiple change-point inference.
# Test the two samples formed at the estimated CUSUM maximum.
# Packages: ggplot2, here, purrr, readr, tibble.
# Input: simulated standard normal observations.
# Output: output/figures/fig-6-01_selected-p-values.pdf.
# Output: output/results/result-6-01_valid-tests.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "single_change.R"))

p <- map_dbl(seq_len(1000), function(i) {
  x <- rnorm(100)
  tau <- which.max(abs(cusum_profile(x)))
  if (tau < 2L || tau > 98L) return(NA_real_)
  t.test(x[seq_len(tau)], x[(tau + 1):100])$p.value
})
values <- tibble(p = p[!is.na(p)])
fig <- ggplot(values, aes(p)) +
  geom_histogram(breaks = seq(0, 1, 0.05), fill = "grey70", colour = "white",
                 linewidth = 0.3) +
  labs(x = "p-value", y = "Frequency") + theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-6-01_selected-p-values.pdf"),
       fig, width = 4.1456, height = 3.2721, device = book_pdf)
result <- tibble(trials = length(p), recorded = nrow(values))
write_csv(result, here("output", "results",
          "result-6-01_valid-tests.csv"))
print(result)
