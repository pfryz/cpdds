# Section 6.7.4. A split after b affects [s,e] when s <= b < e.
nsp_bands <- function(a, b) {
  list(
    ggplot2::geom_rect(ggplot2::aes(xmin = start, xmax = end),
                       data = tibble::tibble(start = a, end = b),
                       ymin = -Inf, ymax = Inf, fill = "red", alpha = 0.12,
                       inherit.aes = FALSE),
    ggplot2::geom_vline(xintercept = c(a, b), colour = "red",
                        linewidth = 0.3, alpha = 0.4)
  )
}

covered_changes <- function(intervals, truth) {
  purrr::map_int(truth, function(b) {
    sum(intervals$starts <= b & b < intervals$ends)
  })
}
