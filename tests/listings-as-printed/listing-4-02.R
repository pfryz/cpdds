library(robseg)
out5 <- fpop_intern(data, "Outlier", lthreshold = 2*sigma,
    pen.value = 5e8)
out5$cpts
