# listing-3-02
# Section 3.8.2, Steepest Drop to Low Levels.
# Recreate the two noisy signals on the same Gaussian draw.
# Packages: here, readr, tibble.
# Input: data/multiscale.csv for the independent data check.
# Output: printed on the console.
# Run time: a second.

library(here)
library(readr)
library(tibble)

set.seed(1)

mu <- rep(c(0, 5, 4), c(150, 30, 120))
noise <- rnorm(length(mu))
series <- tibble(easy = mu + 1.95 * noise, difficult = mu + 3 * noise)
saved <- read_csv(here("data", "multiscale.csv"), show_col_types = FALSE)
stopifnot(isTRUE(all.equal(series$easy, saved$easy)),
          isTRUE(all.equal(series$difficult, saved$difficult)))
print(head(series))
