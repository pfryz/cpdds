# Check the Chapter 5 rank routines against direct counts, including ties.
# Packages: here. Inputs: unmodified Chapter 5 listing fixtures and R helpers.
# Output: console diagnostics. Run time: one second.
library(here)

set.seed(1)
source(here("R", "single_change.R"))
source(here("R", "rank_contrasts.R"))

printed <- new.env(parent = globalenv())
fixtures <- lapply(1:4, function(i) {
  name <- sprintf("listing-5-%02d.R", i)
  readLines(here("tests", "listings-as-printed", name), warn = FALSE)
})
for (lines in fixtures) eval(parse(text = lines), printed)
pair <- c(2, 1)
samples <- list(pair, rev(pair), c(1, 1), c(3, 1, 2), rnorm(100))
for (x in samples) {
  n <- length(x)
  k <- seq_len(n - 1L)
  # Direct counts compare a right-hand observation against each left one.
  truth <- vapply(k, function(b) {
    sum(outer(x[(b + 1):n], x[seq_len(b)], ">="))
  }, numeric(1))
  stopifnot(all(mann_whitney(x) == truth),
            all(printed$U_k_n_minus_k(x) == truth))
  if (!anyDuplicated(x)) {
    stopifnot(all(mann_whitney_fast(x) == truth),
              all(printed$U_k_n_minus_k_fast(x) == truth))
  }
  for (modulus in c(FALSE, TRUE)) {
    expected <- vapply(k, function(b) {
      rows <- vapply(x, function(value) {
        left <- mean(value >= x[seq_len(b)])
        right <- mean(value >= x[(b + 1):n])
        sqrt(b * (n - b) / n) * (left - right)
      }, numeric(1))
      if (modulus) mean(abs(rows)) else mean(rows)
    }, numeric(1))
    agree <- function(v) isTRUE(all.equal(v, expected, tolerance = 1e-12))
    stopifnot(agree(carlstein(x, modulus)),
              agree(printed$detect_cpt_carlstein(x, modulus)))
  }
}
cat("Rank routines passed at n = 2, 3 and 100.\n")
