# data-har, Figure 1.6 (Fig:ch1-har)
# Motivating examples
# Extract the 13 published body-acceleration measures for subject 1.
# Packages: dplyr, here, readr.
# Input: train.csv and human_act_tbodyaccmag.csv.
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
reference <- read_csv(
  here("_inputs", "data", "human_act_tbodyaccmag.csv"),
  col_types = cols(.default = col_character())
)
stopifnot(identical(names(subject_one), names(reference)))
for (column in names(reference)) {
  if (column == "Activity") {
    stopifnot(identical(subject_one[[column]], reference[[column]]))
  } else {
    stopifnot(identical(parse_double(subject_one[[column]]),
                        parse_double(reference[[column]])))
  }
}

# Only the common tBodyAccMag prefix and punctuation are removed.
names(subject_one) <- sub("^tBodyAccMag-", "", names(subject_one))
feature_names <- sub("arCoeff\\(\\)([1-4])", "ar_coeff_\\1", names(subject_one))
names(subject_one) <- tolower(sub("\\(\\)$", "", feature_names))
write_csv(subject_one, here("data", "har.csv"))
