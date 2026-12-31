library("FastLZeroSpikeInference")

outL0 <- estimate_spike_paths(X, gamma, constraint = FALSE,
    lambda_min = 0.1, lambda_max = 10)
