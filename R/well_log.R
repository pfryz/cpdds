# The software examples in Section 3.9 use the cleaned well log. Section
# 3.10 derives its residuals from the raw series, retaining depth indices.
clean_well_log <- function() {
  readr::read_csv(here::here("data", "well_log_clean.csv"),
                  show_col_types = FALSE)$measurement
}

well_log_residuals <- function() {
  raw <- readr::read_csv(here::here("data", "well_log_raw.csv"),
                         show_col_types = FALSE)
  x <- raw$measurement
  n <- length(x)
  local_median <- vapply(seq_along(x), function(i) {
    median(x[max(1, i - 25):min(n, i + 25)])
  }, numeric(1))
  tibble::tibble(time = seq_len(n), x, local_median,
                 residual = x - local_median, keep = abs(residual) < 7500)
}

# Section 3.10. Estimate noise from the cleaned moving-median residuals.
well_log_scale <- function() {
  d <- well_log_residuals()
  sqrt(mean(d$residual[d$keep]^2))
}

well_log_plot <- function(x, split = integer(), points = TRUE, line_type = 2) {
  d <- tibble::tibble(time = seq_along(x), x)
  p <- ggplot2::ggplot(d, ggplot2::aes(time, x))
  if (points) {
    p <- p + ggplot2::geom_point(size = 0.35)
  } else {
    p <- p + ggplot2::geom_line(linewidth = 0.3)
  }
  p + ggplot2::geom_vline(xintercept = split, colour = "red",
                          linetype = line_type,
                          linewidth = 0.35) +
    ggplot2::labs(x = "Time", y = "Response") +
      theme_book(8, minor_grid = FALSE)
}

segment_rss <- function(x, split) {
  group <- cumsum(seq_along(x) %in% (split + 1L))
  sum((x - ave(x, group))^2)
}
