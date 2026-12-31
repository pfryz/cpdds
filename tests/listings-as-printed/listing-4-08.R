library(genlasso)
source(here::here("R", "calcium_spikes.R"))
X <- calcium_series() |>
  dplyr::slice_head(n = 1000) |>
  dplyr::pull(fluorescence)

N <- length(X)
gamma <- 0.986
i <- seq_len(N - 1)
D <- matrix(0, nrow = N - 1, ncol = N)
D[cbind(i, i)] <- -gamma
D[cbind(i, i + 1)] <- 1
outL1 <- genlasso(X, D = D)
