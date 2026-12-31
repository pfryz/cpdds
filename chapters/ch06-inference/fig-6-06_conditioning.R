# Figure 6.6 (Fig:ch6-data-nu)
# result-6-08
# Section 6.5.3, Valid post-selection tests.
# Vary the local contrast while holding its orthogonal projection fixed.
# Packages: ggplot2, here, readr, tibble.
# Input: simulated Gaussian observations.
# Output: output/figures/fig-6-06_conditioning.pdf.
# Output: output/results/result-6-08_conditional-split.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "selective_inference.R"))

tau <- 120
h <- 20
x <- rnorm(200) + 0.2 * (seq_len(200) <= tau)
nu <- local_contrast(length(x), tau, h)
d <- tibble(time = seq_along(x), x, low = x + 10 * nu, middle = x + 20 * nu,
            high = x + 30 * nu)
fig <- ggplot(d, aes(time)) +
  scale_y_continuous(labels = book_ticks) +
  geom_vline(xintercept = tau, colour = "#777777") +
  geom_vline(xintercept = tau + c(-h, h), linetype = 2, colour = "#858585") +
  geom_line(aes(y = low), colour = "#1677AB", linetype = 2) +
  geom_line(aes(y = middle), colour = "#117634", linetype = 4) +
  geom_line(aes(y = high), colour = "red", linetype = 3) +
  geom_line(aes(y = x)) +
  labs(x = "Time", y = NULL) + theme_book(8, minor_grid = FALSE)
save_plot(here("output", "figures", "fig-6-06_conditioning.pdf"),
          fig, width = 4.1456, height = 2.7636)
result <- tibble(tau, h, first = min(which(nu != 0)),
                 last = max(which(nu != 0)),
                 projection_error = max(abs((d$high - nu * sum(d$high * nu)) -
                                             (x - nu * sum(x * nu)))))
write_csv(result, here("output", "results",
          "result-6-08_conditional-split.csv"))
print(result)
