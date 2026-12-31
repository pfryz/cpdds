# Figure 3.29 (Fig:ch3-Well_Robust2)
# Figure 3.30 (Fig:ch3-Well_Robust2b)
# result-3-61
# result-3-62
# result-3-63
# Section 3.10.5, Robust implementation.
# Plot the optimal and WBS costs and inspect the eleven-change fit.
# Packages: breakfast, changepoint, ggplot2, here, purrr, readr, tibble.
# Input: both well-log CSVs.
# Output: output/figures/fig-3-29_well-log-elbow.pdf.
# Output: output/figures/fig-3-30_well-log-eleven.pdf.
# Output: output/results/result-3-61_elbow-count.csv.
# Run time: a second.

library(breakfast)
library(changepoint)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
sigma_sq <- well_log_scale()^2
penalty <- 2 * sigma_sq * log(length(x))
fit <- cpt.mean(x, method = "PELT", penalty = "CROPS",
                pen.value = penalty * c(1, 200))
matrix <- cpts.full(fit)
splits <- lapply(seq_len(nrow(matrix)), function(i) {
  as.numeric(na.omit(matrix[i, ]))
})
optimal <- tibble(n = lengths(splits),
  rss = map_dbl(splits, ~ segment_rss(x, .x)))
path <- sol.wbs(x)$solution.path
counts <- seq(min(optimal$n), max(optimal$n))
wbs <- tibble(n = counts,
              rss = map_dbl(n, function(k) segment_rss(x, head(path, k))))
fig <- ggplot(wbs, aes(n, rss / sigma_sq)) +
  geom_line(data = optimal, linewidth = 0.6) +
  geom_line(colour = "red", linewidth = 0.3) +
  geom_point(colour = "red", shape = 17, size = 1.1) +
  labs(x = "N", y = "RSS") + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-3-29_well-log-elbow.pdf"),
          fig, width = 3.6851, height = 2.4567)
# The manuscript selects the elbow visually at eleven changes.
chosen <- splits[[match(11L, optimal$n)]]
wbs_chosen <- sort(head(path, length(chosen)))
fit_plot <- well_log_plot(x, chosen)
save_plot(here("output", "figures", "fig-3-30_well-log-eleven.pdf"),
          fit_plot, width = 4.6063, height = 2.6870)
comparison <- tibble(optimal = sort(chosen), wbs = wbs_chosen,
                     difference = wbs - optimal)
write_csv(comparison, here("output", "results", "result-3-61_elbow-count.csv"))
print(comparison)
