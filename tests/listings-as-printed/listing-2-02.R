perm.pvalue <- function(x, M = 999) {
  # Input: data vector x; number of permutations M
  # Output: permutation p-value for the max LR statistic
  T.obs <- LR(x)$LR
  T.perm <- seq_len(M) |>
    purrr::map_dbl(\(i) LR(sample(x))$LR)
  (1 + sum(T.perm >= T.obs)) / (M + 1)
}
