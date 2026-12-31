# Section 7.4. With a fixed sparsity, only d rows of the CUSUM matrix change.
# Store the unchanged rows' contributions to the two small cross-products.
inspect_parts <- function(cusum, d, lambda) {
  fixed <- cusum[-seq_len(d), , drop = FALSE]
  stopifnot(max(abs(fixed)) > lambda)
  soft <- sign(fixed) * pmax(abs(fixed) - lambda, 0)
  list(changed = cusum[seq_len(d), , drop = FALSE],
       gram = crossprod(soft), project = crossprod(fixed, soft))
}

inspect_shifted <- function(parts, shift, lambda) {
  changed <- sweep(parts$changed, 2, shift, "+")
  soft <- sign(changed) * pmax(abs(changed) - lambda, 0)
  # The right singular vector is only n - 1 dimensional. Multiplying back
  # through the thresholded matrix gives the same projection as sparse.svd.
  gram <- parts$gram + crossprod(soft)
  eig <- RSpectra::eigs_sym(gram, 1, which = "LA")
  v <- eig$vectors[, 1] / sqrt(eig$values[1])
  projected <- parts$project %*% v + crossprod(changed, soft %*% v)
  max(abs(projected))
}
