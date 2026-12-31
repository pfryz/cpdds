auto.cor <- acf(residuals.clean)
c <- 1 + 2 * sum(auto.cor$acf[2:9])
out.PELT2 <- cpt.mean(data.clean, penalty = "Manual",
  method = "PELT",
  pen.value = 2 * c * sigma^2 * log(length(data.clean)))
