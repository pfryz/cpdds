# Section 3.4.1. Opposite excursions on either side of the central split.
nearby_mean <- function(width) {
  rep(c(0, -1, 1, 0), c(100 - width, width, width, 100 - width))
}

# Figures 3.6 and 3.7 display the same observations as the search narrows.
nearby_plot <- function(mu, x, local = NULL) {
  time <- seq_along(x)
  data <- tibble::tibble(time, mu, x)
  scan <- tibble::tibble(b = time[-length(x)], value = abs(cusum_profile(x)))
  fig <- ggplot2::ggplot(data, ggplot2::aes(time, x)) +
    ggplot2::geom_line(data = scan, ggplot2::aes(b, value), linewidth = 0.4)
  if (!is.null(local)) {
    segment <- tibble::tibble(b = head(local, -1),
                              value = abs(cusum_profile(x[local])))
    fig <- fig + ggplot2::geom_line(data = segment, ggplot2::aes(b, value),
                                    colour = "blue", linetype = 2)
  }
  fig + ggplot2::geom_line(ggplot2::aes(y = mu), colour = "red",
                       linewidth = 0.75) +
    ggplot2::geom_line(colour = "#777777", linewidth = 0.25) +
    ggplot2::coord_cartesian(ylim = c(-3, 10)) +
    ggplot2::labs(x = "b", y = "Value") + theme_book(8, minor_grid = FALSE)
}
