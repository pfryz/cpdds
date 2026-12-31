set.seed(1)
samples <- purrr::map(1:100, \(i) rnorm(1000))
samples |> purrr::walk(function(x) {
  if (any(model.sdll(sol.wbs2(x))$cpts > 0))
    print("Spurious change-points found!")
})
