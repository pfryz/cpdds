# listing-6-01
# Section 6.4, SMUCE.
# Generate the twenty constant segments of the teeth30 signal.
# Packages: here.
# Input: twenty alternating segments.
# Output: printed on the console.
# Run time: a second.

library(here)

set.seed(1)
source(here("R", "smuce.R"))

teeth30 <- rep(rep(0:1, each = 30), 10)
print(table(teeth30))
stopifnot(all(teeth30 == teeth30_data()$mean))
