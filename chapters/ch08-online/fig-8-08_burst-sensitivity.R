# Figure 8.8 (Fig:ch8-GRB-power)
# result-8-18
# result-8-19
# result-8-20
# Section 8.4, Detecting gamma-ray bursts.
# Inject photons into the observed background and compare burst statistics.
# Packages: dplyr, focus, ggplot2, here, patchwork, purrr, readr, tibble, withr.
# Input: data/grb_profiles.csv.
# Output: output/figures/fig-8-08_burst-sensitivity.pdf.
# Output: output/results/result-8-18_burst-gains.csv.
# Run time: a few seconds.

library(dplyr)
library(focus)
library(ggplot2)
library(here)
library(patchwork)
library(purrr)
library(readr)
library(tibble)
library(withr)

set.seed(1)
source(here("R", "poisson_burst.R"))
source(here("R", "theme_book.R"))

d <- read_csv(here("data", "grb_profiles.csv"), show_col_types = FALSE)
n <- nrow(d)
rate <- mean(d$background)
time <- d$time_s - d$time_s[1]
profiles <- names(d)[3:5]
analysis <- map(profiles, function(name) {
  prob <- d[[name]] / sum(d[[name]])
  draw <- function(photons) {
    d$background + tabulate(sample.int(n, photons, replace = TRUE, prob = prob),
                            nbins = n)
  }
  curve <- map(seq(25, 500, 25), function(intensity) {
    y <- withr::with_seed(1, draw(intensity))
    scores <- burst_statistics(y, rate)
    tibble(intensity, focus = sqrt(max(scores$focus)),
           mosum = sqrt(max(scores$mosum)), gain = focus - mosum)
  }) |> list_rbind()
  # The illustrated 1,000-photon sample follows the final 500-photon draw.
  sample <- withr::with_seed(1, {
    invisible(draw(500))
    draw(1000)
  })
  left <- ggplot(tibble(time, sample), aes(time, sample)) + geom_line() +
    labs(x = "Time (s)", y = "Photon count") + theme_book(8)
  # Draw the dashes last so both lines show where the methods agree.
  right <- ggplot(curve, aes(intensity)) +
    geom_line(aes(y = mosum), colour = "#1677AB") +
    geom_line(aes(y = focus), linetype = 2, linewidth = 0.65) +
    labs(x = "Intensity", y = "Sigma level") + theme_book(8)
  list(curve = mutate(curve, profile = name), left = left, right = right)
})
plots <- unlist(map(analysis, ~ list(.x$left, .x$right)), recursive = FALSE)
fig <- wrap_plots(plots, ncol = 2)
save_plot(here("output", "figures", "fig-8-08_burst-sensitivity.pdf"),
          fig, width = 4.1456, height = 4.8363)
result <- map(analysis, "curve") |> list_rbind()
write_csv(result, here("output", "results",
          "result-8-18_burst-gains.csv"))
print(result)
