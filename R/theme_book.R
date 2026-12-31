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

# Draw to a temporary file so a failed export leaves the previous PDF intact.
# Finish label spacing after Cairo has closed the device and embedded fonts.
save_plot <- function(filename, plot, width, height) {
  python <- Sys.which("python3")
  if (!nzchar(python)) python <- Sys.which("python")
  if (!nzchar(python)) stop("Set up Python as described in README.md.")
  folder <- dirname(filename)
  dir.create(folder, recursive = TRUE, showWarnings = FALSE)
  raw <- tempfile(fileext = ".pdf")
  final <- tempfile(tmpdir = folder, fileext = ".pdf")
  on.exit(unlink(c(raw, final)))
  ggplot2::ggsave(raw, plot, width = width, height = height, units = "in",
                  device = book_pdf)
  script <- here::here("tools", "finish-pdf.py")
  status <- system2(python, shQuote(c(script, raw, final)))
  if (status != 0L) stop("Could not finish the PDF. See README.md for setup.")
  if (!file.rename(final, filename)) stop("Could not save ", filename)
  invisible(filename)
}
