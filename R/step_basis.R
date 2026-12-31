# Section 3.2. The constant vector and centred, unit-length step contrasts.
step_basis <- function(n, j) {
  if (j == 0L) return(rep(1 / sqrt(n), n))
  c(rep(sqrt((n - j) / (n * j)), j),
    rep(-sqrt(j / (n * (n - j))), n - j))
}
