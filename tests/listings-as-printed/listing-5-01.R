U_k_n_minus_k <- function(x) {
  n <- length(x)
  a <- matrix(x, n, n)
  m <- a >= t(a)
  m1 <- apply(m, 2, tail_cumsum)
  m2 <- t(apply(m1, 1, cumsum))
  m2[cbind(2:n, seq_len(n - 1L))]
}

tail_cumsum <- function(x) {
  rev(cumsum(rev(x)))
}
