sigma.est <- mad(diff(data))/sqrt(2)
cpt.mean(data, penalty = "Manual",
pen.value = 2 * sigma.est^2 * log(length(data)),
method = "PELT")
