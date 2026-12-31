# Figure 1.6 (Fig:ch1-har) and result-1-03
# Section 1.1, Motivating examples.
# Plot the 13 features for subject 1 and count the distinct activities.
# Packages: dplyr, ggplot2, here, readr, tidyr.
# Input: data/har.csv.
# Output: output/figures/fig-1-06_har.pdf.
# Output: output/results/result-1-03_har-activities.csv.
# Run time: under a minute.

library(dplyr)
library(ggplot2)
library(here)
library(readr)
library(tidyr)

set.seed(1)
source(here("R", "theme_book.R"))

har <- read_csv(here("data", "har.csv"), show_col_types = FALSE)
features <- har |>
  pivot_longer(mean:ar_coeff_4, names_to = "feature", values_to = "value") |>
  mutate(feature = if_else(startsWith(feature, "ar_coeff_"),
                           sub("ar_coeff_", "arCoeff()", feature),
                           paste0(feature, "()")),
         feature = paste0("tBodyAccMag-", feature))

fig <- ggplot(features, aes(time, value)) +
  geom_point(size = 0.96, stroke = 0.3) +
  facet_wrap(vars(feature), ncol = 1, scales = "free_y") +
  scale_y_continuous(labels = book_ticks,
                     guide = guide_axis(check.overlap = TRUE)) +
  labs(x = NULL, y = "Value") +
  theme_book(base_size = 6.6) +
  theme(axis.text.y = element_text(size = 5),
        strip.text = element_text(margin = margin(t = 1.5, b = 1.5)))
save_plot(here("output", "figures", "fig-1-06_har.pdf"), fig,
          width = 4.5303, height = 5.0982)

activities <- summarise(har, distinct_activities = n_distinct(activity))
dir.create(here("output", "results"), recursive = TRUE, showWarnings = FALSE)
write_csv(activities,
          here("output", "results", "result-1-03_har-activities.csv"))
print(activities)
