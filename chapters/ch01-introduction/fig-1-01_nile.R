# Figure 1.1 (Fig:ch1-nile) and result-1-01
# Section 1.1, Motivating examples.
# Plot annual flows and locate the strongest single mean shift.
# Packages: ggplot2, here, readr, tibble.
# Input: data/nile.csv.
# Output: output/figures/fig-1-01_nile.pdf.
# Output: output/results/result-1-01_nile-year.csv.
# Run time: under a minute.

library(ggplot2)
library(here)
library(readr)
library(tibble)

set.seed(1)
source(here("R", "theme_book.R"))

nile <- read_csv(here("data", "nile.csv"), show_col_types = FALSE)
fig <- ggplot(nile, aes(year, flow)) +
  geom_line(linewidth = 0.275) +
  labs(title = "Nile River Annual Flow at Aswan (1871–1970)",
       subtitle = "Data in 10^8 cubic meters",
       x = "Year", y = "Flow (10^8 m³)") +
  theme_book(base_size = 6.05, grey_panel = TRUE)
ggsave(here("output", "figures", "fig-1-01_nile.pdf"), fig,
       width = 4.4, height = 3.3, units = "in", device = book_pdf,
       create.dir = TRUE)

# Section 2's absolute CUSUM provides a check on the visual choice in 1.1.
# The split is indexed by the last year in the first regime.
x <- nile$flow
n <- length(x)
k <- seq_len(n - 1L)
cusum <- sqrt(n / (k * (n - k))) * abs(cumsum(x - mean(x))[k])
tau <- which.max(cusum)
years <- tibble(last_year_before = nile$year[tau],
                first_year_after = nile$year[tau + 1L])
dir.create(here("output", "results"), recursive = TRUE, showWarnings = FALSE)
write_csv(years, here("output", "results", "result-1-01_nile-year.csv"))
print(years)
