# Figure 1.7 (Fig:ch1-eurusd)
# Section 1.1, Motivating examples.
# Plot one published ECB reference rate per observation date.
# Packages: ggplot2, here, readr.
# Input: data/ecb_eurusd.csv.
# Output: output/figures/fig-1-07_eurusd.pdf.
# Run time: under a minute.

library(ggplot2)
library(here)
library(readr)

set.seed(1)
source(here("R", "theme_book.R"))

rates <- read_csv(
  here("data", "ecb_eurusd.csv"),
  col_types = cols(date = col_date(), usd_per_eur = col_double())
)
fig <- ggplot(rates, aes(date, usd_per_eur)) +
  geom_line(linewidth = 0.22) +
  scale_x_date(date_breaks = "2 months", date_labels = "%b %Y") +
  labs(x = "Date", y = "US dollars per euro") +
  theme_book(base_size = 6.6) +
  theme(panel.grid.minor = element_blank(),
        panel.grid.major = element_line(linewidth = 0.165, colour = "grey85"))
ggsave(here("output", "figures", "fig-1-07_eurusd.pdf"), fig,
       width = 4.2888, height = 2.9166, units = "in", device = book_pdf,
       create.dir = TRUE)
