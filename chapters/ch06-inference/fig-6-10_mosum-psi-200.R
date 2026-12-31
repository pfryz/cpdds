# Figure 6.10 (ch6:fig:POSIvMOSUMn200)
# result-6-11
# result-6-12
# result-6-13
# Section 6.5.6, Extensions and discussion.
# Compare local and selective p-values with Bonferroni correction.
# Packages: changepointsR, ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-10_mosum-psi-200.pdf.
# Output: output/results/result-6-11_selected-count.csv.
# Output: output/results/fig-6-10_selective-fit.csv.
# Output: output/results/result-6-12_adjusted-detections.csv.
# Run time: several seconds to several minutes for selective inference.

library(changepointsR)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "mosum_inference.R"))

cache <- here("output", "results", "fig-6-10_selective-fit.csv")
s <- mosum_example(200, cache)
top <- ggplot(s$d, aes(time)) + geom_line(aes(y = y)) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(aes(y = mu), colour = "white", linewidth = 1.18) +
  geom_line(aes(y = mu), colour = "#AA0000", linewidth = 0.7) +
  labs(x = NULL, y = "Data") +
  theme_book(8, minor_grid = FALSE)
fig <- top / pvalue_panel(s, FALSE, 1e-10, 1) /
  pvalue_panel(s, TRUE, 1e-8, 200)
save_plot(here("output", "figures", "fig-6-10_mosum-psi-200.pdf"),
          fig, width = 4.1456, height = 5.5272)
selected <- tibble(changes = nrow(s$selected),
                   p_values = sum(is.finite(s$selected$p)))
write_csv(selected, here("output", "results",
          "result-6-11_selected-count.csv"))
print(selected)
write_csv(s$counts, here("output", "results",
          "result-6-12_adjusted-detections.csv"))
print(s$counts)
