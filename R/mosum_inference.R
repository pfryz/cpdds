# Section 6.5.5. Compare the family of local tests with selected tests.
mosum_example <- function(n, cache) {
  h <- 10L
  truth <- (1:4) * n / 5
  mu <- rep((4 + 0:4) / 8 * (-1)^(0:4), each = n / 5)
  y <- rnorm(n) + mu
  tau <- h:(n - h)
  sums <- c(0, cumsum(y))
  z <- (2 * sums[tau + 1] - sums[tau - h + 1] - sums[tau + h + 1]) /
    sqrt(2 * h)
  scan <- tibble::tibble(tau, p = 2 * pnorm(-abs(z)))
  if (!file.exists(cache)) {
    fit <- changepointsR::l0_segmentation_psi(
      y, lambda = log(n), N = 100, h = h, sigma2 = 1, include_original = TRUE
    )
    selected <- tibble::tibble(tau = as.numeric(fit$b),
                               p = as.numeric(fit$p_value))
    temp <- tempfile(tmpdir = dirname(cache))
    readr::write_csv(selected, temp)
    stopifnot(file.rename(temp, cache))
  }
  selected <- readr::read_csv(cache, show_col_types = FALSE)
  # Count true locations with at least one rejected test in their open h-window.
  matches <- function(d) {
    rejected <- d$tau[d$p * nrow(d) <= 0.05]
    sum(vapply(truth, function(b) any(abs(rejected - b) < h), logical(1)))
  }
  counts <- tibble::tibble(selective = matches(selected), mosum = matches(scan))
  list(d = tibble::tibble(time = seq_len(n), y, mu), truth = truth, h = h,
       scan = scan, selected = selected, counts = counts)
}

pvalue_panel <- function(s, adjusted, floor, ceiling) {
  scan <- s$scan
  pts <- s$selected
  if (adjusted) {
    scan$p <- scan$p * nrow(scan)
    pts$p <- pts$p * nrow(pts)
  }
  box <- tibble::tibble(lo = s$truth - s$h + 1, hi = s$truth + s$h - 1,
                        bottom = floor, top = ceiling)
  label <- if (adjusted) "Corrected p-values" else "Raw p-values"
  ggplot2::ggplot(scan, ggplot2::aes(tau, p)) +
    ggplot2::geom_rect(ggplot2::aes(xmin = lo, xmax = hi, ymin = bottom,
                                    ymax = top), fill = "#EFEFEF", data = box,
                       colour = "#737373", linewidth = 0.2,
                       inherit.aes = FALSE) +
    ggplot2::geom_vline(xintercept = s$truth, linetype = 2, colour = "red") +
    ggplot2::geom_line() + ggplot2::geom_point(data = pts, colour = "blue") +
    ggplot2::geom_hline(yintercept = 0.05, linetype = 2) +
    ggplot2::scale_y_log10(labels = book_ticks) +
    ggplot2::labs(x = NULL, y = label) +
    theme_book(8, minor_grid = FALSE)
}
