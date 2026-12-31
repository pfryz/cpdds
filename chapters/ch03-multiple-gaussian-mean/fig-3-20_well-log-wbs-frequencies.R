# Figure 3.20 (ch3:fig:randet)
# result-3-37
# result-3-38
# Section 3.9.2, Design and functionality.
# Compare random-interval WBS detection frequencies with the systematic fit.
# Packages: breakfast, ggplot2, here, purrr, readr, tibble.
# Input: data/well_log_clean.csv.
# Output: output/figures/fig-3-20_well-log-wbs-frequencies.pdf.
# Output: output/results/result-3-37_wbs-frequency.csv.
# Run time: a few minutes for the simulations, seconds with the saved CSV.

library(breakfast)
library(ggplot2)
library(here)
library(purrr)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

x <- clean_well_log()
deterministic <- model.ic(sol.wbs(x))$cpts
folder <- here("output", "results")
cache <- file.path(folder, "fig-3-20_random-wbs-locations.csv")
if (!file.exists(cache)) {
  runs <- map(seq_len(1000), function(i) {
    tau <- model.ic(sol.wbs(x, systematic.intervals = FALSE))$cpts
    tibble(replicate = i, tau = if (length(tau)) tau else NA_integer_)
  }) |> list_rbind()
  tmp <- tempfile(tmpdir = folder)
  write_csv(runs, tmp)
  stopifnot(file.rename(tmp, cache))
}
runs <- read_csv(cache, show_col_types = FALSE)
stopifnot(setequal(runs$replicate, seq_len(1000)))
n <- length(x)
frequency <- tabulate(runs$tau[!is.na(runs$tau)], nbins = n - 1) / 1000
d <- tibble(tau = seq_along(frequency), proportion = frequency)
fig <- ggplot(d, aes(tau, proportion)) +
  geom_segment(aes(xend = tau, y = 0, yend = proportion),
               colour = "steelblue", alpha = 0.7, linewidth = 0.25) +
  geom_point(data = tibble(tau = deterministic, proportion = 0.5), shape = 6,
             colour = "red", size = 1.6) +
  labs(x = "Possible change-point location", y = "Detection proportion") +
  theme_book(8, minor_grid = FALSE)
ggsave(here("output", "figures", "fig-3-20_well-log-wbs-frequencies.pdf"),
       fig, width = 4.6063, height = 2.9960, device = book_pdf)
counts <- tibble(systematic = length(deterministic),
  random_mean = sum(frequency))
write_csv(counts, file.path(folder, "result-3-37_wbs-frequency.csv"))
print(counts)
