# Section 8.4. Twice the Poisson log likelihood ratio for a rate increase.
burst_lr <- function(total, expected) {
  ratio <- pmax(total / expected, 1)
  2 * (total * log(ratio) - expected * (ratio - 1))
}

burst_statistics <- function(y, rate, widths = 2^(0:7)) {
  sums <- c(0, cumsum(y))
  detector <- focus::detector_create("univariate_one_sided", side = "right")
  purrr::map(seq_along(y), function(t) {
    invisible(focus::detector_update(detector, y[t]))
    tau <- unique(c(0L, focus::detector_candidates(detector)$tau))
    tau <- tau[tau < t]
    full <- burst_lr(sums[t + 1L] - sums[tau + 1L], (t - tau) * rate)
    # The grid treats unavailable pre-stream counts as zero, as in the source.
    start <- pmax(t - widths, 0)
    grid <- burst_lr(sums[t + 1L] - sums[start + 1L], widths * rate)
    tibble::tibble(time = t, focus = max(full), mosum = max(grid))
  }) |> purrr::list_rbind()
}
