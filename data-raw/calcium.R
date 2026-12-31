# data-calcium, Section 4 calcium imaging example
# Calcium imaging
# Extract cell 13 from the official Spikefinder series 7 training files.
# Packages: here, readr, tibble, tools.
# Input: Berens lab's pinned fluorescence and ground-truth spike tables.
# Output: data/calcium.csv on the reader's computer.
# Run time: under a minute.

library(here)

set.seed(1)

source(here("R", "calcium_spikes.R"))
message("Spikefinder training series 7, cell 13: ", spikefinder_csv())
