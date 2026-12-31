# Section 4.1.4. The sawtooth and the two families of fitted trend paths.
sawtooth_mean <- function() rep(c(1:100, 99:0), 6) / 25

trend_errors <- function(path, mu, order) {
  mse <- colMeans((path$fit - mu)^2)
  changes <- colSums(abs(diff(path$fit, differences = order + 1)) > 1e-3)
  tibble::tibble(index = seq_along(mse), changes, mse)
}

cpop_errors <- function(y, mu, filename, sigma = 1) {
  cache <- here::here("output", "results", filename)
  if (file.exists(cache)) {
    return(readr::read_csv(cache, show_col_types = FALSE))
  }
  n <- length(y)
  # Section 3.4. CROPS tests the intersection of two penalised cost lines.
  # Only the costs, counts and errors are needed between successive fits.
  fit_at <- function(beta) {
    time <- seq_len(n)
    model <- cpop::cpop(y, x = time, beta = beta, sd = sigma)
    tau <- cpop::changepoints(model)$location
    # Refit at the returned knots by QR. The package's generalised inverse
    # loses fitted directions for some densely knotted models in this example.
    hinges <- outer(time, tau, function(t, b) pmax(t - b, 0))
    fit <- lm.fit(cbind(1, time, hinges), y)
    tibble::tibble(beta, changes = length(tau),
                   rss = sum(fit$residuals^2) / sigma^2,
                   mse = mean((fit$fitted.values - mu)^2))
  }
  between <- function(left, right) {
    difference <- left$changes - right$changes
    if (difference <= 1L) return(NULL)
    beta <- (right$rss - left$rss) / difference
    tol <- 1e-8 * max(1, abs(beta))
    stopifnot(beta >= left$beta - tol, beta <= right$beta + tol)
    if (beta <= left$beta || beta >= right$beta) return(NULL)
    middle <- fit_at(beta)
    if (middle$changes %in% c(left$changes, right$changes)) return(NULL)
    stopifnot(left$changes > middle$changes, middle$changes > right$changes)
    dplyr::bind_rows(between(left, middle), middle, between(middle, right))
  }
  left <- fit_at(0.5 * log(n))
  right <- fit_at(100 * log(n))
  errors <- dplyr::bind_rows(left, between(left, right), right)
  temporary <- tempfile(tmpdir = dirname(cache))
  readr::write_csv(errors, temporary)
  stopifnot(file.rename(temporary, cache))
  errors
}

trend_panel <- function(y, mu, fit) {
  d <- tibble::tibble(time = seq_len(500), x = head(y, 500),
                      truth = head(mu, 500), estimate = head(fit, 500))
  ggplot2::ggplot(d, ggplot2::aes(time)) +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_line(ggplot2::aes(y = truth), linewidth = 0.7) +
    ggplot2::geom_point(ggplot2::aes(y = x), size = 0.25) +
    ggplot2::geom_line(ggplot2::aes(y = estimate), colour = "red",
                       linetype = 2) +
    ggplot2::labs(x = expression(t), y = expression(X[t])) +
    theme_book(8, minor_grid = FALSE)
}

trend_error_plot <- function(errors, max_changes) {
  d <- dplyr::summarise(errors, mse = min(mse), .by = c(method, changes))
  d <- d[d$changes <= max_changes, ]
  ggplot2::ggplot(d, ggplot2::aes(changes, mse, colour = method)) +
    ggplot2::geom_line(ggplot2::aes(linetype = method)) +
    ggplot2::scale_linetype_manual(values = c(cpop = 2, linear = 1,
                                              quadratic = 3)) +
    ggplot2::scale_y_log10() +
    ggplot2::scale_colour_manual(values = c(cpop = "red", linear = "black",
                                            quadratic = "blue")) +
    ggplot2::labs(x = "No. of Change Points", y = "MSE") +
    theme_book(8, minor_grid = FALSE) + ggplot2::theme(legend.position = "none")
}
