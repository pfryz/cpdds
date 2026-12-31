# Figure 3.23 (Fig:ch3wellEDA)
# result-3-45
# Section 3.10.1, Well-log data.
# Inspect the moving-median residuals before and after outlier removal.
# Packages: ggplot2, here, patchwork, readr, tibble.
# Input: data/well_log_raw.csv.
# Output: output/figures/fig-3-23_well-log-diagnostics.pdf.
# Output: output/results/result-3-45_serial-correlation.csv.
# Run time: a second.

library(ggplot2)
library(here)
library(patchwork)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))
source(here("R", "well_log.R"))

d <- well_log_residuals()
theme <- theme_book(7, minor_grid = FALSE)
series <- ggplot(d, aes(time, x)) +
  geom_point(aes(colour = keep, shape = keep), size = 0.45) +
  scale_shape_manual(values = c(4, 16), guide = "none") +
  scale_colour_manual(values = c("red", "black"), guide = "none") +
  geom_line(aes(y = local_median), colour = "#1677AB", linewidth = 0.4) +
  labs(x = "Time", y = "Response") + theme
clean <- d[d$keep, ]
qq <- function(data) {
  ggplot(data, aes(sample = residual)) + stat_qq(size = 0.35) +
    scale_y_continuous(labels = book_ticks) +
    scale_x_continuous(labels = book_ticks) +
    labs(x = "Theoretical Quantiles", y = "Sample Quantiles") + theme
}
acf_fit <- acf(clean$residual, plot = FALSE)
lags <- tibble(lag = as.numeric(acf_fit$lag), acf = as.numeric(acf_fit$acf))
bound <- qnorm(0.975) / sqrt(nrow(clean))
correlation <- ggplot(lags, aes(lag, acf)) +
  geom_segment(aes(xend = lag, yend = 0), linewidth = 0.35) +
  geom_hline(yintercept = 0) +
  geom_hline(yintercept = c(-bound, bound), colour = "darkblue", linetype = 2) +
  labs(x = "Lag", y = "ACF") + theme
clean_qq <- qq(clean) + stat_qq_line(colour = "red")
fig <- (series | qq(d)) / (clean_qq | correlation)
save_plot(here("output", "figures", "fig-3-23_well-log-diagnostics.pdf"),
          fig, width = 4.6063, height = 3.8385)
lag_one <- lags[lags$lag == 1, ]
write_csv(lag_one,
          here("output", "results", "result-3-45_serial-correlation.csv"))
print(lag_one)
