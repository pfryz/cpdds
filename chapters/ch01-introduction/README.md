# Chapter 1. Introduction

Each script runs from the repository root with R 4.6.2 and the packages
in the project lockfile. For example, to draw the temperature series and
compute its overlapping NSP intervals, run

```sh
Rscript chapters/ch01-introduction/fig-1-05_temperature-intervals.R
```

## Motivating examples

<!-- begin generated inventory -->
| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 1.1 | Annual Nile flow at Aswan | [fig-1-01_nile.R](../../chapters/ch01-introduction/fig-1-01_nile.R) | [fig-1-01_nile.pdf](../../output/figures/fig-1-01_nile.pdf) |
| data-nile | Annual Nile flow at Aswan | [nile.R](../../data-raw/nile.R) | [nile.csv](../../data/nile.csv) |
| listing-1-01 | Load annual Nile flows from base R | [listing-1-01_nile.R](../../chapters/ch01-introduction/listing-1-01_nile.R) | Console |
| result-1-01 | Possible visual break in 1898 (1899 as the first new-regime observation) | [fig-1-01_nile.R](../../chapters/ch01-introduction/fig-1-01_nile.R) | [result-1-01_nile-year.csv](../../output/results/result-1-01_nile-year.csv) |
| Figure 1.2 | Borehole measurements before outlier removal | [fig-1-02_well-log.R](../../chapters/ch01-introduction/fig-1-02_well-log.R) | [fig-1-02_well-log.pdf](../../output/figures/fig-1-02_well-log.pdf) |
| data-well-log-raw | Original borehole series including outliers | [well-log.R](../../data-raw/well-log.R) | [well_log_raw.csv](../../data/well_log_raw.csv) |
| Figure 1.3 | Annual global temperature anomalies with uncertainty bounds | [fig-1-03_temperature.R](../../chapters/ch01-introduction/fig-1-03_temperature.R) | [fig-1-03_temperature.pdf](../../output/figures/fig-1-03_temperature.pdf) |
| data-temperature-anomaly | HadCRUT5 world anomaly and uncertainty limits | [temperature-anomaly.R](../../data-raw/temperature-anomaly.R) | [temperature_anomaly.csv](../../data/temperature_anomaly.csv) |
| Figure 1.4 | England and Wales winter precipitation totals | [fig-1-04_winter-precipitation.R](../../chapters/ch01-introduction/fig-1-04_winter-precipitation.R) | [fig-1-04_winter-precipitation.pdf](../../output/figures/fig-1-04_winter-precipitation.pdf) |
| data-winter-precipitation | HadUKP winter totals for England and Wales | [winter-precipitation.R](../../data-raw/winter-precipitation.R) | [winter_precipitation.csv](../../data/winter_precipitation.csv) |
| Figure 1.5 | Global temperature anomalies with overlapping NSP intervals for trend changes | [fig-1-05_temperature-intervals.R](../../chapters/ch01-introduction/fig-1-05_temperature-intervals.R) | [fig-1-05_temperature-intervals.pdf](../../output/figures/fig-1-05_temperature-intervals.pdf) |
| result-1-02 | Number of overlapping NSP trend intervals (4) | [fig-1-05_temperature-intervals.R](../../chapters/ch01-introduction/fig-1-05_temperature-intervals.R) | [result-1-02_trend-intervals.csv](../../output/results/result-1-02_trend-intervals.csv) |
| Figure 1.6 | Body-acceleration summaries for subject 1, faceted by feature | [fig-1-06_har.R](../../chapters/ch01-introduction/fig-1-06_har.R) | [fig-1-06_har.pdf](../../output/figures/fig-1-06_har.pdf) |
| data-har | Subject 1 training data, time-domain body-acceleration magnitude features | [har.R](../../data-raw/har.R) | [har.csv](../../data/har.csv) |
| result-1-03 | Number of distinct activity labels represented (6) | [fig-1-06_har.R](../../chapters/ch01-introduction/fig-1-06_har.R) | [result-1-03_har-activities.csv](../../output/results/result-1-03_har-activities.csv) |
| Figure 1.7 | Daily US dollars per euro from ECB reference rates | [fig-1-07_eurusd.R](../../chapters/ch01-introduction/fig-1-07_eurusd.R) | [fig-1-07_eurusd.pdf](../../output/figures/fig-1-07_eurusd.pdf) |
| data-ecb-eurusd | Daily euro reference exchange rate against the US dollar | [ecb-eurusd.R](../../data-raw/ecb-eurusd.R) | [ecb_eurusd.csv](../../data/ecb_eurusd.csv) |
<!-- end generated inventory -->

The [data catalogue](../../data/README.md) gives units, provenance and
conversion details.
