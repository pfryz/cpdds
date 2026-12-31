LR <- function(x) {
  # Input: data vector of length >= 2
  # Output: list with max LR statistic and estimated
  #   change-point location

  n <- length(x)
  S <- cumsum(x)
  tau <- seq_len(n - 1)

  # Difference in means before and after each candidate
  #   change-point
  D <- S[tau] / tau - (S[n] - S[tau]) / (n - tau)

  # Likelihood-ratio statistic at each location
  LR_tau <- D^2 * tau * (n - tau) / n

  list(LR = max(LR_tau), tau.hat = which.max(LR_tau))
}
