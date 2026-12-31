# Figure 7.7 (ch7:fig_MultiD_nonIID)
# result-7-01
# result-7-02
# result-7-03
# result-7-04
# result-7-05
# result-7-06
# result-7-07
# Section 7.5, Beyond the independent Gaussian setting.
# Compare the first two Inspect detections under four noise models.
# Packages: dplyr, ggplot2, here, InspectChangepoint, purrr, readr, tibble,
#   withr.
# Input: simulated signals with 100 series.
# Output: output/figures/fig-7-07_inspect-noise.pdf.
# Output: output/results/result-7-01_inspect-counts.csv.
# Output: output/results/result-7-02_noise-models.csv.
# Output: output/results/result-7-03_ar-lags.csv.
# Output: output/results/result-7-04_ar-count.csv.
# Output: output/results/result-7-05_ar-inflation.csv.
# Output: output/results/result-7-06_adjusted-inspect.csv.
# Output: output/results/result-7-07_heavy-tail-clean.csv.
# Output: output/results/fig-7-07_inspect-fits.csv.
# Run time: about a minute uncached.

library(dplyr)
library(ggplot2)
library(here)
library(InspectChangepoint)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(2)
source(here("R", "inspect_noise.R"))
source(here("R", "theme_book.R"))

fits <- noise_fits()
methods <- c("IID", "AR", "t-5", "X-corr")
locations <- map(methods, function(name) {
  d <- filter(fits, method == name)
  # After the root split, only the two children can enter the solution path.
  root <- which(d$depth == 1L)
  children <- which(d$depth == 2L)
  second <- children[which.max(d$score[children])]
  d$first_two <- seq_len(nrow(d)) %in% c(root, second)
  closest_to_truth(d)
}) |> list_rbind()
locations$method <- factor(locations$method, levels = methods)
fig <- ggplot(locations, aes(tau, method, colour = first_two)) +
  geom_vline(xintercept = c(300, 500)) + geom_point() +
  scale_colour_manual(values = c("FALSE" = "red", "TRUE" = "black"),
                      guide = "none") + coord_cartesian(xlim = c(0, 1000)) +
  labs(x = "t", y = NULL) + theme_book(8)
ggsave(here("output", "figures", "fig-7-07_inspect-noise.pdf"),
       fig, width = 4.1456, height = 2.7636, device = book_pdf)
first <- locations |> filter(first_two) |> arrange(method, tau) |>
  mutate(matched_truth = c(300, 500), error = tau - matched_truth, .by = method)
write_csv(first, here("output", "results",
          "result-7-01_inspect-counts.csv"))
print(first)
near <- first |> filter(method != "IID") |>
  summarise(max_error = max(abs(error)), .by = method)
# The text uses a visual judgement. Record the range of integer tolerances
# yielding the same count as an illustrative two per cent of the series.
tolerance <- 20
within <- near$max_error <= tolerance
counts <- tibble(tolerance, scenarios = sum(within),
                 min_tolerance = max(c(0, near$max_error[within])),
                 max_tolerance = min(c(1001, near$max_error[!within])) - 1)
write_csv(counts, here("output", "results",
          "result-7-02_noise-models.csv"))
print(counts)
rho <- 0.2
lags <- tibble(lag_one = rho, lag_two = rho^2)
write_csv(lags, here("output", "results",
          "result-7-03_ar-lags.csv"))
print(lags)
known <- tibble(count = sum(fits$method == "ar_known"))
write_csv(known, here("output", "results",
          "result-7-04_ar-count.csv"))
print(known)
inflation <- tibble(long_run = (1 + rho) / (1 - rho))
write_csv(inflation, here("output", "results",
          "result-7-05_ar-inflation.csv"))
print(inflation)
adjusted <- tibble(count = sum(fits$method == "ar_adjusted"))
write_csv(adjusted, here("output", "results",
          "result-7-06_adjusted-inspect.csv"))
print(adjusted)
heavy <- filter(locations, method == "t-5")
# Any raised threshold also removes the descendants of a pruned split.
survives <- function(d, s, e, depth, threshold) {
  root <- which(d$tau >= s & d$tau <= e & d$depth == depth)
  if (!length(root) || d$score[root] < threshold) return(integer())
  tau <- d$tau[root]
  c(root, survives(d, s, tau - 1, depth + 1, threshold),
    survives(d, tau + 1, e, depth + 1, threshold))
}
path <- map_int(sort(unique(c(8.2, heavy$score, Inf))), function(threshold) {
  kept <- survives(heavy, 1, 999, 1, threshold)
  nearest <- ifelse(heavy$tau[kept] < 400, 300, 500)
  if (any(abs(heavy$tau[kept] - nearest) > tolerance) ||
      anyDuplicated(nearest)) return(0L)
  length(nearest)
})
clean <- tibble(max_true = max(path))
write_csv(clean, here("output", "results",
          "result-7-07_heavy-tail-clean.csv"))
print(clean)
