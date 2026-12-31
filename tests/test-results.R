# Compare numerical outputs with the verified run for each book result.
# Packages: here, readr. Inputs: manifest.csv, tests/ and output/results/.
# Output: numerical comparisons on the console. Run time: a few seconds.

library(here)
library(readr)

set.seed(1)

read_table <- function(path) read_csv(here(path), show_col_types = FALSE)
expected <- read_table("tests/expected-results.csv")
manifest <- read_table("manifest.csv")
cited <- expected[is.na(expected$reproduced_value), ]
external <- manifest$type == "result" & manifest$status == "cited result"
stopifnot(setequal(cited$id, manifest$id[external]),
          all(is.na(cited$output)), all(!is.na(cited$cited_value)))
expected <- expected[!is.na(expected$reproduced_value), ]
completed <- manifest$type == "result" & manifest$status == "computed"
stopifnot(setequal(expected$id, manifest$id[completed]),
          !anyDuplicated(expected[c("id", "column", "row")]))

# Read each shared output once. Entries without printed scalar targets still
# have verified computed values, for example power at a given jump size.
tables <- lapply(unique(expected$output), read_table)
names(tables) <- unique(expected$output)
current <- vapply(seq_len(nrow(expected)), function(i) {
  data <- tables[[expected$output[i]]]
  column <- expected$column[i]
  if (column == "nrow") return(as.double(nrow(data)))
  stopifnot(column %in% names(data), expected$row[i] <= nrow(data))
  as.double(data[[column]][expected$row[i]])
}, numeric(1))
agrees <- abs(current - expected$reproduced_value) <=
  1e-10 * pmax(1, abs(expected$reproduced_value))
# Timing checks compare with the measured replicates from this run.
# A freshly timed machine can differ from both printed and recorded values.
timing <- expected$id == "result-3-33"
if (any(timing)) {
  replications <- read_table("output/results/result-3-33_timing-replicates.csv")
  table <- tables[["output/results/result-3-33_package-timings.csv"]]
  ms <- vapply(seq_len(nrow(table)), function(i) {
    rows <- replications$method == table$method[i] &
      replications$design == table$design[i]
    stopifnot(sum(rows) == 10L)
    mean(replications$elapsed_ms[rows])
  }, numeric(1))
  agrees[timing] <- is.finite(current[timing]) & current[timing] >= 0 &
    abs(current[timing] - ms[expected$row[timing]]) < 1e-8
}
# Chapter 4 reports a single measured duration for each fitted method.
single_timing <- expected$id %in% c("result-4-04", "result-4-05",
                                    "result-4-16", "result-4-17")
agrees[single_timing] <- is.finite(current[single_timing]) &
  current[single_timing] > 0
if (!all(agrees)) {
  print(cbind(expected, current)[!agrees, ])
  stop("Numerical outputs differ from the verified results.")
}
intervals <- tables[["output/results/result-1-02_trend-intervals.csv"]]
stopifnot(all(intervals$start_year <= intervals$end_year))
# Figure 4.9 illustrates a threshold that differs from the grid minimisers.
grid <- read_table("output/results/fig-4-09_threshold-grid.csv")
best <- min(grid$best_vr, na.rm = TRUE)
cutoffs <- grid$threshold[which(abs(grid$best_vr - best) < 1e-10)]
stopifnot(round(best, 2) == 7.44, length(cutoffs) == 3L,
          all(round(cutoffs, 2) == c(0.29, 0.30, 0.31)))

# Section 7.5.2. Check the printed values directly on the untrimmed tree.
fits <- read_table("output/results/fig-7-07_inspect-fits.csv")
d <- fits[fits$method == "untrimmed", ]
near_300 <- abs(d$tau - 300) <= 20
near_500 <- abs(d$tau - 500) <= 20
outside <- d[!near_300 & !near_500, ]
top <- outside[order(-outside$score)[1:2], ]
top <- top[order(top$tau), ]
peak <- d[near_300, ]
peak <- peak[which.max(peak$score), ]
stopifnot(identical(top$tau, c(85, 86)),
          all(round(top$score, 2) == c(21.12, 21.46)),
          peak$tau == 302, round(peak$score, 2) == 14.63,
          all(top$score > peak$score))

# A threshold above both false scores can keep exactly the root at 503.
# No descendant can survive if its parent is pruned.
root <- d[d$depth == 1, ]
stopifnot(nrow(root) == 1L, root$tau == 503,
          root$score > max(top$score),
          all(d$score[d$depth == 2] < root$score),
          all(d$score[near_300] < max(top$score)))

cat(length(current), "comparisons passed for", length(unique(expected$id)),
    "book results.\n")
