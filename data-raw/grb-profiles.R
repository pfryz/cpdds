# data-grb-profiles, Figure 8.8
# Detecting gamma ray bursts
# Keep the background counts and three unnormalised burst profiles.
# Packages: here, readr.
# Input: simulations.csv.
# Output: data/grb_profiles.csv.
# Run time: under a minute.

library(here)
library(readr)

set.seed(1)

profiles <- read_csv(here("_inputs", "data", "simulations.csv"),
                     col_types = cols(.default = col_character()))
stopifnot(identical(names(profiles),
                    c("time", "background", "180703949", "170803729",
                      "140624423")))
names(profiles) <- c("time_s", "background", "grb_180703949",
                     "grb_170803729", "grb_140624423")
write_csv(profiles, here("data", "grb_profiles.csv"))
