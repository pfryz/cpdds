# Listing 1-01 (unnumbered, no LaTeX label)
# Section 1.1, Motivating examples.
# Load the annual Nile series from R and display its observation window.
# Packages: datasets.
# Input: datasets::Nile.
# Output: console summary.
# Run time: under a minute.



set.seed(1)

data(Nile, package = "datasets")
print(c(first_year = start(Nile)[1], last_year = end(Nile)[1]))
