# Figure 6.3 (ch6:fig:smucehist)
# result-6-05
# result-6-06
# Section 6.4, SMUCE.
# Count the changes recovered in each of 1,000 paired experiments.
# Packages: dplyr, ggplot2, here, patchwork, purrr, readr, stepR, tibble.
# Input: data/teeth30.csv.
# Output: output/figures/fig-6-03_smuce-counts.pdf.
# Output: output/results/fig-6-03_smuce-replicates.csv.
# Output: output/results/result-6-05_smuce-coverage.csv.
# Run time: several minutes uncached, seconds from the replicate CSV.

library(dplyr)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(stepR)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "smuce.R"))

mu <- teeth30_data()$mean
n <- length(mu)
alpha <- c(0.05, 0.5)
cache <- here("output", "results", "fig-6-03_smuce-replicates.csv")
if (!file.exists(cache)) {
  q <- map(alpha, smuce_quantile)
  runs <- map(seq_len(1000), function(i) {
    x <- mu + rnorm(n) / 2
    count <- map_int(q, function(value) {
      length(stepFit(x, q = value)$leftEnd) - 1L
    })
    tibble(replicate = i, alpha, count)
  }) |> list_rbind()
  temp <- tempfile(tmpdir = dirname(cache))
  write_csv(runs, temp)
  stopifnot(file.rename(temp, cache))
}
runs <- read_csv(cache, show_col_types = FALSE)
panel <- function(level) {
  ggplot(filter(runs, alpha == level), aes(count)) +
    geom_histogram(binwidth = 1, fill = "grey70", colour = "white") +
    geom_vline(xintercept = 19, colour = "red") +
    coord_cartesian(xlim = c(5, 25)) +
    labs(x = "No. of estimated change-points", y = "Frequency",
         title = bquote(alpha == .(level))) + theme_book(8, minor_grid = FALSE)
}
fig <- panel(0.05) | panel(0.5)
ggsave(here("output", "figures", "fig-6-03_smuce-counts.pdf"),
       fig, width = 4.1456, height = 3.2721, device = book_pdf)
result <- summarise(runs, exact = sum(count == 19),
                    percent = 100 * mean(count == 19), .by = alpha)
write_csv(result, here("output", "results",
          "result-6-05_smuce-coverage.csv"))
print(result)
