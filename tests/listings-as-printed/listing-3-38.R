out.CROPS <- cpt.mean(data.clean, penalty = "CROPS",
  method = "PELT",
  pen.value = 2 * sigma^2 *
    log(length(data.clean)) * c(1,20))
