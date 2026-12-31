# Figure 6.11 (ch6:fig:POSIvMOSUMn2000)
# result-6-14
# result-6-15
# Section 6.5.6, Extensions and discussion.
# Compare local and selective p-values with Bonferroni correction.
# Packages: changepointsR, ggplot2, here, patchwork, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-11_mosum-psi-2000.pdf.
# Output: output/results/result-6-14_adjusted-long.csv.
# Output: output/results/fig-6-11_selective-fit.csv.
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

cache <- here("output", "results", "fig-6-11_selective-fit.csv")
s <- mosum_example(2000, cache)
top <- ggplot(s$d, aes(time)) + geom_line(aes(y = y)) +
  scale_y_continuous(labels = book_ticks) +
  geom_line(aes(y = mu), colour = "white", linewidth = 1.18) +
  geom_line(aes(y = mu), colour = "#AA0000", linewidth = 0.7) +
  labs(x = NULL, y = "Data") +
  theme_book(8, minor_grid = FALSE)
fig <- top / pvalue_panel(s, TRUE, 1e-7, 1)
save_plot(here("output", "figures", "fig-6-11_mosum-psi-2000.pdf"),
          fig, width = 4.6063, height = 4.6062)
write_csv(s$counts, here("output", "results",
          "result-6-14_adjusted-long.csv"))
print(s$counts)
