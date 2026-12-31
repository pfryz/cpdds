# Figure 3.25 (Fig:ch3-Well_WBS)
# result-3-49
# result-3-50
# result-3-51
# result-3-52
# result-3-53
# result-3-54
# result-3-55
# result-3-56
# Section 3.10.3, Wild binary segmentation.
# Compare WBS budgets and the competing thirteen-change least-squares fits.
# Packages: breakfast, changepoint, ggplot2, here, patchwork, readr, tibble.
# Input: both well-log CSVs.
# Output: output/figures/fig-3-25_well-log-wbs.pdf.
# Output: output/results/result-3-49_wbs-selection.csv.
# Output: output/results/result-3-52_wbs-budget-effect.csv.
# Output: output/results/result-3-54_fixed-count-differences.csv.
# Output: output/results/result-3-56_residual-cost.csv.
# Run time: a second.

library(breakfast)
library(changepoint)
library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
path <- sol.wbs(x)
ordinary <- model.ic(path)$cpts
large <- model.ic(sol.wbs(x, M = 100000))$cpts
wbs <- sort(head(path$solution.path, 13))
optimal <- cpts(cpt.mean(x, method = "SegNeigh", penalty = "None", Q = 14))
compare <- function(a, b) {
  # Opposite ends distinguish even the adjacent splits at 2547 and 2548.
  first <- setdiff(a, b)
  other <- setdiff(b, a)
  blue <- "#1677AB"
  well_log_plot(x) +
    geom_vline(xintercept = intersect(a, b), colour = "red", linetype = 2,
               linewidth = 0.35) +
    geom_vline(xintercept = first, colour = "darkgreen", linetype = 2,
               linewidth = 0.45) +
    geom_vline(xintercept = other, colour = blue, linetype = "dotted",
               linewidth = 0.5) +
    annotate("point", x = first, y = max(x), shape = 25, size = 1.35,
             colour = "darkgreen", fill = "darkgreen", stroke = 0.2) +
    annotate("point", x = other, y = min(x), shape = 24, size = 0.84,
             colour = blue, fill = blue, stroke = 0.12)
}
fig <- compare(ordinary, large) / compare(wbs, optimal)
save_plot(here("output", "figures", "fig-3-25_well-log-wbs.pdf"),
          fig, width = 4.6063, height = 3.8385)
selection <- tibble(method = c("sSIC", "threshold", "SDLL"),
                    changes = c(length(ordinary),
                      length(model.thresh(path)$cpts),
                                length(model.sdll(path)$cpts)))
# Record both sides of each set difference, including adjacent splits.
differences <- function(a, b, names) {
  combine <- function(x, method) {
    tibble(method = rep(method, length(x)), tau = x)
  }
  rbind(combine(setdiff(a, b), names[1]), combine(setdiff(b, a), names[2]))
}
budget <- differences(ordinary, large, c("default_only", "large_only"))
locations <- differences(wbs, optimal, c("wbs_only", "optimal_only"))
rss <- tibble(wbs = segment_rss(x, wbs), optimal = segment_rss(x, optimal),
              difference_sigma_sq = (wbs - optimal) / well_log_scale()^2)
folder <- here("output", "results")
write_csv(selection, file.path(folder, "result-3-49_wbs-selection.csv"))
write_csv(budget, file.path(folder, "result-3-52_wbs-budget-effect.csv"))
write_csv(locations,
          file.path(folder, "result-3-54_fixed-count-differences.csv"))
write_csv(rss, file.path(folder, "result-3-56_residual-cost.csv"))
print(selection)
print(budget)
print(locations)
print(rss)
