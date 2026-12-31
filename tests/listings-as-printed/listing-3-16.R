cpt.mean.pelt.mad <- function(data) {
  sigma.est <- mad(diff(data))/sqrt(2)
  cpt.mean(data/sigma.est, method = "PELT")
}
