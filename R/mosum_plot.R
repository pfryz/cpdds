# Section 3.5.1. The examples supply the unit noise variance to MOSUM.
known_variance_mosum <- function(x, h, criterion = "eta", threshold = 4) {
  mosum::mosum(x, G = h, var.est.method = "custom",
               var.custom = rep(1, length(x)), threshold = "custom",
               threshold.custom = threshold, criterion = criterion)
}

signal_panel <- function(x, mu) {
  data <- tibble::tibble(time = seq_along(x), x, mu)
  ggplot2::ggplot(data, ggplot2::aes(time, x)) + ggplot2::geom_line() +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_line(ggplot2::aes(y = mu), colour = "red", linewidth = 0.65) +
    ggplot2::labs(x = "Time", y = "Data") + theme_book(8, minor_grid = FALSE)
}

mosum_panel <- function(fit, limits) {
  data <- tibble::tibble(time = seq_along(fit$stat), stat = fit$stat)
  ggplot2::ggplot(data, ggplot2::aes(time, stat)) + ggplot2::geom_line() +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_hline(yintercept = fit$threshold.value, colour = "blue") +
    ggplot2::geom_vline(xintercept = fit$cpts, colour = "red", linetype = 2) +
    ggplot2::coord_cartesian(ylim = limits) +
    ggplot2::labs(x = "Time", y = "MOSUM") + theme_book(8, minor_grid = FALSE)
}
