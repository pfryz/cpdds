# Figure 1.3 (Fig:ch1-temp)
# Section 1.1, Motivating examples.
# Plot the global anomaly and its published 95% uncertainty bounds.
# Packages: ggplot2, here, readr.
# Input: data/temperature_anomaly.csv.
# Output: output/figures/fig-1-03_temperature.pdf.
# Run time: under a minute.

library(ggplot2)
library(here)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))

temperature <- read_csv(here("data", "temperature_anomaly.csv"),
                        show_col_types = FALSE)
fig <- ggplot(temperature, aes(year, anomaly_c)) +
  geom_ribbon(aes(ymin = lower_c, ymax = upper_c),
              fill = "#a6cee3", alpha = 0.4) +
  geom_line(colour = "#1f78b4", linewidth = 0.55) +
  labs(title = "Global Temperature Anomaly (relative to 1861–1890)",
       subtitle = "Annual average with uncertainty bounds",
       x = "Year", y = "Temperature anomaly (°C)") +
  theme_book(base_size = 7.7) +
  theme(plot.title = element_text(face = "bold"),
        plot.subtitle = element_text(colour = "grey30"))
ggsave(here("output", "figures", "fig-1-03_temperature.pdf"), fig,
       width = 4.4, height = 3.3, units = "in", device = book_pdf,
       create.dir = TRUE)
