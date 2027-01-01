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

# Preserve mathematical minus signs when Cairo draws numeric tick labels.
book_ticks <- function(x) {
  labels <- format(x, trim = TRUE, justify = "left")
  labels[is.na(x)] <- NA
  gsub("-", "\u2212", labels, fixed = TRUE)
}

# The figures use a white page and embedded subsets of Helvetica.
# Use a normal text font for the Unicode Greek letters in plotmath.
book_pdf <- function(filename, width, height, bg, ...) {
  grDevices::cairo_pdf(filename, width = width, height = height, bg = "white",
                       family = "Helvetica", symbolfamily = "Helvetica", ...)
}

save_plot <- function(filename, plot, width, height) {
  folder <- dirname(filename)
  dir.create(folder, recursive = TRUE, showWarnings = FALSE)
  ggplot2::ggsave(filename, plot, width = width, height = height, units = "in",
                  device = book_pdf)
}
