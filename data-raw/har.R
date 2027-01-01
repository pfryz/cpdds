# data-har, Figure 1.6 (Fig:ch1-har)
# Motivating examples
# Extract the 13 published body-acceleration measures for subject 1.
# Packages: dplyr, here, readr.
# Input: train.csv.
# Output: data/har.csv.
# Run time: under a minute.

library(dplyr)
library(here)
library(readr)

set.seed(1)

features <- read_csv(
  here("_inputs", "data", "train.csv"),
  col_select = c(starts_with("tBodyAccMag"), subject, Activity),
  name_repair = "minimal", col_types = cols(.default = col_character())
)
subject_one <- features |>
  filter(subject == "1") |>
  mutate(time = as.character(row_number()))
stopifnot(nrow(subject_one) == 347L, ncol(subject_one) == 16L,
          !anyNA(subject_one))

# Shorten the feature names and number the autoregressive coefficients.
names(subject_one) <- sub("^tBodyAccMag-", "", names(subject_one))
feature_names <- sub("arCoeff\\(\\)([1-4])", "ar_coeff_\\1", names(subject_one))
names(subject_one) <- tolower(sub("\\(\\)$", "", feature_names))
write_csv(subject_one, here("data", "har.csv"))
