# Section 4.1.2. On each interval the cost is a * (theta - mu)^2 + cost.
add_observation <- function(q, x) {
  dplyr::mutate(q, cost = cost + a / (a + 1) * (x - mu)^2,
                mu = (a * mu + x) / (a + 1), a = a + 1)
}

prune_quadratics <- function(q, beta, t) {
  level <- min(q$cost) + beta
  keep <- q[q$cost < level, ]
  # Intersect the old optimal intervals with the sublevel sets.
  radius <- sqrt((level - keep$cost) / keep$a)
  keep$lo <- pmax(keep$lo, keep$mu - radius)
  keep$hi <- pmin(keep$hi, keep$mu + radius)
  keep <- keep[keep$lo < keep$hi, ]
  gaps <- tibble::tibble(tau = t, a = 0, mu = 0, cost = level,
                         lo = c(-Inf, keep$hi), hi = c(keep$lo, Inf))
  dplyr::bind_rows(keep, gaps[gaps$lo < gaps$hi, ]) |>
    dplyr::arrange(lo)
}

fpop_quadratics <- function(x, beta) {
  q <- tibble::tibble(tau = 0, a = 0, mu = 0, cost = 0, lo = -Inf, hi = Inf)
  for (t in seq_along(x)) {
    q <- prune_quadratics(add_observation(q, x[t]), beta, t)
  }
  q
}
