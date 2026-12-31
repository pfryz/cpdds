cpts.full(cpt.mean(data, penalty = "CROPS",
  pen.value = 2 * sigma.est^2 *
    log(length(data)) * c(1,20),
  method = "PELT"))
