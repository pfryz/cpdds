cusum <- function(x, modulus = TRUE) {
  m <- length(x)
  z <- cumsum(x)
  k <- seq_len(m - 1)
  ip <- sqrt((m - k) / (m * k)) * z[k] -
    sqrt(k / (m * (m - k))) * (z[m] - z[k])
  if (modulus) abs(ip) else ip
}

cusum.mat.row <- function(x, modulus = TRUE) {
  apply(x, 1, cusum, modulus) |>
    matrix(nrow = ncol(x) - 1L) |>
    t()
}
