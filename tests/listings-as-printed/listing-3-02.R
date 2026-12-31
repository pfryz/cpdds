mscale <- c(rep(0, 150), rep(5, 30), rep(4, 120))
set.seed(1)
noise <- rnorm(300)
mscale.easy <- mscale + 1.95 * noise
mscale.difficult <- mscale + 3 * noise
