# Common ggplot2 settings for the book's figures.
# base_size is in points at the final printed size.
theme_book <- function(base_size = 10, grey_panel = FALSE, minor_grid = TRUE) {
  if (grey_panel) {
    return(ggplot2::theme_grey(base_size = base_size))
  }
  style <- ggplot2::theme_minimal(base_size = base_size)
  if (!minor_grid) {
    style <- style + ggplot2::theme(
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(
        linewidth = 0.3 * base_size / 12, colour = "grey85"
      ),
      axis.text = ggplot2::element_text(size = base_size * 2 / 3)
    )
  }
  style
}

# Preserve en dashes and accented labels, and keep repeat runs byte-stable.
book_pdf <- function(filename, width, height, bg, ...) {
  grDevices::pdf(filename, width = width, height = height, bg = bg,
                 encoding = "WinAnsi.enc", timestamp = FALSE, ...)
}
