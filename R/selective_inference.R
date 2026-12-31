# Sections 6.5.2 to 6.5.5. Tau is the last observation to the left.
local_contrast <- function(n, tau, h) {
  left <- max(1L, tau - h + 1L):tau
  right <- (tau + 1L):min(n, tau + h)
  nu <- numeric(n)
  nu[left] <- 1 / length(left)
  nu[right] <- -1 / length(right)
  nu / sqrt(sum(nu^2))
}

pvalue_qq <- function(p) {
  p <- p[is.finite(p)]
  d <- tibble::tibble(uniform = seq_along(p) / (length(p) + 1), p = sort(p))
  ggplot2::ggplot(d, ggplot2::aes(uniform, p)) + ggplot2::geom_line() +
    ggplot2::geom_abline(slope = 1, intercept = 0, colour = "red",
                         linetype = 2) + ggplot2::coord_fixed() +
    ggplot2::labs(x = "U[0,1] draws", y = "p-values") +
    theme_book(8, minor_grid = FALSE)
}

conditioning_example <- function() {
  x <- rep(c(0, -1, 0, -1, 0), each = 50) + rnorm(250)
  fit <- ChangepointInference::changepoint_inference(
    x, "BS-fixed", 4, window_size = 25, sig = 1, return_conditioning_sets = TRUE
  )
  tau <- fit$change_pts[2]
  nu <- local_contrast(length(x), tau, 25)
  # The conditional intervals are on the unstandardised mean-difference scale.
  nu <- nu * sqrt(2 / 25)
  phi <- sum(x * nu)
  cells <- fit$conditioning_sets[[2]]
  cell <- which(cells$min_mean <= phi & phi < cells$max_mean)
  stopifnot(length(cell) == 1L, cells$contained[cell] == 1)
  list(x = x, tau = tau, nu = nu, phi = phi, cells = cells, cell = cell)
}
