# Section 4.1.5. Spikes and fluorescence share the 100 Hz observation grid.
spikefinder_csv <- function() {
  path <- here::here("data", "calcium.csv")
  if (file.exists(path)) return(path)

  # Spikefinder numbers its columns from zero. Header 12 is the 13th cell.
  base <- paste0("https://raw.githubusercontent.com/berenslab/",
                 "spikefinder_analysis/",
                 "def1f8c2c5268eb71e83f57c265d4b3c102fb5f8/data/raw/truth/")
  read_channel <- function(channel, sha256) {
    url <- paste0(base, "7.train.", channel, ".csv")
    file <- tempfile(fileext = ".csv")
    on.exit(unlink(file))
    status <- utils::download.file(url, file, mode = "wb", quiet = TRUE)
    if (status != 0L || !identical(unname(tools::sha256sum(file)), sha256)) {
      stop("Could not verify the official Spikefinder file: ", url)
    }
    # Read fluorescence as text to preserve the recorded precision.
    cell <- readr::cols_only(`12` = readr::col_character())
    readr::read_csv(file, col_types = cell, name_repair = "minimal")[[1]]
  }
  fluorescence <- read_channel("calcium",
    "fb32102d8462c28792fd7719494d97c2e7a671e3bba496ad5973cf97b043e64d")
  spikes <- read_channel("spikes",
    "4e34e282fc4cf54e6310092184d91e8fec4c55981db313c884eac9b302da950b")
  trace <- tibble::tibble(index = seq_along(fluorescence), fluorescence,
                          spike_count = as.integer(spikes))
  stopifnot(nrow(trace) == 23973L,
            identical(which(is.na(fluorescence)), 23971:23973),
            identical(is.na(fluorescence), is.na(trace$spike_count)))
  # Readers can retry an interrupted download without a partial CSV.
  staged <- tempfile(tmpdir = dirname(path))
  on.exit(unlink(staged))
  readr::write_csv(trace, staged)
  if (!file.rename(staged, path) && !file.exists(path)) {
    stop("Could not save the Spikefinder extract to ", path)
  }
  path
}

calcium_series <- function() {
  x <- readr::read_csv(spikefinder_csv(), show_col_types = FALSE)
  x[!is.na(x$fluorescence), ]
}

calcium_lasso <- function(y, gamma = 0.986) {
  n <- length(y)
  i <- seq_len(n - 1)
  d <- matrix(0, nrow = n - 1, ncol = n)
  d[cbind(i, i)] <- -gamma
  d[cbind(i, i + 1)] <- 1
  genlasso::genlasso(y, D = d)
}

spike_path <- function(y, positive) {
  FastLZeroSpikeInference::estimate_spike_paths(
    y, 0.986, lambda_min = 0.1, lambda_max = 10,
    constraint = positive, max_iters = 100
  )
}

spike_fit <- function(path, index) {
  fit <- path$path_fits[[index]]
  # Path fits store the trace backwards and spike indices forwards.
  signal <- rev(fit$estimated_calcium)
  tau <- fit$spikes
  height <- signal[tau] - 0.986 * signal[tau - 1L]
  list(signal = signal, spikes = tau[height > 0], negative = tau[height < 0])
}

decay_graph <- function(penalty) {
  states <- c("spike", "decay")
  gfpop::graph(
    gfpop::Edge("decay", "spike", penalty = penalty, type = "up"),
    gfpop::Edge("spike", "spike", penalty = penalty, type = "up"),
    gfpop::Edge("decay", "decay", penalty = 0, type = "down"),
    gfpop::Edge("spike", "decay", penalty = 0, type = "down"),
    gfpop::StartEnd(start = states, end = states)
  )
}

vr_distance <- function(truth, estimate, n, delta = 0.1) {
  # Linearity lets us smooth the difference in counts just once. The two
  # one-sided filters together give the book's two-sided Laplace kernel.
  count <- tabulate(truth, n) - tabulate(estimate, n)
  decay <- exp(-delta)
  forward <- as.numeric(stats::filter(count, decay, method = "recursive"))
  backward <- rev(as.numeric(stats::filter(rev(count), decay,
                                           method = "recursive")))
  sum(abs(forward + backward - count)) * (1 - decay) / (1 + decay)
}

calcium_panel <- function(y, truth, red, blue = NULL, ymax = 5,
                          y_breaks = ggplot2::waiver()) {
  df <- tibble::tibble(time = seq_along(y) / 100, fluorescence = y)
  ticks <- function(spikes, level, ink) {
    data <- tibble::tibble(time = spikes / 100)
    ggplot2::geom_segment(ggplot2::aes(x = time, xend = time), data = data,
                          y = level, yend = level - 0.3, colour = ink,
                          inherit.aes = FALSE, linewidth = 0.35)
  }
  p <- ggplot2::ggplot(df, ggplot2::aes(time, fluorescence)) +
    ggplot2::geom_point(size = 0.25) +
    ticks(truth, -0.2, "black") + ticks(red$spikes, -0.6, "red") +
    ggplot2::scale_y_continuous(limits = c(-1.5, ymax), breaks = y_breaks) +
    ggplot2::labs(x = "Time (s)", y = "Fluorescence") +
    theme_book(8, minor_grid = FALSE)
  red_line <- ggplot2::geom_line(ggplot2::aes(y = red$signal), colour = "red",
                                 linewidth = 0.45, na.rm = TRUE)
  p <- p + red_line
  if (!is.null(blue)) {
    p <- p + ggplot2::geom_line(ggplot2::aes(y = blue$signal),
                               colour = "#005683", linetype = "32",
                               linewidth = 0.82,
                               na.rm = TRUE) +
      ticks(blue$spikes, -1, "#005683")
  }
  p
}
