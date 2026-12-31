# Sections 7.2 and 7.3. Each column represents one independent replicate.
mixture_lr <- function(z, p0) {
  2 * log1p(p0 * expm1(z^2 / 2))
}

normal_cusums <- function(p, offset = 0L) {
  vapply(seq_len(1000), function(i) withr::with_seed(offset + i, rnorm(p)),
         numeric(p))
}

aggregate_cusums <- function(z, p0) {
  threshold <- sqrt(2 * log(1 / p0))
  cbind(mixture = colSums(mixture_lr(z, p0)),
        sbs = colSums(abs(z) * (abs(z) > threshold)),
        subset = colSums(pmax(z^2 - threshold^2, 0)))
}
