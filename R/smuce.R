# Section 6.4. Calibrate once, independently of the 1,000 signal draws.
smuce_quantile <- function(alpha) {
  options <- list(simulation = "vectorIncreased", load = list(package = TRUE),
                  save = list())
  withr::with_seed(1, stepR::critVal(600, alpha = alpha, output = "vector",
                                    options = options))
}

teeth30_data <- function() {
  readr::read_csv(here::here("data", "teeth30.csv"), show_col_types = FALSE)
}
