library("changepoint")
out.PELT1 <- cpt.mean(data.clean, penalty = "Manual",
  method = "PELT",
  pen.value = 2 * sigma^2 * log(length(data.clean)))
