# Sections 5.3.3 and 5.5.4. The indicator includes equal observations.
mann_whitney <- function(x) {
  n <- length(x)
  stopifnot(n >= 2)
  m <- outer(x, x, ">=")
  suffix <- apply(m, 2, function(v) rev(cumsum(rev(v))))
  sums <- t(apply(suffix, 1, cumsum))
  k <- seq_len(n - 1L)
  sums[cbind(k + 1L, k)]
}

mann_whitney_fast <- function(x) {
  n <- length(x)
  k <- seq_len(n - 1L)
  k * (n - k) + k * (k + 1) / 2 - cumsum(rank(x))[k]
}

rank_score <- function(x) {
  n <- length(x)
  k <- seq_len(n - 1L)
  pairs <- k * (n - k)
  (mann_whitney(x) - pairs / 2) / sqrt(pairs * (n + 1) / 12)
}

row_cusums <- function(x, modulus = TRUE) {
  n <- ncol(x)
  # Fix both dimensions: for n = 2 each row has exactly one contrast.
  values <- apply(x, 1, cusum_profile)
  scores <- t(matrix(values, nrow = n - 1L, ncol = nrow(x)))
  if (modulus) abs(scores) else scores
}

carlstein <- function(x, modulus = TRUE, summary_function = mean) {
  rows <- row_cusums(outer(x, x, ">="), modulus)
  apply(rows, 2, summary_function)
}

rank_panel <- function(x, label, limits = NULL, tau = integer()) {
  d <- tibble::tibble(time = seq_along(x), value = x)
  ggplot2::ggplot(d, ggplot2::aes(time, value)) +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_line(linewidth = 0.35) +
    ggplot2::geom_vline(xintercept = tau, colour = "brown", linetype = 2) +
    ggplot2::coord_cartesian(ylim = limits) +
    ggplot2::labs(x = "Time", y = label) + theme_book(8, minor_grid = FALSE)
}
