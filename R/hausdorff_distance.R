# Section 3.9.3, measuring accuracy with possibly empty change-point sets.
hausdorff_distance <- function(truth, estimated, n) {
  stopifnot(length(n) == 1L, is.finite(n), n >= 1,
            all(truth >= 1 & truth < n), all(estimated >= 1 & estimated < n))
  if (!length(truth) && !length(estimated)) return(0)
  if (!length(truth) || !length(estimated)) return(n)

  nearest <- function(from, to) {
    to <- sort(unique(to))
    left <- findInterval(from, to)
    pmin(abs(from - to[pmax(1L, left)]),
         abs(from - to[pmin(length(to), left + 1L)]))
  }
  max(nearest(truth, estimated), nearest(estimated, truth))
}
