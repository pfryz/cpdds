# Section 2.2.4. Project each hinge off the intercept and linear trend.
slope_contrast <- function(x) {
  n <- length(x)
  time <- seq_len(n)
  linear <- time - mean(time)
  linear <- linear / sqrt(sum(linear^2))
  vapply(2:(n - 1L), function(tau) {
    hinge <- pmax(time - tau, 0)
    v <- hinge - mean(hinge) - sum(hinge * linear) * linear
    sum(v * x) / sqrt(sum(v^2))
  }, numeric(1))
}
