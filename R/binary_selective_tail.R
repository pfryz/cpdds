# Section 6.5.4. Test a split selected in the first two steps of binary
# segmentation. This also handles short, unequal windows at the series ends.
binary_selective_tail <- function(x, tau, h) {
  n <- length(x)
  nu <- local_contrast(n, tau, h)
  phi <- sum(nu * x)
  base <- c(0, cumsum(x - phi * nu))
  direction <- c(0, cumsum(nu))

  # Each signed CUSUM is a line in phi. The largest line wins the split.
  lines <- function(s, e) {
    if (s >= e) return(NULL)
    b <- s:(e - 1L)
    l <- b - s + 1
    r <- e - b
    scale <- sqrt(l * r / (l + r))
    contrast <- function(z) {
      scale * ((z[b + 1] - z[s]) / l - (z[e + 1] - z[b + 1]) / r)
    }
    a <- contrast(base)
    m <- contrast(direction)
    data.frame(b = rep(b, 2), a = c(a, -a), m = c(m, -m))
  }
  candidates <- lines(1L, n)
  ordered <- candidates[order(candidates$m, -candidates$a), ]
  ordered <- ordered[!duplicated(ordered$m), ]
  top <- integer(nrow(ordered))
  left <- rep(-Inf, nrow(ordered))
  k <- 0L
  for (i in seq_len(nrow(ordered))) {
    repeat {
      if (k == 0L) {
        crossing <- -Inf
        break
      }
      j <- top[k]
      crossing <- (ordered$a[j] - ordered$a[i]) / (ordered$m[i] - ordered$m[j])
      if (crossing > left[k]) break
      k <- k - 1L
    }
    k <- k + 1L
    top[k] <- i
    left[k] <- crossing
  }
  top <- head(top, k)
  left <- head(left, k)
  right <- c(left[-1], Inf)
  accepted <- list()
  for (i in seq_along(top)) {
    b <- ordered$b[top[i]]
    if (b == tau) {
      accepted[[length(accepted) + 1L]] <- c(left[i], right[i])
      next
    }
    rest <- rbind(lines(1L, b), lines(b + 1L, n))
    for (j in which(rest$b == tau)) {
      # Intersect all inequalities for which this signed line is largest.
      dm <- rest$m[j] - rest$m
      da <- rest$a - rest$a[j]
      if (any(dm == 0 & da > 0)) next
      lo <- max(c(left[i], da[dm > 0] / dm[dm > 0]))
      hi <- min(c(right[i], da[dm < 0] / dm[dm < 0]))
      if (lo < hi) accepted[[length(accepted) + 1L]] <- c(lo, hi)
    }
  }
  intervals <- do.call(rbind, accepted)
  stopifnot(any(intervals[, 1] <= phi & phi <= intervals[, 2]))
  mass <- function(lo, hi) {
    ifelse(lo >= hi, 0, ifelse(lo >= 0, pnorm(-lo) - pnorm(-hi),
                               pnorm(hi) - pnorm(lo)))
  }
  lo <- intervals[, 1]
  hi <- intervals[, 2]
  sum(mass(lo, pmin(hi, -abs(phi))) + mass(pmax(lo, abs(phi)), hi)) /
    sum(mass(lo, hi))
}
