# Section 8.3.3. Gaussian log likelihood ratios on the book's doubled scale.
page_trace <- function(sums, theta) {
  n <- length(sums) - 1L
  walk <- 2 * theta * sums - (0:n) * theta^2
  walk[-1] - cummin(walk[-(n + 1L)])
}

mosum_trace <- function(sums, h) {
  time <- seq_len(length(sums) - 1L)
  start <- pmax(time - h, 0L)
  (sums[-1] - sums[start + 1L])^2 / (time - start)
}

online_grids <- function() {
  list(wide = list(theta = 0.1 * 2^(0:5), h = 2^(1:12)),
       short = list(theta = 0.2 * 2^(0:3), h = 10 * 2^(0:7)),
       trained = list(theta = 0.2 * 2^(0:4), h = 2^(1:10)))
}

grid_maxima <- function(y, grids) {
  sums <- c(0, cumsum(y))
  shifts <- unique(unlist(lapply(grids, function(g) g$theta)))
  widths <- unique(unlist(lapply(grids, function(g) g$h)))
  page <- vapply(shifts, function(a) {
    max(page_trace(sums, a), page_trace(sums, -a))
  }, numeric(1))
  mosum <- vapply(widths, function(h) max(mosum_trace(sums, h)), numeric(1))
  purrr::imap(grids, function(g, name) {
    tibble::tibble(grid = name, page = max(page[match(g$theta, shifts)]),
                   mosum = max(mosum[match(g$h, widths)]))
  }) |> purrr::list_rbind()
}

gaussian_calibration <- function() {
  cache <- here::here("output", "results", "ch8-null-maxima.csv")
  if (file.exists(cache)) {
    null <- readr::read_csv(cache, show_col_types = FALSE)
  } else {
    n <- 10000L
    m <- 1000L
    grids <- online_grids()
    null <- purrr::map(seq_len(10000), function(i) {
      series <- withr::with_seed(i, rnorm(n + m))
      y <- head(series, n)
      # A baseline observation makes a change before the first monitored
      # point available to the known-mean FOCuS implementation.
      known <- grid_maxima(y, grids[c("wide", "short")])
      known$focus <- max(focus::focus_offline(c(0, y), Inf, theta0 = 0)$stat)
      known$baseline <- "known"
      training <- head(series, m)
      monitored <- tail(series, n) - mean(training)
      unknown <- grid_maxima(monitored, grids[c("wide", "trained")])
      trace <- focus::focus_offline(series, Inf, theta0 = NULL)$stat
      unknown$focus <- max(tail(as.numeric(trace), n))
      unknown$baseline <- "estimated"
      dplyr::bind_rows(known, unknown) |> dplyr::mutate(replicate = i)
    }) |> purrr::list_rbind()
    tmp <- tempfile(tmpdir = dirname(cache))
    readr::write_csv(null, tmp)
    stopifnot(file.rename(tmp, cache))
  }
  stopifnot(nrow(null) == 40000L)
  dplyr::summarise(null, dplyr::across(c(page, mosum, focus),
    ~ as.numeric(stats::quantile(.x, 0.99))), .by = c(baseline, grid))
}
