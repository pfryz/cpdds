U_k_n_minus_k_fast <- function(x) {
  n <- length(x)
  k <- seq_len(n - 1)
  k * (n - k) + k * (k + 1) / 2 - cumsum(rank(x))[k]
}
