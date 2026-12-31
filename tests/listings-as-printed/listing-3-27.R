# Run from the companion repository.
data <- readr::read_csv(here::here("data", "well_log_raw.csv"),
                        show_col_types = FALSE) |>
  dplyr::pull(measurement)
n <- length(data)
h <- 25
est <- purrr::map_dbl(seq_len(n), function(t) {
  median(data[max(1, t - h):min(n, t + h)])
})
residuals <- data - est
