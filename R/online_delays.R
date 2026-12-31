# Section 8.3.3. Average detection delay conditional on avoiding a false alarm.
first_alarm <- function(score, critical) {
  i <- match(TRUE, score > critical)
  if (is.na(i)) Inf else i
}

alarm_times <- function(z, change, eta, grid, critical, training, horizon) {
  m <- length(training)
  end <- min(horizon, change + max(150L, ceiling(80 / eta^2)))
  repeat {
    y <- z[seq_len(end)]
    post <- seq_len(end) > change
    y[post] <- y[post] + eta
    if (m) {
      trace <- focus::focus_offline(c(training, y), Inf, theta0 = NULL)$stat
      focus_time <- first_alarm(tail(as.numeric(trace), end), critical$focus)
      y <- y - mean(training)
    } else {
      trace <- focus::focus_offline(c(0, y), Inf, theta0 = 0)$stat
      focus_time <- first_alarm(as.numeric(trace)[-1], critical$focus)
    }
    sums <- c(0, cumsum(y))
    page_time <- min(vapply(c(grid$theta, -grid$theta), function(a) {
      first_alarm(page_trace(sums, a), critical$page)
    }, numeric(1)))
    mosum_time <- min(vapply(grid$h, function(h) {
      first_alarm(mosum_trace(sums, h), critical$mosum)
    }, numeric(1)))
    alarm <- c(focus = focus_time, page = page_time, mosum = mosum_time)
    if (all(is.finite(alarm)) || end == horizon) return(alarm)
    end <- min(horizon, 2L * end)
  }
}

online_delays <- function(name, change, estimated, eta, critical, cache) {
  if (file.exists(cache)) {
    return(readr::read_csv(cache, show_col_types = FALSE))
  }
  horizon <- 50000L
  m <- if (estimated) 1000L else 0L
  grid <- online_grids()[[name]]
  trials <- purrr::map(seq_len(1000), function(i) {
    z <- withr::with_seed(i, rnorm(horizon + m))
    training <- head(z, m)
    monitored <- tail(z, horizon)
    purrr::map(eta, function(size) {
      at <- alarm_times(monitored, change, size, grid, critical, training,
                        horizon)
      tibble::tibble(replicate = i, eta = size, method = names(at),
                     delay = unname(pmin(at, horizon)) - change,
                     no_alarm = !is.finite(at))
    }) |> purrr::list_rbind()
  }) |> purrr::list_rbind()
  # Keep non-detections at the end of follow-up as in the authors' experiment.
  result <- dplyr::summarise(
    trials, add = mean(delay[delay > 0]), median = median(delay[delay > 0]),
    false_alarms = sum(delay <= 0), censored = sum(no_alarm),
    .by = c(eta, method)
  )
  tmp <- tempfile(tmpdir = dirname(cache))
  readr::write_csv(result, tmp)
  stopifnot(file.rename(tmp, cache))
  result
}

delay_plot <- function(d, grid, limits = NULL, log_y = TRUE) {
  d <- tidyr::pivot_wider(d[c("eta", "method", "add")], names_from = method,
                          values_from = add)
  plot <- ggplot2::ggplot(d, ggplot2::aes(eta)) +
    ggplot2::geom_hline(yintercept = 1, linetype = "dashed") +
    ggplot2::geom_vline(xintercept = grid$theta, colour = "blue",
                        linetype = "dotted") +
    ggplot2::geom_line(ggplot2::aes(y = mosum / focus)) +
    ggplot2::geom_line(ggplot2::aes(y = page / focus), colour = "red") +
    # Mark each simulated shift for Page-CUSUM in all four comparisons.
    ggplot2::geom_point(ggplot2::aes(y = page / focus), colour = "red",
                        shape = 16, size = 1.1) +
    ggplot2::scale_x_log10() + ggplot2::coord_cartesian(ylim = limits) +
    ggplot2::labs(x = expression(theta[2]), y = "Ratio of ADD") + theme_book(8)
  if (log_y) plot <- plot + ggplot2::scale_y_log10()
  plot
}
