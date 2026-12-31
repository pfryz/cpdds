# Sections 2.1.1 and 2.1.3. Positive CUSUM means a larger left-hand mean.
cusum_profile <- function(x, tau = seq_len(length(x) - 1L)) {
  n <- as.double(length(x))
  sums <- cumsum(x)
  (sums[tau] - tau * (sums[n] / n)) * sqrt(n / (tau * (n - tau)))
}

single_change <- function(x) {
  # Preserve the listing's arithmetic when counting ties in permutation tests.
  n <- length(x)
  k <- seq_len(n - 1L)
  sums <- cumsum(x)
  difference <- sums[k] / k - (sums[n] - sums[k]) / (n - k)
  lr <- difference^2 * k * (n - k) / n
  tau <- which.max(lr)
  list(lr = lr[tau], tau = tau)
}

geometric_grid <- function(n, epsilon) {
  stopifnot(n >= 2L, epsilon > 0)
  k <- 0:floor(log(n / 2, base = 1 + epsilon))
  left <- ceiling((1 + epsilon)^k)
  sort(unique(c(left, n - left)))
}
