library(gfpop)
states <- c("spike", "decay")
calcium.graph <- graph(
  Edge("decay", "spike", penalty = 1.2, type = "up"),
  Edge("spike", "spike", penalty = 1.2, type = "up"),
  Edge("decay", "decay", penalty = 0, type = "down"),
  Edge("spike", "decay", penalty = 0, type = "down"),
  StartEnd(start = states, end = states)
)
out <- gfpop(X, mygraph = calcium.graph, type = "mean")
