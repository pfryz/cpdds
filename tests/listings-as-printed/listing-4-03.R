set.seed(2)
m <- 100
mu <- rep(c(seq_len(m), (m - 1):0), 6) / 25
y <- mu + rnorm(length(mu))
