# Section 7.4. The full-sample and even-sample tests share the null draws.
inspect_null <- function() {
  cache <- here::here("output", "results", "fig-7-05_inspect-null.csv")
  if (file.exists(cache)) {
    return(readr::read_csv(cache, show_col_types = FALSE))
  }
  n <- 100
  p <- 1000
  lambda0 <- sqrt(log(p * log(n)) / 2)
  multiples <- c(0.25, 0.5, 0.75, 1, 1.25, 1.5)
  statistic <- function(training, test, lambda) {
    lambda <- min(lambda, max(abs(training)) - 1e-10)
    v <- InspectChangepoint::sparse.svd(training, lambda, schatten = 2)
    max(abs(crossprod(v, test)))
  }
  null <- purrr::map(seq_len(1000), function(i) {
    x <- withr::with_seed(i, matrix(rnorm(n * p), nrow = p))
    odd <- seq(1, n, by = 2)
    full <- InspectChangepoint::cusum.transform(x)
    train <- InspectChangepoint::cusum.transform(x[, odd])
    test <- InspectChangepoint::cusum.transform(x[, -odd])
    both <- tibble::tibble(replicate = i, multiple = multiples,
                           lambda = lambda0 * multiples, split = FALSE)
    both$stat <- purrr::map_dbl(both$lambda, ~ statistic(full, full, .x))
    half <- both[both$multiple %in% c(0.25, 1, 1.5), ]
    half$split <- TRUE
    half$stat <- purrr::map_dbl(half$lambda, ~ statistic(train, test, .x))
    dplyr::bind_rows(both, half)
  }) |> purrr::list_rbind()
  temp <- tempfile(tmpdir = dirname(cache))
  readr::write_csv(null, temp)
  stopifnot(file.rename(temp, cache))
  null
}
