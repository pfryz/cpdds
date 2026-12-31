> teeth <- rep(rep(c(0, 1), each = 10), 10)
> set.seed(1)
> data.teeth <- teeth + rnorm(200) * 1/2
> model.ic(sol.wbs2(data.teeth))
Change-point locations estimated by:

wbs2.ic : none
> model.sdll(sol.wbs2(data.teeth))
Change-point locations estimated by:

wbs2.sdll: 10, 20, 30, 40, 50, 61, 67, 80, 91, 96, 105,
    120, 130, 140, 150, 160, 170, 180, 190
