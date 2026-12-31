# data-grb-081101167 and data-grb-081122614, Figure 8.7 (Fig:ch8-GRBs)
# Detecting gamma ray bursts
# Keep each supplied bin width and the original detector times.
# Packages: dplyr, here, readr.
# Input: the 0.2-second and 2-second CSVs for each burst.
# Output: data/grb_081101167.csv, data/grb_081122614.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)

set.seed(1)

for (burst in c("081101167", "081122614")) {
  read_bins <- function(width) {
    file <- paste0(burst, "_bw_", width, ".csv")
    read_csv(here("_inputs", "data", file),
             col_types = cols(.default = col_character())) |>
      transmute(bin_width_s = width, time_s = time, counts_per_s = count)
  }
  rates <- bind_rows(read_bins(0.2), read_bins(2))
  write_csv(rates, here("data", paste0("grb_", burst, ".csv")))
}
