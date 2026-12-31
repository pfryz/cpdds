# Section 4.2.2. Construct the continuous signal in the NOT example.
not_slope_data <- function() {
  tau <- c(100, 200, 300, 400)
  slopes <- c(0.5, -0.3, 0.4, -0.2, 0.1)
  time <- seq_len(500)
  f <- 10 + slopes[1] * (time - 1)
  for (j in seq_along(tau)) {
    f <- f + diff(slopes)[j] * pmax(time - tau[j], 0)
  }
  tibble::tibble(time, f, x = f + rnorm(length(f), sd = 20))
}
