# Section 7.5. Four experiments share the mean matrix and true changes.
noise_examples <- function() {
  n <- 1000
  p <- 100
  mu <- matrix(0, p, n)
  mu[1:5, 301:n] <- 0.55
  mu[1:25, 501:n] <- 0.25
  mu <- mu[sample.int(p), ]
  iid <- mu + rnorm(n * p)

  rho <- 0.2
  ar <- mu
  for (i in seq_len(p)) {
    initial <- rnorm(1)
    z <- rnorm(n, sd = sqrt(1 - rho^2))
    ar[i, ] <- mu[i, ] + as.numeric(stats::filter(
      c(initial, head(z, -1)), rho, method = "recursive"
    ))
  }
  heavy <- mu + rt(n * p, df = 5) * sqrt(3 / 5)
  cross <- mu + rnorm(n * p, sd = sqrt(0.5))
  common <- matrix(rnorm(5 * n, sd = sqrt(0.5)), 5, n)
  cross <- cross + common[rep(1:5, each = 20), ]
  list(IID = iid, AR = ar, `t-5` = heavy, `X-corr` = cross)
}

# Section 7.5.2. Use the projected CUSUM only where both pieces have at least
# min_length points. This also permits fitting with known marginal variance.
restricted_inspect <- function(x, threshold, min_length, standardise) {
  if (standardise) x <- InspectChangepoint::rescale.variance(x)
  n <- ncol(x)
  lambda <- sqrt(log(nrow(x) * log(n)) / 2)
  a <- sample.int(n - 1L, 1000, replace = TRUE) - 1L
  b <- sample.int(n - 1L, 1000, replace = TRUE) - 1L
  starts <- pmin(a, b) + 1L
  ends <- pmax(a, b) + 2L
  fit_interval <- function(s, e) {
    size <- e - s + 1L
    if (size < 2L * min_length) return(c(tau = NA_real_, score = -Inf))
    z <- InspectChangepoint::cusum.transform(x[, s:e, drop = FALSE])
    penalty <- min(lambda, max(abs(z)) - 1e-10)
    v <- InspectChangepoint::sparse.svd(z, penalty, schatten = 2)
    allowed <- min_length:(size - min_length)
    projected <- abs(as.numeric(crossprod(v, z))[allowed])
    best <- which.max(projected)
    c(tau = s - 1L + allowed[best], score = projected[best])
  }
  windows <- vapply(seq_along(a), function(i) fit_interval(starts[i], ends[i]),
                    c(tau = 0, score = 0))
  segment <- function(s, e, depth) {
    if (e - s + 1 < 2L * min_length) return(NULL)
    full <- fit_interval(s, e)
    inside <- windows[, starts >= s & ends <= e, drop = FALSE]
    candidates <- cbind(full, inside)
    best <- candidates[, which.max(candidates["score", ])]
    if (best["score"] < threshold) return(NULL)
    tau <- unname(best["tau"])
    row <- tibble::tibble(tau, score = unname(best["score"]), depth)
    dplyr::bind_rows(segment(s, tau, depth + 1), row,
                     segment(tau + 1, e, depth + 1))
  }
  segment(1L, n, 1L)
}

noise_fits <- function() {
  cache <- here::here("output", "results", "fig-7-07_inspect-fits.csv")
  if (file.exists(cache)) {
    return(readr::read_csv(cache, show_col_types = FALSE))
  }
  data <- noise_examples()
  standard <- function(x, threshold, m = 1000) {
    fit <- InspectChangepoint::inspect(x, threshold = threshold, M = m)
    d <- fit$changepoints
    tibble::tibble(tau = d[, 1], score = d[, 2], depth = d[, 3])
  }
  # Keep the authors' order of random interval draws. New comparisons use
  # the same intervals as the corresponding original call.
  fits <- list()
  fits$IID <- standard(data$IID, 8.2)
  fits$ar_known <- withr::with_preserve_seed(
    restricted_inspect(data$AR, 8.2, min_length = 1, standardise = FALSE)
  )
  fits$AR <- standard(data$AR, 8.2)
  fits$ar_adjusted <- standard(data$AR, 8.2 * sqrt(1.5))
  fits$untrimmed <- withr::with_preserve_seed(standard(data[["t-5"]], 8.1))
  fits[["t-5"]] <- standard(data[["t-5"]], 8.2)
  invisible(standard(data[["t-5"]], 8.2, m = 0))
  fits$trimmed <- restricted_inspect(data[["t-5"]], 8.1, 10, TRUE)
  fits[["X-corr"]] <- standard(data[["X-corr"]], 8.2)
  fits <- dplyr::bind_rows(fits, .id = "method")
  temp <- tempfile(tmpdir = dirname(cache))
  readr::write_csv(fits, temp)
  stopifnot(file.rename(temp, cache))
  fits
}

closest_to_truth <- function(d) {
  # Record the actual offset for each of the two closest detections.
  truth <- c(300, 500)
  i <- vapply(truth, function(b) which.min(abs(d$tau - b)), integer(1))
  stopifnot(!anyDuplicated(i))
  d$truth <- NA_integer_
  d$truth[i] <- truth
  d
}

# Any raised threshold also removes the descendants of a pruned split.
inspect_survivors <- function(d, s, e, depth, threshold) {
  root <- which(d$tau >= s & d$tau <= e & d$depth == depth)
  if (!length(root) || d$score[root] < threshold) return(integer())
  tau <- d$tau[root]
  c(root, inspect_survivors(d, s, tau - 1, depth + 1, threshold),
    inspect_survivors(d, tau + 1, e, depth + 1, threshold))
}
