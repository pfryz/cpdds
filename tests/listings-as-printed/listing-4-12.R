library(breakfast)
set.seed(123)
n <- 500
tau_true <- c(100, 200, 300, 400)
slopes <- c(0.5, -0.3, 0.4, -0.2, 0.1)
increments <- rep(slopes, diff(c(0, tau_true, n)))
f <- 10 + cumsum(c(0, increments[-1]))
X <- f + rnorm(n, sd = 20)
