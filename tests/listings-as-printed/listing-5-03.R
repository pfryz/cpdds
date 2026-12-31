detect_cpt_carlstein <- function(x, modulus = TRUE,
                                 summary_function = mean) {
  n <- length(x)
  a <- matrix(x, n, n)
  m <- a >= t(a)
  m.cusum <- cusum.mat.row(m, modulus)
  apply(m.cusum, 2, summary_function)
}
