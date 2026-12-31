# Section 3.8.2. Display the SDLL selection on the WBS2 solution path.
sdll_panels <- function(x, mu) {
  path <- breakfast::sol.wbs2(x)
  tau <- breakfast::model.sdll(path)$cpts
  truth <- which(diff(mu) != 0)
  series <- tibble::tibble(time = seq_along(x), x)
  left <- ggplot2::ggplot(series, ggplot2::aes(time, x)) +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_line(linewidth = 0.3) +
    ggplot2::geom_vline(xintercept = truth, colour = "red",
                        linetype = 2, linewidth = 0.9) +
    ggplot2::geom_vline(xintercept = tau, colour = "blue", linewidth = 0.32) +
    ggplot2::labs(x = "Time", y = "Value") + theme_book(8, minor_grid = FALSE)
  index <- seq_len(15)
  values <- tibble::tibble(index, contrast = log(path$cands[index, 4]))
  right <- ggplot2::ggplot(values, ggplot2::aes(index, contrast)) +
    ggplot2::scale_y_continuous(labels = book_ticks) +
    ggplot2::geom_col(width = 0.7) +
    ggplot2::geom_vline(xintercept = length(tau) + 0.5, colour = "brown",
                        linetype = 2) +
    ggplot2::labs(x = "Index", y = "log(CUSUM)") +
    theme_book(8, minor_grid = FALSE)
  list(plots = list(left, right), selected = length(tau),
       shortfall = length(truth) - length(tau))
}
