cpt.mean(data,
  pen.value = 2 * sigma.est^2 * log(length(data)),
  penalty = "Manual", method = "PELT")
