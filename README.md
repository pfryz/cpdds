# Change-Point Detection and Data Segmentation

R code and data for the book by Paul Fearnhead and Piotr Fryzlewicz. The
companion reproduces 99 figures and provides runnable versions of all 60
printed listings. The inventory also tracks numerical claims and distinguishes
the book’s experiments from studies cited for context. The
[earlier chapter drafts](https://pfryz.github.io/publications/index.html#book)
use a different numbering scheme.

[Browse the figures](output/figures/) · [Numerical results](output/results/) ·
[Data and sources](data/README.md) · [Reproduction notes](REPORT.md)

## Find a chapter

1. [Introduction](chapters/ch01-introduction/)
2. [Detecting a single change-point](chapters/ch02-single-change/)
3. [Multiple changes in Gaussian mean](chapters/ch03-multiple-gaussian-mean/)
4. [Other parametric problems in univariate data](chapters/ch04-univariate-parametric/)
5. [Nonparametric testing and detection](chapters/ch05-nonparametric/)
6. [Inference](chapters/ch06-inference/)
7. [Multivariate changes in mean](chapters/ch07-multivariate/)
8. [Online change-point detection](chapters/ch08-online/)

## Run an example

[Download and extract the repository](https://github.com/pfryz/cpdds/archive/refs/heads/main.zip)
or clone it with `git clone https://github.com/pfryz/cpdds.git`.
We used R 4.6.2 on Apple Silicon. On macOS, install XQuartz 2.8.5 or later.
Loading `mosum` also loads R's `tcltk` package, which needs the X11 libraries
that XQuartz provides. [XQuartz installer](https://www.xquartz.org/) ·
[CRAN's macOS installation notes](https://cran.r-project.org/bin/macosx/)

On a Mac with Homebrew, install FreeType with `brew install freetype` if
needed. The following R commands let the compiler find it when building
`systemfonts` from source. Run them in R from the repository root to
install the pinned packages.

```r
if (Sys.info()[["sysname"]] == "Darwin" && nzchar(Sys.which("brew"))) {
  prefix <- system2("brew", c("--prefix", "freetype"), stdout = TRUE)
  Sys.setenv(LIBRARY_PATH = file.path(prefix, "lib"))
}
renv::restore()
```

To redraw the figures, use R with Cairo support and Python 3 with
[pypdf](tools/requirements.txt). We tested Python 3.12 and 3.14.
From the repository root, create a virtual environment once, activate it
and install the PDF library.

```sh
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install -r tools/requirements.txt
```

On Windows, use `py -m venv .venv` and `.venv\Scripts\Activate.ps1` in
PowerShell, then `python -m pip install -r tools/requirements.txt`.
Activate the environment in each new terminal before running a figure
script. For example, from the repository root run

```sh
Rscript chapters/ch01-introduction/fig-1-05_temperature-intervals.R
```

The 99 PDFs in [output/figures](output/figures/) are the figures used in
the book. Each figure script embeds the fonts and finishes the label
spacing automatically. [Details of the PDF output](REPORT.md#figures)

Numerical analyses print their results and write CSVs in `output/results/`.
Some long simulations reuse saved replicates. The corresponding script
names its cache and regenerates it when the cache is absent.
[Data and attribution](data/README.md)

## Reproduce the book

```sh
Rscript run_all.R
Rscript run_all.R --skip-slow
Rscript tests/test-listings.R
Rscript tests/test-results.R
Rscript tests/test-rank-routines.R
Rscript tests/test-selective-tail.R
Rscript tests/test-focus.R
Rscript tests/test-inventory.R
```

The first command runs each distinct chapter script once in a fresh R session.
The second is an alternative that skips scripts taking over ten minutes.
With the supplied simulation caches, all scripts run within this limit.
Fifteen CSVs are included. The first calcium example downloads Spikefinder
training series 7 from the challenge organisers and saves cell 13 locally.
To prepare for offline work, run `Rscript data-raw/calcium.R` once while
online. With the authors' original files present locally,
`Rscript run_all.R --rebuild-data` also runs the data converters.
The printed-listing test records the package diagnostics for each example.
The numerical checks compare the outputs against the recorded results and
treat run times as machine-dependent. [Printed-listing outcomes](tests/listing-runs.csv) ·
[Numerical checks](tests/expected-results.csv) · [Reproduction notes](REPORT.md)

## Book items

Each chapter below lists the figure, listing, result or dataset, its script
and its output. Expand a chapter to find an item. Numbering follows the
book. The machine-readable inventory also gives LaTeX labels,
requested plot sizes in inches and measured run times in minutes.
The tables can be regenerated with
`Rscript tools/update-index.R`. [Manifest](manifest.csv)

<!-- begin generated inventory -->
<details><summary>Chapter 1. Introduction</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 1.1 | Annual Nile flow at Aswan | [fig-1-01_nile.R](chapters/ch01-introduction/fig-1-01_nile.R) | [fig-1-01_nile.pdf](output/figures/fig-1-01_nile.pdf) |
| data-nile | Annual Nile flow at Aswan | [nile.R](data-raw/nile.R) | [nile.csv](data/nile.csv) |
| listing-1-01 | Load annual Nile flows from base R | [listing-1-01_nile.R](chapters/ch01-introduction/listing-1-01_nile.R) | Console |
| result-1-01 | Possible visual break in 1898 (1899 as the first new-regime observation) | [fig-1-01_nile.R](chapters/ch01-introduction/fig-1-01_nile.R) | [result-1-01_nile-year.csv](output/results/result-1-01_nile-year.csv) |
| Figure 1.2 | Borehole measurements before outlier removal | [fig-1-02_well-log.R](chapters/ch01-introduction/fig-1-02_well-log.R) | [fig-1-02_well-log.pdf](output/figures/fig-1-02_well-log.pdf) |
| data-well-log-raw | Original borehole series including outliers | [well-log.R](data-raw/well-log.R) | [well_log_raw.csv](data/well_log_raw.csv) |
| Figure 1.3 | Annual global temperature anomalies with uncertainty bounds | [fig-1-03_temperature.R](chapters/ch01-introduction/fig-1-03_temperature.R) | [fig-1-03_temperature.pdf](output/figures/fig-1-03_temperature.pdf) |
| data-temperature-anomaly | HadCRUT5 world anomaly and uncertainty limits | [temperature-anomaly.R](data-raw/temperature-anomaly.R) | [temperature_anomaly.csv](data/temperature_anomaly.csv) |
| Figure 1.4 | England and Wales winter precipitation totals | [fig-1-04_winter-precipitation.R](chapters/ch01-introduction/fig-1-04_winter-precipitation.R) | [fig-1-04_winter-precipitation.pdf](output/figures/fig-1-04_winter-precipitation.pdf) |
| data-winter-precipitation | HadUKP winter totals for England and Wales | [winter-precipitation.R](data-raw/winter-precipitation.R) | [winter_precipitation.csv](data/winter_precipitation.csv) |
| Figure 1.5 | Global temperature anomalies with overlapping NSP intervals for trend changes | [fig-1-05_temperature-intervals.R](chapters/ch01-introduction/fig-1-05_temperature-intervals.R) | [fig-1-05_temperature-intervals.pdf](output/figures/fig-1-05_temperature-intervals.pdf) |
| result-1-02 | Number of overlapping NSP trend intervals (4) | [fig-1-05_temperature-intervals.R](chapters/ch01-introduction/fig-1-05_temperature-intervals.R) | [result-1-02_trend-intervals.csv](output/results/result-1-02_trend-intervals.csv) |
| Figure 1.6 | Body-acceleration summaries for subject 1, faceted by feature | [fig-1-06_har.R](chapters/ch01-introduction/fig-1-06_har.R) | [fig-1-06_har.pdf](output/figures/fig-1-06_har.pdf) |
| data-har | Subject 1 training data, time-domain body-acceleration magnitude features | [har.R](data-raw/har.R) | [har.csv](data/har.csv) |
| result-1-03 | Number of distinct activity labels represented (6) | [fig-1-06_har.R](chapters/ch01-introduction/fig-1-06_har.R) | [result-1-03_har-activities.csv](output/results/result-1-03_har-activities.csv) |
| Figure 1.7 | Daily US dollars per euro from ECB reference rates | [fig-1-07_eurusd.R](chapters/ch01-introduction/fig-1-07_eurusd.R) | [fig-1-07_eurusd.pdf](output/figures/fig-1-07_eurusd.pdf) |
| data-ecb-eurusd | Daily euro reference exchange rate against the US dollar | [ecb-eurusd.R](data-raw/ecb-eurusd.R) | [ecb_eurusd.csv](data/ecb_eurusd.csv) |

</details>

<details><summary>Chapter 2. Detecting a Single Change-Point</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| listing-2-01 | Compute the single-change likelihood-ratio statistic | [listing-2-01_likelihood-ratio.R](chapters/ch02-single-change/listing-2-01_likelihood-ratio.R) | Console |
| Figure 2.1 | Null critical values by sample size and the distribution of the location of the maximum | [fig-2-01_null-thresholds.R](chapters/ch02-single-change/fig-2-01_null-thresholds.R) | [fig-2-01_null-thresholds.pdf](output/figures/fig-2-01_null-thresholds.pdf) |
| Figure 2.2 | Effect of minimum segment length on thresholds, with a power bound by jump size | [fig-2-02_minimum-length.R](chapters/ch02-single-change/fig-2-02_minimum-length.R) | [fig-2-02_minimum-length.pdf](output/figures/fig-2-02_minimum-length.pdf) |
| result-2-01 | Approximate sample-size multiplier when the jump is halved (4) | [fig-2-02_minimum-length.R](chapters/ch02-single-change/fig-2-02_minimum-length.R) | [result-2-01_sample-size.csv](output/results/result-2-01_sample-size.csv) |
| result-2-02 | Approximate jump size below which the midpoint change is hard to detect (0.2) | [fig-2-02_minimum-length.R](chapters/ch02-single-change/fig-2-02_minimum-length.R) | [result-2-02_power-bound.csv](output/results/result-2-02_power-bound.csv) |
| result-2-03 | Approximate jump size above which the midpoint change is easy to detect (0.4) | [fig-2-02_minimum-length.R](chapters/ch02-single-change/fig-2-02_minimum-length.R) | [result-2-02_power-bound.csv](output/results/result-2-02_power-bound.csv) |
| Figure 2.3 | CUSUM trajectories, local detail and estimated locations across three simulation settings | [fig-2-03_cusum-localisation.R](chapters/ch02-single-change/fig-2-03_cusum-localisation.R) | [fig-2-03_cusum-localisation.pdf](output/figures/fig-2-03_cusum-localisation.pdf) |
| result-2-04 | Localisation-error multiplier after halving jump size (4) | [fig-2-03_cusum-localisation.R](chapters/ch02-single-change/fig-2-03_cusum-localisation.R) | [result-2-04_jump-location-scaling.csv](output/results/result-2-04_jump-location-scaling.csv) |
| result-2-05 | Detection probability at n=100 with a half-unit jump (about 50%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-05_detection-power.csv](output/results/result-2-05_detection-power.csv) |
| result-2-06 | Detection probability at n=400 with a half-unit jump (about 97%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-05_detection-power.csv](output/results/result-2-05_detection-power.csv) |
| result-2-07 | Detection probability at n=100 with a unit jump (about 99%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-05_detection-power.csv](output/results/result-2-05_detection-power.csv) |
| Figure 2.4 | Three histograms of jump estimates conditional on detection | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [fig-2-04_jump-bias.pdf](output/figures/fig-2-04_jump-bias.pdf) |
| result-2-08 | Relative jump bias at n=100 with a half-unit jump (62%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-08_jump-bias.csv](output/results/result-2-08_jump-bias.csv) |
| result-2-09 | Relative jump bias at n=400 with a half-unit jump (7.4%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-08_jump-bias.csv](output/results/result-2-08_jump-bias.csv) |
| result-2-10 | Relative jump bias at n=100 with a unit jump (5.7%) | [fig-2-04_jump-bias.R](chapters/ch02-single-change/fig-2-04_jump-bias.R) | [result-2-08_jump-bias.csv](output/results/result-2-08_jump-bias.csv) |
| Figure 2.5 | Null CUSUM on the geometric grid and joint distribution of full and grid maxima | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [fig-2-05_grid-statistic.pdf](output/figures/fig-2-05_grid-statistic.pdf) |
| result-2-11 | Number of distinct geometric-grid points for n=10000 and epsilon=0.25 (72) | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [result-2-11_grid-size.csv](output/results/result-2-11_grid-size.csv) |
| result-2-12 | Full-scan Bonferroni critical value (20.8) | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [result-2-12_bonferroni.csv](output/results/result-2-12_bonferroni.csv) |
| result-2-13 | Geometric-grid Bonferroni critical value (11.5) | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [result-2-12_bonferroni.csv](output/results/result-2-12_bonferroni.csv) |
| result-2-14 | Full-scan Monte Carlo critical value (11.4) | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [result-2-14_monte-carlo.csv](output/results/result-2-14_monte-carlo.csv) |
| result-2-15 | Geometric-grid Monte Carlo critical value (10.4) | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [result-2-14_monte-carlo.csv](output/results/result-2-14_monte-carlo.csv) |
| Figure 2.6 | Power across change locations under two threshold calibrations | [fig-2-05_grid-statistic.R](chapters/ch02-single-change/fig-2-05_grid-statistic.R) | [fig-2-06_grid-power.pdf](output/figures/fig-2-06_grid-power.pdf) |
| Figure 2.7 | Simulated data and full-interval and restricted likelihood ratios | [fig-2-07_multiple-changes.R](chapters/ch02-single-change/fig-2-07_multiple-changes.R) | [fig-2-07_multiple-changes.pdf](output/figures/fig-2-07_multiple-changes.pdf) |
| Figure 2.8 | False alarms under AR(1) dependence with alternative threshold scalings | [fig-2-08_ar-false-positives.R](chapters/ch02-single-change/fig-2-08_ar-false-positives.R) | [fig-2-08_ar-false-positives.pdf](output/figures/fig-2-08_ar-false-positives.pdf) |
| Figure 2.9 | Detected locations under Gaussian and Student noise with and without trimming | [fig-2-09_heavy-tails.R](chapters/ch02-single-change/fig-2-09_heavy-tails.R) | [fig-2-09_heavy-tails.pdf](output/figures/fig-2-09_heavy-tails.pdf) |
| listing-2-02 | Estimate a change-test p-value by permutation | [listing-2-02_permutation.R](chapters/ch02-single-change/listing-2-02_permutation.R) | Console |
| result-2-16 | Gaussian-calibrated rejection under Gaussian noise (5.6%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-16_gaussian-calibration.csv](output/results/result-2-16_gaussian-calibration.csv) |
| result-2-17 | Gaussian-calibrated rejection under Student noise (9.5%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-16_gaussian-calibration.csv](output/results/result-2-16_gaussian-calibration.csv) |
| result-2-18 | Gaussian-calibrated rejection under exponential noise (10.7%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-16_gaussian-calibration.csv](output/results/result-2-16_gaussian-calibration.csv) |
| result-2-19 | Permutation rejection under Gaussian noise (5.3%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-19_permutation-size.csv](output/results/result-2-19_permutation-size.csv) |
| result-2-20 | Permutation rejection under Student noise (4.9%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-19_permutation-size.csv](output/results/result-2-19_permutation-size.csv) |
| result-2-21 | Permutation rejection under exponential noise (4.3%) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-19_permutation-size.csv](output/results/result-2-19_permutation-size.csv) |
| result-2-22 | Monte Carlo standard error for the size experiment (about 0.5 percentage points) | [result-2-16_gaussian-calibration.R](chapters/ch02-single-change/result-2-16_gaussian-calibration.R) | [result-2-22_mc-error.csv](output/results/result-2-22_mc-error.csv) |
| Figure 2.10 | Poisson and transformed-Gaussian likelihood profiles and their simulated maxima | [fig-2-10_poisson.R](chapters/ch02-single-change/fig-2-10_poisson.R) | [fig-2-10_poisson.pdf](output/figures/fig-2-10_poisson.pdf) |
| result-2-23 | Power of the Poisson likelihood-ratio test (47.8%) | [fig-2-10_poisson.R](chapters/ch02-single-change/fig-2-10_poisson.R) | [result-2-23_poisson-power.csv](output/results/result-2-23_poisson-power.csv) |
| result-2-24 | Power of the transformed-Gaussian test (29.5%) | [fig-2-10_poisson.R](chapters/ch02-single-change/fig-2-10_poisson.R) | [result-2-23_poisson-power.csv](output/results/result-2-23_poisson-power.csv) |
| Figure 2.11 | Null quantiles and fitted locations for a joint change in mean and variance | [fig-2-11_mean-variance.R](chapters/ch02-single-change/fig-2-11_mean-variance.R) | [fig-2-11_mean-variance.pdf](output/figures/fig-2-11_mean-variance.pdf) |
| result-2-25 | Proportion selecting a segment of length two (49.4%) | [fig-2-11_mean-variance.R](chapters/ch02-single-change/fig-2-11_mean-variance.R) | [result-2-25_minimum-length-proportion.csv](output/results/result-2-25_minimum-length-proportion.csv) |
| result-2-26 | Critical value with minimum segment length two (16.5) | [fig-2-11_mean-variance.R](chapters/ch02-single-change/fig-2-11_mean-variance.R) | [result-2-26_minimum-length-thresholds.csv](output/results/result-2-26_minimum-length-thresholds.csv) |
| result-2-27 | Critical value with minimum segment length ten (13.7) | [fig-2-11_mean-variance.R](chapters/ch02-single-change/fig-2-11_mean-variance.R) | [result-2-26_minimum-length-thresholds.csv](output/results/result-2-26_minimum-length-thresholds.csv) |
| Figure 2.12 | Likelihood profiles for changes in mean and slope on the same noise | [fig-2-12_slope-contrast.R](chapters/ch02-single-change/fig-2-12_slope-contrast.R) | [fig-2-12_slope-contrast.pdf](output/figures/fig-2-12_slope-contrast.pdf) |
| Figure 2.13 | Noisy slope changes and fitted contrasts for one and two knots | [fig-2-13_slope-localisation.R](chapters/ch02-single-change/fig-2-13_slope-localisation.R) | [fig-2-13_slope-localisation.pdf](output/figures/fig-2-13_slope-localisation.pdf) |
| result-2-28 | Maximising split for the mean with two slope changes (500) | [fig-2-13_slope-localisation.R](chapters/ch02-single-change/fig-2-13_slope-localisation.R) | [result-2-28_noiseless-slope.csv](output/results/result-2-28_noiseless-slope.csv) |
| Figure 2.14 | Detection power and location error for changes in AR(1) noise | [fig-2-14_ar-power.R](chapters/ch02-single-change/fig-2-14_ar-power.R) | [fig-2-14_ar-power.pdf](output/figures/fig-2-14_ar-power.pdf) |
| result-2-29 | Correlation above which the two tests diverge appreciably (around 0.7) | [fig-2-14_ar-power.R](chapters/ch02-single-change/fig-2-14_ar-power.R) | [result-2-29_ar-crossover.csv](output/results/result-2-29_ar-crossover.csv) |

</details>

<details><summary>Chapter 3. The Multiple Change-in-Gaussian-Mean Problem</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 3.1 | Step-function basis on 250 observations | [fig-3-01_basis-vectors.R](chapters/ch03-multiple-gaussian-mean/fig-3-01_basis-vectors.R) | [fig-3-01_basis-vectors.pdf](output/figures/fig-3-01_basis-vectors.pdf) |
| Figure 3.2 | Step-basis expansion of a signal with two changes | [fig-3-02_basis-expansion.R](chapters/ch03-multiple-gaussian-mean/fig-3-02_basis-expansion.R) | [fig-3-02_basis-expansion.pdf](output/figures/fig-3-02_basis-expansion.pdf) |
| data-blocks | Donoho–Johnstone blocks benchmark mean | [blocks.R](data-raw/blocks.R) | [blocks.csv](data/blocks.csv) |
| Figure 3.3 | Least-squares fit to blocks and localisation errors over six sample sizes | [fig-3-03_blocks-least-squares.R](chapters/ch03-multiple-gaussian-mean/fig-3-03_blocks-least-squares.R) | [fig-3-03_blocks-least-squares.pdf](output/figures/fig-3-03_blocks-least-squares.pdf) |
| listing-3-01 | Extract the fixed-count least-squares segmentation | [listing-3-01_blocks-fit.R](chapters/ch03-multiple-gaussian-mean/listing-3-01_blocks-fit.R) | Console |
| result-3-01 | Reported sample size at which the cited multiscale penalty tends to outperform SIC (10000 or more) | Literature | Published source |
| Figure 3.4 | Successive intersections and optimal segmentations along the CROPS penalty path | [fig-3-04_crops.R](chapters/ch03-multiple-gaussian-mean/fig-3-04_crops.R) | [fig-3-04_crops.pdf](output/figures/fig-3-04_crops.pdf) |
| result-3-02 | Optimal count at penalty 5 (4 changes) | [fig-3-04_crops.R](chapters/ch03-multiple-gaussian-mean/fig-3-04_crops.R) | [result-3-02_crops-endpoints.csv](output/results/result-3-02_crops-endpoints.csv) |
| result-3-03 | Optimal count at penalty 25 (0 changes) | [fig-3-04_crops.R](chapters/ch03-multiple-gaussian-mean/fig-3-04_crops.R) | [result-3-02_crops-endpoints.csv](output/results/result-3-02_crops-endpoints.csv) |
| result-3-04 | Optimal count at the first CROPS intersection (2 changes) | [fig-3-04_crops.R](chapters/ch03-multiple-gaussian-mean/fig-3-04_crops.R) | [result-3-02_crops-endpoints.csv](output/results/result-3-02_crops-endpoints.csv) |
| Figure 3.5 | Example signal and conditional costs in optimal partitioning | [fig-3-05_pruning.R](chapters/ch03-multiple-gaussian-mean/fig-3-05_pruning.R) | [fig-3-05_pruning.pdf](output/figures/fig-3-05_pruning.pdf) |
| Figure 3.6 | Whole-interval CUSUMs on two signals | [fig-3-06_binary-segmentation.R](chapters/ch03-multiple-gaussian-mean/fig-3-06_binary-segmentation.R) | [fig-3-06_binary-segmentation.pdf](output/figures/fig-3-06_binary-segmentation.pdf) |
| result-3-05 | Global CUSUM peak on the first signal (100) | [fig-3-06_binary-segmentation.R](chapters/ch03-multiple-gaussian-mean/fig-3-06_binary-segmentation.R) | [result-3-05_cusum-global.csv](output/results/result-3-05_cusum-global.csv) |
| result-3-06 | Global CUSUM peak on the second signal (about 30) | [fig-3-06_binary-segmentation.R](chapters/ch03-multiple-gaussian-mean/fig-3-06_binary-segmentation.R) | [result-3-06_cusum-missed.csv](output/results/result-3-06_cusum-missed.csv) |
| result-3-07 | Middle break revealed by the restricted scan near 100 | [fig-3-07_restricted-cusum.R](chapters/ch03-multiple-gaussian-mean/fig-3-07_restricted-cusum.R) | [result-3-07_localised-cusum.csv](output/results/result-3-07_localised-cusum.csv) |
| Figure 3.7 | Full and restricted CUSUMs on a signal with nearby changes | [fig-3-07_restricted-cusum.R](chapters/ch03-multiple-gaussian-mean/fig-3-07_restricted-cusum.R) | [fig-3-07_restricted-cusum.pdf](output/figures/fig-3-07_restricted-cusum.pdf) |
| Figure 3.8 | Random WBS intervals that identify each of two changes | [fig-3-08_wbs-intervals.R](chapters/ch03-multiple-gaussian-mean/fig-3-08_wbs-intervals.R) | [fig-3-08_wbs-intervals.pdf](output/figures/fig-3-08_wbs-intervals.pdf) |
| result-3-08 | Changes selected before no interval remains above the cutoff (2) | [fig-3-08_wbs-intervals.R](chapters/ch03-multiple-gaussian-mean/fig-3-08_wbs-intervals.R) | [result-3-08_wbs-count.csv](output/results/result-3-08_wbs-count.csv) |
| result-3-09 | Published empirical assessment of threshold constants 2 and 3.38 | [result-3-09_wbs-calibrations.R](chapters/ch03-multiple-gaussian-mean/result-3-09_wbs-calibrations.R) | [result-3-09_wbs-calibrations.csv](output/results/result-3-09_wbs-calibrations.csv) |
| result-3-10 | Interval reduction for 100 WBS2 draws relative to 10000 WBS draws (100-fold) | [result-3-10_wbs-budget.R](chapters/ch03-multiple-gaussian-mean/result-3-10_wbs-budget.R) | [result-3-10_wbs-budget.csv](output/results/result-3-10_wbs-budget.csv) |
| result-3-11 | Interval reduction for 1000 WBS2 draws relative to 10000 WBS draws (10-fold) | [result-3-10_wbs-budget.R](chapters/ch03-multiple-gaussian-mean/result-3-10_wbs-budget.R) | [result-3-10_wbs-budget.csv](output/results/result-3-10_wbs-budget.csv) |
| result-3-12 | Recorded merge counts and final split in the worked bottom-up example (2, then 1, final split 4) | [result-3-12_tguh-example.R](chapters/ch03-multiple-gaussian-mean/result-3-12_tguh-example.R) | [result-3-12_tguh-example.csv](output/results/result-3-12_tguh-example.csv) |
| Figure 3.9 | Simulated signals with one or two changes and corresponding MOSUM scans | [fig-3-09_mosum-statistic.R](chapters/ch03-multiple-gaussian-mean/fig-3-09_mosum-statistic.R) | [fig-3-09_mosum-statistic.pdf](output/figures/fig-3-09_mosum-statistic.pdf) |
| result-3-13 | Position of the noiseless MOSUM peak for the single-break example (200) | [fig-3-09_mosum-statistic.R](chapters/ch03-multiple-gaussian-mean/fig-3-09_mosum-statistic.R) | [result-3-13_mosum-single.csv](output/results/result-3-13_mosum-single.csv) |
| result-3-14 | Estimated split approximately midway between the two nearby true changes | [fig-3-09_mosum-statistic.R](chapters/ch03-multiple-gaussian-mean/fig-3-09_mosum-statistic.R) | [result-3-14_merged-location.csv](output/results/result-3-14_merged-location.csv) |
| result-3-15 | MOSUM joins two nearby changes into a single detected region | [fig-3-09_mosum-statistic.R](chapters/ch03-multiple-gaussian-mean/fig-3-09_mosum-statistic.R) | [result-3-15_mosum-two.csv](output/results/result-3-15_mosum-two.csv) |
| Figure 3.10 | MOSUM bandwidths for two spacings of successive changes | [fig-3-10_mosum-spacing.R](chapters/ch03-multiple-gaussian-mean/fig-3-10_mosum-spacing.R) | [fig-3-10_mosum-spacing.pdf](output/figures/fig-3-10_mosum-spacing.pdf) |
| Figure 3.11 | Bandwidth effects with isolated and closely spaced changes | [fig-3-11_mosum-scale.R](chapters/ch03-multiple-gaussian-mean/fig-3-11_mosum-scale.R) | [fig-3-11_mosum-scale.pdf](output/figures/fig-3-11_mosum-scale.pdf) |
| Figure 3.12 | Absolute MOSUM and its threshold for a short bandwidth | [fig-3-12_mosum-threshold.R](chapters/ch03-multiple-gaussian-mean/fig-3-12_mosum-threshold.R) | [fig-3-12_mosum-threshold.pdf](output/figures/fig-3-12_mosum-threshold.pdf) |
| result-3-16 | Peak locations in the bandwidth-ten scan (81, 93 and 120) | [fig-3-12_mosum-threshold.R](chapters/ch03-multiple-gaussian-mean/fig-3-12_mosum-threshold.R) | [result-3-16_mosum-peaks.csv](output/results/result-3-16_mosum-peaks.csv) |
| result-3-17 | Largest contrast on the left isolation interval at 81 | [fig-3-13_isolate-detect.R](chapters/ch03-multiple-gaussian-mean/fig-3-13_isolate-detect.R) | [result-3-17_isolate-location.csv](output/results/result-3-17_isolate-location.csv) |
| Figure 3.13 | Whole and restricted CUSUM contrasts near the first change of the isolation example | [fig-3-13_isolate-detect.R](chapters/ch03-multiple-gaussian-mean/fig-3-13_isolate-detect.R) | [fig-3-13_isolate-detect.pdf](output/figures/fig-3-13_isolate-detect.pdf) |
| Figure 3.14 | Single-step and staircase fits around a change under identical L1 penalties | [fig-3-14_l1-selection.R](chapters/ch03-multiple-gaussian-mean/fig-3-14_l1-selection.R) | [fig-3-14_l1-selection.pdf](output/figures/fig-3-14_l1-selection.pdf) |
| Figure 3.15 | Gaussian and Laplace noise, with fitted means under alternative variance estimates | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [fig-3-15_variance-estimates.pdf](output/figures/fig-3-15_variance-estimates.pdf) |
| result-3-18 | Estimated variance on the Gaussian sample (0.94) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-18_mad-gaussian.csv](output/results/result-3-18_mad-gaussian.csv) |
| result-3-19 | Difference-based MAD variance in the Laplace sample (0.64) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-19_mad-laplace.csv](output/results/result-3-19_mad-laplace.csv) |
| result-3-20 | Median-residual variance in the Laplace sample (1.14) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-19_mad-laplace.csv](output/results/result-3-19_mad-laplace.csv) |
| result-3-21 | Rounded normal-consistency constant for MAD (1.483) | [result-3-21_normal-mad.R](chapters/ch03-multiple-gaussian-mean/result-3-21_normal-mad.R) | [result-3-21_normal-mad.csv](output/results/result-3-21_normal-mad.csv) |
| result-3-22 | Correct fitted count using the known Laplace variance in the illustrated sample (2) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-22_laplace-realisation.csv](output/results/result-3-22_laplace-realisation.csv) |
| result-3-23 | Correct two-change fits with MAD on Gaussian draws (93 of 100) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-23_variance-detection.csv](output/results/result-3-23_variance-detection.csv) |
| result-3-24 | Correct two-change fits with MAD on Laplace draws (29 of 100) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-23_variance-detection.csv](output/results/result-3-23_variance-detection.csv) |
| result-3-25 | Correct count under oracle Laplace variance (63 of 100) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-25_oracle-detection.csv](output/results/result-3-25_oracle-detection.csv) |
| result-3-26 | Average detections in Laplace draws using MAD (close to 5) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-26_mean-count.csv](output/results/result-3-26_mean-count.csv) |
| result-3-27 | Average detections in Laplace draws using the oracle scale (just under 3) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-26_mean-count.csv](output/results/result-3-26_mean-count.csv) |
| result-3-28 | Simulations with identical oracle and moving-median segmentations (84 of 100) | [fig-3-15_variance-estimates.R](chapters/ch03-multiple-gaussian-mean/fig-3-15_variance-estimates.R) | [result-3-28_residual-variance.csv](output/results/result-3-28_residual-variance.csv) |
| listing-3-02 | Generate the easy and difficult multiscale examples | [listing-3-02_multiscale.R](chapters/ch03-multiple-gaussian-mean/listing-3-02_multiscale.R) | Console |
| data-multiscale | Multiscale benchmark mean with easy and difficult noisy examples | [multiscale.R](data-raw/multiscale.R) | [multiscale.csv](data/multiscale.csv) |
| Figure 3.16 | WBS2 log contrasts and fitted changes for two multiscale signals | [fig-3-16_sdll-multiscale.R](chapters/ch03-multiple-gaussian-mean/fig-3-16_sdll-multiscale.R) | [fig-3-16_sdll-multiscale.pdf](output/figures/fig-3-16_sdll-multiscale.pdf) |
| Figure 3.17 | WBS2 log contrasts for two noise levels on an alternating mean | [fig-3-17_sdll-teeth.R](chapters/ch03-multiple-gaussian-mean/fig-3-17_sdll-teeth.R) | [fig-3-17_sdll-teeth.pdf](output/figures/fig-3-17_sdll-teeth.pdf) |
| result-3-29 | SDLL changes on the easy multiscale signal (2) | [fig-3-16_sdll-multiscale.R](chapters/ch03-multiple-gaussian-mean/fig-3-16_sdll-multiscale.R) | [result-3-29_multiscale-counts.csv](output/results/result-3-29_multiscale-counts.csv) |
| result-3-30 | SDLL misses the smaller multiscale change on the difficult signal (1 missed) | [fig-3-16_sdll-multiscale.R](chapters/ch03-multiple-gaussian-mean/fig-3-16_sdll-multiscale.R) | [result-3-29_multiscale-counts.csv](output/results/result-3-29_multiscale-counts.csv) |
| result-3-31 | SDLL changes at the smaller teeth noise level (9) | [fig-3-17_sdll-teeth.R](chapters/ch03-multiple-gaussian-mean/fig-3-17_sdll-teeth.R) | [result-3-31_teeth-counts.csv](output/results/result-3-31_teeth-counts.csv) |
| result-3-32 | Changes missed by SDLL at the larger teeth noise level (2) | [fig-3-17_sdll-teeth.R](chapters/ch03-multiple-gaussian-mean/fig-3-17_sdll-teeth.R) | [result-3-31_teeth-counts.csv](output/results/result-3-31_teeth-counts.csv) |
| Figure 3.18 | Well-log observations after residual-based cleaning | [fig-3-18_cleaned-well-log.R](chapters/ch03-multiple-gaussian-mean/fig-3-18_cleaned-well-log.R) | [fig-3-18_cleaned-well-log.pdf](output/figures/fig-3-18_cleaned-well-log.pdf) |
| data-well-log-clean | Borehole series after moving-median residual filtering | [well-log.R](data-raw/well-log.R) | [well_log_clean.csv](data/well_log_clean.csv) |
| listing-3-03 | Fit PELT with a noise-scaled manual penalty | [listing-3-03_pelt.R](chapters/ch03-multiple-gaussian-mean/listing-3-03_pelt.R) | Console |
| listing-3-04 | Fit PELT over a range of penalties | [listing-3-04_crops.R](chapters/ch03-multiple-gaussian-mean/listing-3-04_crops.R) | Console |
| listing-3-05 | Fit MOSUM with a logarithmic bandwidth | [listing-3-05_mosum-short.R](chapters/ch03-multiple-gaussian-mean/listing-3-05_mosum-short.R) | Console |
| listing-3-06 | Fit MOSUM with a power-law bandwidth | [listing-3-06_mosum-long.R](chapters/ch03-multiple-gaussian-mean/listing-3-06_mosum-long.R) | Console |
| listing-3-07 | Extract a WBS solution path | [listing-3-07_wbs.R](chapters/ch03-multiple-gaussian-mean/listing-3-07_wbs.R) | Console |
| listing-3-08 | Extract a WBS2 solution path | [listing-3-08_wbs2.R](chapters/ch03-multiple-gaussian-mean/listing-3-08_wbs2.R) | Console |
| listing-3-09 | Extract a NOT solution path | [listing-3-09_not.R](chapters/ch03-multiple-gaussian-mean/listing-3-09_not.R) | Console |
| listing-3-10 | Extract a TGUH solution path | [listing-3-10_tguh.R](chapters/ch03-multiple-gaussian-mean/listing-3-10_tguh.R) | Console |
| listing-3-11 | Apply information-criterion model selection | [listing-3-11_information-criterion.R](chapters/ch03-multiple-gaussian-mean/listing-3-11_information-criterion.R) | Console |
| listing-3-12 | Threshold a TGUH solution path | [listing-3-12_threshold.R](chapters/ch03-multiple-gaussian-mean/listing-3-12_threshold.R) | Console |
| listing-3-13 | Apply SDLL to a WBS2 solution path | [listing-3-13_sdll.R](chapters/ch03-multiple-gaussian-mean/listing-3-13_sdll.R) | Console |
| data-teeth | Alternating teeth benchmark used at several signal lengths | [teeth.R](data-raw/teeth.R) | [teeth.csv](data/teeth.csv) |
| listing-3-14 | Generate the frequent-change timing example | [listing-3-14_teeth-timing.R](chapters/ch03-multiple-gaussian-mean/listing-3-14_teeth-timing.R) | Console |
| Table 3.1 | Table 3.1. Mean elapsed milliseconds for eleven methods or selection steps on three signals | [result-3-33_package-timings.R](chapters/ch03-multiple-gaussian-mean/result-3-33_package-timings.R) | [result-3-33_package-timings.csv](output/results/result-3-33_package-timings.csv) |
| listing-3-15 | Run the breakfast comparison | [listing-3-15_breakfast.R](chapters/ch03-multiple-gaussian-mean/listing-3-15_breakfast.R) | Console |
| listing-3-16 | Standardise noise before a default PELT fit | [listing-3-16_pelt-wrapper.R](chapters/ch03-multiple-gaussian-mean/listing-3-16_pelt-wrapper.R) | Console |
| Figure 3.19 | Constrained least-squares segmentation with minimum segment length 200 | [fig-3-19_well-log-minimum-length.R](chapters/ch03-multiple-gaussian-mean/fig-3-19_well-log-minimum-length.R) | [fig-3-19_well-log-minimum-length.pdf](output/figures/fig-3-19_well-log-minimum-length.pdf) |
| listing-3-17 | Fit with a minimum segment length of 200 | [listing-3-17_minimum-length.R](chapters/ch03-multiple-gaussian-mean/listing-3-17_minimum-length.R) | Console |
| listing-3-18 | Inspect ten leading WBS locations | [listing-3-18_wbs-top-ten.R](chapters/ch03-multiple-gaussian-mean/listing-3-18_wbs-top-ten.R) | Console |
| result-3-34 | Ten leading sorted WBS locations from the printed console transcript | [listing-3-18_wbs-top-ten.R](chapters/ch03-multiple-gaussian-mean/listing-3-18_wbs-top-ten.R) | [result-3-34_wbs-top-ten.csv](output/results/result-3-34_wbs-top-ten.csv) |
| listing-3-19 | Inspect ten fixed-count least-squares locations | [listing-3-19_segment-neighbourhood.R](chapters/ch03-multiple-gaussian-mean/listing-3-19_segment-neighbourhood.R) | Console |
| result-3-35 | Ten fixed-count optimal locations from the printed transcript, differing from WBS at 2547 versus 2548 | [listing-3-19_segment-neighbourhood.R](chapters/ch03-multiple-gaussian-mean/listing-3-19_segment-neighbourhood.R) | [result-3-35_optimal-top-ten.csv](output/results/result-3-35_optimal-top-ten.csv) |
| listing-3-20 | Count spurious WBS2 detections over null realisations | [listing-3-20_spurious-count.R](chapters/ch03-multiple-gaussian-mean/listing-3-20_spurious-count.R) | Console |
| result-3-36 | Null runs yielding a nonempty SDLL fit (9 of 100) | [listing-3-20_spurious-count.R](chapters/ch03-multiple-gaussian-mean/listing-3-20_spurious-count.R) | [result-3-36_spurious-detections.csv](output/results/result-3-36_spurious-detections.csv) |
| listing-3-21 | Apply threshold selection to the TGUH solution path | [listing-3-21_threshold-arguments.R](chapters/ch03-multiple-gaussian-mean/listing-3-21_threshold-arguments.R) | Console |
| listing-3-22 | Set a PELT penalty using the estimated noise scale | [listing-3-22_manual-variance.R](chapters/ch03-multiple-gaussian-mean/listing-3-22_manual-variance.R) | Console |
| listing-3-23 | Standardise observations before PELT | [listing-3-23_rescale-data.R](chapters/ch03-multiple-gaussian-mean/listing-3-23_rescale-data.R) | Console |
| result-3-37 | Deterministic WBS count (28) | [fig-3-20_well-log-wbs-frequencies.R](chapters/ch03-multiple-gaussian-mean/fig-3-20_well-log-wbs-frequencies.R) | [result-3-37_wbs-frequency.csv](output/results/result-3-37_wbs-frequency.csv) |
| result-3-38 | Average random WBS count (28.4) | [fig-3-20_well-log-wbs-frequencies.R](chapters/ch03-multiple-gaussian-mean/fig-3-20_well-log-wbs-frequencies.R) | [result-3-37_wbs-frequency.csv](output/results/result-3-37_wbs-frequency.csv) |
| Figure 3.20 | Detection frequencies under random WBS with deterministic WBS locations | [fig-3-20_well-log-wbs-frequencies.R](chapters/ch03-multiple-gaussian-mean/fig-3-20_well-log-wbs-frequencies.R) | [fig-3-20_well-log-wbs-frequencies.pdf](output/figures/fig-3-20_well-log-wbs-frequencies.pdf) |
| listing-3-24 | Extract the matrix of CROPS segmentations | [listing-3-24_crops-matrix.R](chapters/ch03-multiple-gaussian-mean/listing-3-24_crops-matrix.R) | Console |
| result-3-39 | Distinct optimal segmentations along the CROPS path (21) | [listing-3-24_crops-matrix.R](chapters/ch03-multiple-gaussian-mean/listing-3-24_crops-matrix.R) | [result-3-39_crops-segmentations.csv](output/results/result-3-39_crops-segmentations.csv) |
| result-3-40 | Printed excerpt of the first four change locations at the displayed penalties | [listing-3-24_crops-matrix.R](chapters/ch03-multiple-gaussian-mean/listing-3-24_crops-matrix.R) | [result-3-39_crops-segmentations.csv](output/results/result-3-39_crops-segmentations.csv) |
| result-3-41 | CROPS path transitions for location 555 at rows 10, 13, 16, 17 and 18 | [listing-3-24_crops-matrix.R](chapters/ch03-multiple-gaussian-mean/listing-3-24_crops-matrix.R) | [result-3-41_crops-membership.csv](output/results/result-3-41_crops-membership.csv) |
| Figure 3.21 | Well-log detail around candidate location 555 | [fig-3-21_well-log-555.R](chapters/ch03-multiple-gaussian-mean/fig-3-21_well-log-555.R) | [fig-3-21_well-log-555.pdf](output/figures/fig-3-21_well-log-555.pdf) |
| listing-3-25 | Find three locations in the ordered WBS path | [listing-3-25_wbs-ranks.R](chapters/ch03-multiple-gaussian-mean/listing-3-25_wbs-ranks.R) | Console |
| result-3-42 | WBS ranks of locations 424, 693 and 555 (13, 17 and 43) | [listing-3-25_wbs-ranks.R](chapters/ch03-multiple-gaussian-mean/listing-3-25_wbs-ranks.R) | [result-3-42_wbs-order.csv](output/results/result-3-42_wbs-order.csv) |
| listing-3-26 | Compare sSIC and SDLL on the teeth signal | [listing-3-26_teeth-selection.R](chapters/ch03-multiple-gaussian-mean/listing-3-26_teeth-selection.R) | Console |
| result-3-43 | Teeth example sSIC selection (0 changes) | [listing-3-26_teeth-selection.R](chapters/ch03-multiple-gaussian-mean/listing-3-26_teeth-selection.R) | [result-3-43_teeth-models.csv](output/results/result-3-43_teeth-models.csv) |
| result-3-44 | Teeth example SDLL selection and the printed vector of locations (19 changes) | [listing-3-26_teeth-selection.R](chapters/ch03-multiple-gaussian-mean/listing-3-26_teeth-selection.R) | [result-3-43_teeth-models.csv](output/results/result-3-43_teeth-models.csv) |
| Figure 3.22 | Noisy alternating mean used in the model-selection example | [fig-3-22_teeth.R](chapters/ch03-multiple-gaussian-mean/fig-3-22_teeth.R) | [fig-3-22_teeth.pdf](output/figures/fig-3-22_teeth.pdf) |
| listing-3-27 | Compute moving-median residuals for the raw well log | [listing-3-27_well-log-residuals.R](chapters/ch03-multiple-gaussian-mean/listing-3-27_well-log-residuals.R) | Console |
| result-3-45 | Lag-one autocorrelation of the cleaned well-log residuals (about 0.14) | [fig-3-23_well-log-diagnostics.R](chapters/ch03-multiple-gaussian-mean/fig-3-23_well-log-diagnostics.R) | [result-3-45_serial-correlation.csv](output/results/result-3-45_serial-correlation.csv) |
| Figure 3.23 | Moving median, residual diagnostics and serial dependence of borehole data | [fig-3-23_well-log-diagnostics.R](chapters/ch03-multiple-gaussian-mean/fig-3-23_well-log-diagnostics.R) | [fig-3-23_well-log-diagnostics.pdf](output/figures/fig-3-23_well-log-diagnostics.pdf) |
| listing-3-28 | Filter large well-log residuals | [listing-3-28_well-log-clean.R](chapters/ch03-multiple-gaussian-mean/listing-3-28_well-log-clean.R) | Console |
| listing-3-29 | Estimate the noise scale using first differences | [listing-3-29_well-log-mad.R](chapters/ch03-multiple-gaussian-mean/listing-3-29_well-log-mad.R) | Console |
| result-3-46 | Well-log noise standard deviation estimated by first differences (about 2100) | [listing-3-29_well-log-mad.R](chapters/ch03-multiple-gaussian-mean/listing-3-29_well-log-mad.R) | [result-3-46_well-log-mad.csv](output/results/result-3-46_well-log-mad.csv) |
| listing-3-30 | Estimate the noise scale from cleaned residuals | [listing-3-30_well-log-rms.R](chapters/ch03-multiple-gaussian-mean/listing-3-30_well-log-rms.R) | Console |
| result-3-47 | Well-log residual RMS noise estimate (about 2400) | [listing-3-30_well-log-rms.R](chapters/ch03-multiple-gaussian-mean/listing-3-30_well-log-rms.R) | [result-3-47_well-log-rms.csv](output/results/result-3-47_well-log-rms.csv) |
| listing-3-31 | Run PELT on the cleaned well log | [listing-3-31_well-log-pelt.R](chapters/ch03-multiple-gaussian-mean/listing-3-31_well-log-pelt.R) | Console |
| result-3-48 | Number of well-log changes found by PELT (32) | [fig-3-24_well-log-pelt.R](chapters/ch03-multiple-gaussian-mean/fig-3-24_well-log-pelt.R) | [result-3-48_pelt-count.csv](output/results/result-3-48_pelt-count.csv) |
| Figure 3.24 | Penalised and fixed-count fits to the cleaned well log | [fig-3-24_well-log-pelt.R](chapters/ch03-multiple-gaussian-mean/fig-3-24_well-log-pelt.R) | [fig-3-24_well-log-pelt.pdf](output/figures/fig-3-24_well-log-pelt.pdf) |
| listing-3-32 | Fit a thirteen-change segment-neighbourhood model | [listing-3-32_well-log-fixed-count.R](chapters/ch03-multiple-gaussian-mean/listing-3-32_well-log-fixed-count.R) | Console |
| listing-3-33 | Run WBS and select the model by sSIC | [listing-3-33_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/listing-3-33_well-log-wbs.R) | Console |
| listing-3-34 | Inspect the WBS solution path | [listing-3-34_well-log-path.R](chapters/ch03-multiple-gaussian-mean/listing-3-34_well-log-path.R) | Console |
| result-3-49 | Well-log WBS count under sSIC (28) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-49_wbs-selection.csv](output/results/result-3-49_wbs-selection.csv) |
| result-3-50 | Well-log WBS count under thresholding (30) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-49_wbs-selection.csv](output/results/result-3-49_wbs-selection.csv) |
| result-3-51 | Well-log WBS count under SDLL (29) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-49_wbs-selection.csv](output/results/result-3-49_wbs-selection.csv) |
| Figure 3.25 | WBS interval budgets and comparison of thirteen-change fits | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [fig-3-25_well-log-wbs.pdf](output/figures/fig-3-25_well-log-wbs.pdf) |
| listing-3-35 | Increase the WBS interval budget | [listing-3-35_well-log-slow-wbs.R](chapters/ch03-multiple-gaussian-mean/listing-3-35_well-log-slow-wbs.R) | Console |
| result-3-52 | New detections with ten times as many WBS intervals (2) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-52_wbs-budget-effect.csv](output/results/result-3-52_wbs-budget-effect.csv) |
| result-3-53 | Previously detected locations shifted after increasing the interval budget (1) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-52_wbs-budget-effect.csv](output/results/result-3-52_wbs-budget-effect.csv) |
| result-3-54 | Differences between the two thirteen-change segmentations (2) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-54_fixed-count-differences.csv](output/results/result-3-54_fixed-count-differences.csv) |
| result-3-55 | Adjacent competing well-log locations (2547 and 2548) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-54_fixed-count-differences.csv](output/results/result-3-54_fixed-count-differences.csv) |
| result-3-56 | Gap between residual sums of squares (about 40 noise variances) | [fig-3-25_well-log-wbs.R](chapters/ch03-multiple-gaussian-mean/fig-3-25_well-log-wbs.R) | [result-3-56_residual-cost.csv](output/results/result-3-56_residual-cost.csv) |
| listing-3-36 | Detect well-log changes with MOSUM | [listing-3-36_well-log-mosum.R](chapters/ch03-multiple-gaussian-mean/listing-3-36_well-log-mosum.R) | Console |
| result-3-57 | Estimated spacings at bandwidth 200 (157 to 423) | [fig-3-26_well-log-mosum.R](chapters/ch03-multiple-gaussian-mean/fig-3-26_well-log-mosum.R) | [result-3-57_mosum-spacing.csv](output/results/result-3-57_mosum-spacing.csv) |
| result-3-58 | Poorly localised well-log changes at bandwidth 200 (1) | [fig-3-26_well-log-mosum.R](chapters/ch03-multiple-gaussian-mean/fig-3-26_well-log-mosum.R) | [result-3-57_mosum-spacing.csv](output/results/result-3-57_mosum-spacing.csv) |
| result-3-59 | Missed well-log changes at bandwidth 200 (2) | [fig-3-26_well-log-mosum.R](chapters/ch03-multiple-gaussian-mean/fig-3-26_well-log-mosum.R) | [result-3-57_mosum-spacing.csv](output/results/result-3-57_mosum-spacing.csv) |
| Figure 3.26 | Well-log detections at bandwidths 100 and 200 | [fig-3-26_well-log-mosum.R](chapters/ch03-multiple-gaussian-mean/fig-3-26_well-log-mosum.R) | [fig-3-26_well-log-mosum.pdf](output/figures/fig-3-26_well-log-mosum.pdf) |
| result-3-60 | Visual assessment of a missed change at bandwidth 100 | [fig-3-27_well-log-multiscale.R](chapters/ch03-multiple-gaussian-mean/fig-3-27_well-log-multiscale.R) | [result-3-60_mosum-missed.csv](output/results/result-3-60_mosum-missed.csv) |
| Figure 3.27 | Inflated MOSUM thresholds for one bandwidth and a bandwidth grid | [fig-3-27_well-log-multiscale.R](chapters/ch03-multiple-gaussian-mean/fig-3-27_well-log-multiscale.R) | [fig-3-27_well-log-multiscale.pdf](output/figures/fig-3-27_well-log-multiscale.pdf) |
| listing-3-37 | Inflate the PELT penalty for serial dependence | [listing-3-37_well-log-long-run.R](chapters/ch03-multiple-gaussian-mean/listing-3-37_well-log-long-run.R) | Console |
| Figure 3.28 | Well-log fit with a long-run variance penalty | [fig-3-28_well-log-inflated-penalty.R](chapters/ch03-multiple-gaussian-mean/fig-3-28_well-log-inflated-penalty.R) | [fig-3-28_well-log-inflated-penalty.pdf](output/figures/fig-3-28_well-log-inflated-penalty.pdf) |
| listing-3-38 | Compute the well-log penalty path with CROPS | [listing-3-38_well-log-crops.R](chapters/ch03-multiple-gaussian-mean/listing-3-38_well-log-crops.R) | Console |
| result-3-61 | Optimal-partitioning elbow in the well-log series (11 changes) | [fig-3-29_well-log-elbow.R](chapters/ch03-multiple-gaussian-mean/fig-3-29_well-log-elbow.R) | [result-3-61_elbow-count.csv](output/results/result-3-61_elbow-count.csv) |
| result-3-62 | WBS elbow in the well-log series (11 changes) | [fig-3-29_well-log-elbow.R](chapters/ch03-multiple-gaussian-mean/fig-3-29_well-log-elbow.R) | [result-3-61_elbow-count.csv](output/results/result-3-61_elbow-count.csv) |
| result-3-63 | Difference between these eleven-change fits (one location shifts by one observation) | [fig-3-29_well-log-elbow.R](chapters/ch03-multiple-gaussian-mean/fig-3-29_well-log-elbow.R) | [result-3-61_elbow-count.csv](output/results/result-3-61_elbow-count.csv) |
| Figure 3.29 | Residual sum of squares curves for optimal partitioning and WBS | [fig-3-29_well-log-elbow.R](chapters/ch03-multiple-gaussian-mean/fig-3-29_well-log-elbow.R) | [fig-3-29_well-log-elbow.pdf](output/figures/fig-3-29_well-log-elbow.pdf) |
| Figure 3.30 | Well-log fit chosen at the eleven-change elbow | [fig-3-29_well-log-elbow.R](chapters/ch03-multiple-gaussian-mean/fig-3-29_well-log-elbow.R) | [fig-3-30_well-log-eleven.pdf](output/figures/fig-3-30_well-log-eleven.pdf) |

</details>

<details><summary>Chapter 4. Other Parametric Multiple Change-Point Problems in Univariate Data</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 4.1 | Evolution of quadratic costs and functional pruning | [fig-4-01_fpop.R](chapters/ch04-univariate-parametric/fig-4-01_fpop.R) | [fig-4-01_fpop.pdf](output/figures/fig-4-01_fpop.pdf) |
| Figure 4.2 | PELT and FPOP run times with and without repeated changes | [fig-4-02_pelt-fpop-timings.R](chapters/ch04-univariate-parametric/fig-4-02_pelt-fpop-timings.R) | [fig-4-02_pelt-fpop-timings.pdf](output/figures/fig-4-02_pelt-fpop-timings.pdf) |
| Figure 4.3 | Positive-jump and minimum-jump restrictions on cost functions | [fig-4-03_constrained-costs.R](chapters/ch04-univariate-parametric/fig-4-03_constrained-costs.R) | [fig-4-03_constrained-costs.pdf](output/figures/fig-4-03_constrained-costs.pdf) |
| Figure 4.4 | Penalty allowing small smooth fluctuations and large jumps | [fig-4-04_hybrid-penalty.R](chapters/ch04-univariate-parametric/fig-4-04_hybrid-penalty.R) | [fig-4-04_hybrid-penalty.pdf](output/figures/fig-4-04_hybrid-penalty.pdf) |
| Figure 4.5 | DeCAFS fit to the cleaned well log | [fig-4-05_well-log-decafs.R](chapters/ch04-univariate-parametric/fig-4-05_well-log-decafs.R) | [fig-4-05_well-log-decafs.pdf](output/figures/fig-4-05_well-log-decafs.pdf) |
| listing-4-01 | Fit DeCAFS to cleaned borehole measurements | [listing-4-01_decafs.R](chapters/ch04-univariate-parametric/listing-4-01_decafs.R) | Console |
| Figure 4.6 | Squared-error and biweight fits to borehole measurements with outliers | [fig-4-06_well-log-robust.R](chapters/ch04-univariate-parametric/fig-4-06_well-log-robust.R) | [fig-4-06_well-log-robust.pdf](output/figures/fig-4-06_well-log-robust.pdf) |
| result-4-01 | Empirical penalty chosen for the raw well log (500 million) | [fig-4-06_well-log-robust.R](chapters/ch04-univariate-parametric/fig-4-06_well-log-robust.R) | [result-4-01_biweight-penalty.csv](output/results/result-4-01_biweight-penalty.csv) |
| listing-4-02 | Apply biweight loss to the raw well log | [listing-4-02_robseg.R](chapters/ch04-univariate-parametric/listing-4-02_robseg.R) | Console |
| listing-4-03 | Generate a noisy sawtooth mean | [listing-4-03_sawtooth.R](chapters/ch04-univariate-parametric/listing-4-03_sawtooth.R) | Console |
| listing-4-04 | Fit a first-order trend filter | [listing-4-04_trend-filter.R](chapters/ch04-univariate-parametric/listing-4-04_trend-filter.R) | Console |
| listing-4-05 | Fit CPOP at the BIC penalty | [listing-4-05_cpop.R](chapters/ch04-univariate-parametric/listing-4-05_cpop.R) | Console |
| listing-4-06 | Extract a fitted mean from CPOP | [listing-4-06_cpop-estimate.R](chapters/ch04-univariate-parametric/listing-4-06_cpop-estimate.R) | Console |
| listing-4-07 | Vary the slope-change penalty with CROPS | [listing-4-07_cpop-crops.R](chapters/ch04-univariate-parametric/listing-4-07_cpop-crops.R) | [listing-4-07_cpop-path.csv](output/results/listing-4-07_cpop-path.csv) |
| result-4-02 | Knots at smallest CPOP error for the sawtooth (11) | [fig-4-07_sawtooth.R](chapters/ch04-univariate-parametric/fig-4-07_sawtooth.R) | [result-4-02_sawtooth-model-size.csv](output/results/result-4-02_sawtooth-model-size.csv) |
| result-4-03 | Trend-filter knot count at smallest error relative to truth (27) | [fig-4-07_sawtooth.R](chapters/ch04-univariate-parametric/fig-4-07_sawtooth.R) | [result-4-02_sawtooth-model-size.csv](output/results/result-4-02_sawtooth-model-size.csv) |
| result-4-04 | Time for the single-penalty CPOP fit (1.47 seconds) | [fig-4-07_sawtooth.R](chapters/ch04-univariate-parametric/fig-4-07_sawtooth.R) | [result-4-04_sawtooth-timings.csv](output/results/result-4-04_sawtooth-timings.csv) |
| result-4-05 | Time for the trend-filter path (0.44 seconds) | [fig-4-07_sawtooth.R](chapters/ch04-univariate-parametric/fig-4-07_sawtooth.R) | [result-4-04_sawtooth-timings.csv](output/results/result-4-04_sawtooth-timings.csv) |
| Figure 4.7 | Trend filtering and penalised change-in-slope fits to a sawtooth signal, with errors | [fig-4-07_sawtooth.R](chapters/ch04-univariate-parametric/fig-4-07_sawtooth.R) | [fig-4-07_sawtooth.pdf](output/figures/fig-4-07_sawtooth.pdf) |
| result-4-06 | Knots in the most accurate piecewise-linear L0 sinusoid approximation (11) | [fig-4-08_sinusoid.R](chapters/ch04-univariate-parametric/fig-4-08_sinusoid.R) | [result-4-06_sinusoid-count.csv](output/results/result-4-06_sinusoid-count.csv) |
| Figure 4.8 | Piecewise-linear and quadratic fits to a sinusoid, with errors and model sizes | [fig-4-08_sinusoid.R](chapters/ch04-univariate-parametric/fig-4-08_sinusoid.R) | [fig-4-08_sinusoid.pdf](output/figures/fig-4-08_sinusoid.pdf) |
| data-calcium | Spikefinder training series 7, cell 13, downloaded on first use | [calcium.R](data-raw/calcium.R) | [Create calcium.csv locally](data/README.md#calcium-imaging) |
| result-4-07 | Change in VR distance for adding one correct spike or one isolated false spike (about minus or plus 1) | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-07_vr-unit.csv](output/results/result-4-07_vr-unit.csv) |
| result-4-08 | Reported scale of an external calcium imaging study (nearly 60,000 neurons) | Literature | Published source |
| data-population-imaging | Large population imaging study cited as a computational example | Literature | Published source |
| result-4-09 | Geometric decay and baseline taken from earlier fits (0.986 and 0) | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-09_calcium-decay.csv](output/results/result-4-09_calcium-decay.csv) |
| listing-4-08 | Fit a generalised lasso to the first ten seconds of fluorescence | [listing-4-08_calcium-l1.R](chapters/ch04-univariate-parametric/listing-4-08_calcium-l1.R) | Console |
| listing-4-09 | Compute the spike path with an unrestricted L0 fit | [listing-4-09_calcium-l0.R](chapters/ch04-univariate-parametric/listing-4-09_calcium-l0.R) | Console |
| Figure 4.9 | Fluorescence fits and inferred spikes under L1 and L0 penalties | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [fig-4-09_calcium-spikes.pdf](output/figures/fig-4-09_calcium-spikes.pdf) |
| result-4-10 | Reference spike count in the first 1000 measurements (13) and matched fitted counts | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-10_spike-count.csv](output/results/result-4-10_spike-count.csv) |
| result-4-11 | Illustrated L1 threshold of 0.26 and minimum grid distance of 7.44 at 0.29, 0.30 and 0.31 | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-11_spike-threshold.csv](output/results/result-4-11_spike-threshold.csv) |
| result-4-12 | Van Rossum distance for post-processed L1 spikes (8.58) | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-12_spike-distances.csv](output/results/result-4-12_spike-distances.csv) |
| result-4-13 | Van Rossum distance for L0 spikes (4.56) | [fig-4-09_calcium-spikes.R](chapters/ch04-univariate-parametric/fig-4-09_calcium-spikes.R) | [result-4-12_spike-distances.csv](output/results/result-4-12_spike-distances.csv) |
| listing-4-10 | Constrain inferred spikes to be positive | [listing-4-10_calcium-positive.R](chapters/ch04-univariate-parametric/listing-4-10_calcium-positive.R) | Console |
| Figure 4.10 | Fits and spikes with and without positive-jump constraints | [fig-4-10_calcium-positivity.R](chapters/ch04-univariate-parametric/fig-4-10_calcium-positivity.R) | [fig-4-10_calcium-positivity.pdf](output/figures/fig-4-10_calcium-positivity.pdf) |
| result-4-14 | Negative jumps in the unconstrained spike fit (2) | [fig-4-10_calcium-positivity.R](chapters/ch04-univariate-parametric/fig-4-10_calcium-positivity.R) | [result-4-14_negative-spikes.csv](output/results/result-4-14_negative-spikes.csv) |
| listing-4-11 | Build the gfpop graph and fit monotone decay | [listing-4-11_calcium-graph.R](chapters/ch04-univariate-parametric/listing-4-11_calcium-graph.R) | Console |
| result-4-15 | Selected monotone-graph penalty per spike (1.2) | [fig-4-11_calcium-decay.R](chapters/ch04-univariate-parametric/fig-4-11_calcium-decay.R) | [result-4-15_graph-penalty.csv](output/results/result-4-15_graph-penalty.csv) |
| result-4-16 | Time for the monotone calcium decay fit (0.005 seconds) | [fig-4-11_calcium-decay.R](chapters/ch04-univariate-parametric/fig-4-11_calcium-decay.R) | [result-4-16_decay-timings.csv](output/results/result-4-16_decay-timings.csv) |
| result-4-17 | Time for the geometric decay regularisation path (0.11 seconds) | [fig-4-11_calcium-decay.R](chapters/ch04-univariate-parametric/fig-4-11_calcium-decay.R) | [result-4-16_decay-timings.csv](output/results/result-4-16_decay-timings.csv) |
| result-4-18 | Recorded spikes in the held-out segment (108 in 107 bins) | [fig-4-12_calcium-test.R](chapters/ch04-univariate-parametric/fig-4-12_calcium-test.R) | [result-4-18_test-spikes.csv](output/results/result-4-18_test-spikes.csv) |
| result-4-19 | Held-out van Rossum distance under monotone decay (15.22) | [fig-4-12_calcium-test.R](chapters/ch04-univariate-parametric/fig-4-12_calcium-test.R) | [result-4-19_test-distances.csv](output/results/result-4-19_test-distances.csv) |
| result-4-20 | Held-out van Rossum distance under geometric decay (16.58) | [fig-4-12_calcium-test.R](chapters/ch04-univariate-parametric/fig-4-12_calcium-test.R) | [result-4-19_test-distances.csv](output/results/result-4-19_test-distances.csv) |
| Figure 4.11 | Fits under monotone and geometric fluorescence decay | [fig-4-11_calcium-decay.R](chapters/ch04-univariate-parametric/fig-4-11_calcium-decay.R) | [fig-4-11_calcium-decay.pdf](output/figures/fig-4-11_calcium-decay.pdf) |
| Figure 4.12 | Spike recovery on held-out data for two decay models | [fig-4-12_calcium-test.R](chapters/ch04-univariate-parametric/fig-4-12_calcium-test.R) | [fig-4-12_calcium-test.pdf](output/figures/fig-4-12_calcium-test.pdf) |
| result-4-21 | Fixed jump threshold for the geometric decay model (0.5) | [fig-4-12_calcium-test.R](chapters/ch04-univariate-parametric/fig-4-12_calcium-test.R) | [result-4-21_geometric-cutoff.csv](output/results/result-4-21_geometric-cutoff.csv) |
| Figure 4.13 | Signal, contrast functions and their inner products for changes in slope | [fig-4-13_not-contrasts.R](chapters/ch04-univariate-parametric/fig-4-13_not-contrasts.R) | [fig-4-13_not-contrasts.pdf](output/figures/fig-4-13_not-contrasts.pdf) |
| listing-4-12 | Simulate a continuous mean with four changes in slope | [listing-4-12_not-data.R](chapters/ch04-univariate-parametric/listing-4-12_not-data.R) | Console |
| listing-4-13 | Compute the NOT solution path | [listing-4-13_not-path.R](chapters/ch04-univariate-parametric/listing-4-13_not-path.R) | Console |
| listing-4-14 | Select changes in slope by sSIC | [listing-4-14_not-ssic.R](chapters/ch04-univariate-parametric/listing-4-14_not-ssic.R) | Console |
| Figure 4.14 | NOT segmentation of a simulated continuous piecewise-linear mean | [fig-4-14_not-fit.R](chapters/ch04-univariate-parametric/fig-4-14_not-fit.R) | [fig-4-14_not-fit.pdf](output/figures/fig-4-14_not-fit.pdf) |

</details>

<details><summary>Chapter 5. Nonparametric Change-Point Testing and Detection</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 5.1 | Data, transformed data and contrasts before and after exponentiation | [fig-5-01_rank-invariance.R](chapters/ch05-nonparametric/fig-5-01_rank-invariance.R) | [fig-5-01_rank-invariance.pdf](output/figures/fig-5-01_rank-invariance.pdf) |
| result-5-01 | Pooled order and signed membership sequence for the six-observation example | [result-5-01_pooled-ranks.R](chapters/ch05-nonparametric/result-5-01_pooled-ranks.R) | [result-5-01_pooled-ranks.csv](output/results/result-5-01_pooled-ranks.csv) |
| result-5-02 | Approximate peak of the 80th-percentile and Mann–Whitney scans (200) | [fig-5-02_quantile-changes.R](chapters/ch05-nonparametric/fig-5-02_quantile-changes.R) | [result-5-02_quantile-location.csv](output/results/result-5-02_quantile-location.csv) |
| Figure 5.2 | Signs at two quantiles and a Mann–Whitney scan for a common-median example | [fig-5-02_quantile-changes.R](chapters/ch05-nonparametric/fig-5-02_quantile-changes.R) | [fig-5-02_quantile-changes.pdf](output/figures/fig-5-02_quantile-changes.pdf) |
| Figure 5.3 | Three variance-change settings and their Mann–Whitney contrast profiles | [fig-5-03_mann-whitney.R](chapters/ch05-nonparametric/fig-5-03_mann-whitney.R) | [fig-5-03_mann-whitney.pdf](output/figures/fig-5-03_mann-whitney.pdf) |
| result-5-03 | Gaussian equal-centre pairwise ordering probability (one half in either direction) | [fig-5-03_mann-whitney.R](chapters/ch05-nonparametric/fig-5-03_mann-whitney.R) | [result-5-03_null-rank-prob.csv](output/results/result-5-03_null-rank-prob.csv) |
| listing-5-01 | Compute rank contrasts from pairwise comparisons | [listing-5-01_mann-whitney.R](chapters/ch05-nonparametric/listing-5-01_mann-whitney.R) | Console |
| listing-5-02 | Compute the Mann–Whitney contrasts from cumulative ranks | [listing-5-02_mann-whitney-fast.R](chapters/ch05-nonparametric/listing-5-02_mann-whitney-fast.R) | Console |
| listing-5-03 | Estimate a change using a summary of row contrasts | [listing-5-03_carlstein.R](chapters/ch05-nonparametric/listing-5-03_carlstein.R) | Console |
| listing-5-04 | Compute signed or absolute row CUSUMs | [listing-5-04_row-cusum.R](chapters/ch05-nonparametric/listing-5-04_row-cusum.R) | Console |
| Figure 5.4 | Signed and absolute row contrasts for level and variance changes | [fig-5-04_carlstein.R](chapters/ch05-nonparametric/fig-5-04_carlstein.R) | [fig-5-04_carlstein.pdf](output/figures/fig-5-04_carlstein.pdf) |
| result-5-04 | Opposite directions of row contrasts around the change at 200 | [fig-5-04_carlstein.R](chapters/ch05-nonparametric/fig-5-04_carlstein.R) | [result-5-04_variance-location.csv](output/results/result-5-04_variance-location.csv) |
| Figure 5.5 | Carlstein and Mann–Whitney criteria on constant and Gaussian inputs | [fig-5-05_rank-criteria.R](chapters/ch05-nonparametric/fig-5-05_rank-criteria.R) | [fig-5-05_rank-criteria.pdf](output/figures/fig-5-05_rank-criteria.pdf) |
| result-5-05 | Carlstein row-contrast sequence for ten identical observations (all zero) | [fig-5-05_rank-criteria.R](chapters/ch05-nonparametric/fig-5-05_rank-criteria.R) | [result-5-05_constant-ties.csv](output/results/result-5-05_constant-ties.csv) |

</details>

<details><summary>Chapter 6. Inference</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 6.1 | Null p-values after estimating the split by CUSUM | [fig-6-01_selected-p-values.R](chapters/ch06-inference/fig-6-01_selected-p-values.R) | [fig-6-01_selected-p-values.pdf](output/figures/fig-6-01_selected-p-values.pdf) |
| result-6-01 | Number of selected splits yielding a two-sample p-value (891) | [fig-6-01_selected-p-values.R](chapters/ch06-inference/fig-6-01_selected-p-values.R) | [result-6-01_valid-tests.csv](output/results/result-6-01_valid-tests.csv) |
| result-6-02 | Published simulated exceedance probabilities (about 4% to 12% through n=500) | Literature | Published source |
| result-6-03 | Reported coverage of nominal 95% sets at n=1500 (55%) | Literature | Published source |
| result-6-04 | Reported coverage of nominal 80% sets at n=1500 (84%) | Literature | Published source |
| data-teeth30 | Alternating mean with segment length 30 for the SMUCE examples | [teeth30.R](data-raw/teeth30.R) | [teeth30.csv](data/teeth30.csv) |
| listing-6-01 | Generate the alternating teeth30 mean | [listing-6-01_teeth30.R](chapters/ch06-inference/listing-6-01_teeth30.R) | Console |
| Figure 6.2 | Noisy alternating mean with thirty observations per tooth | [fig-6-02_teeth30.R](chapters/ch06-inference/fig-6-02_teeth30.R) | [fig-6-02_teeth30.pdf](output/figures/fig-6-02_teeth30.pdf) |
| result-6-05 | Observed coverage of nominal 95% SMUCE sets (0%) | [fig-6-03_smuce-counts.R](chapters/ch06-inference/fig-6-03_smuce-counts.R) | [result-6-05_smuce-coverage.csv](output/results/result-6-05_smuce-coverage.csv) |
| result-6-06 | Observed exact-count frequency at nominal 50% (26.5%, an upper bound for observed coverage) | [fig-6-03_smuce-counts.R](chapters/ch06-inference/fig-6-03_smuce-counts.R) | [result-6-05_smuce-coverage.csv](output/results/result-6-05_smuce-coverage.csv) |
| Figure 6.3 | SMUCE change counts at two nominal levels | [fig-6-03_smuce-counts.R](chapters/ch06-inference/fig-6-03_smuce-counts.R) | [fig-6-03_smuce-counts.pdf](output/figures/fig-6-03_smuce-counts.pdf) |
| result-6-07 | SMUCE intervals covering no true break (0 of 13) | [fig-6-04_smuce-intervals.R](chapters/ch06-inference/fig-6-04_smuce-intervals.R) | [result-6-07_spurious-intervals.csv](output/results/result-6-07_spurious-intervals.csv) |
| Figure 6.4 | SMUCE location intervals on the teeth30 signal | [fig-6-04_smuce-intervals.R](chapters/ch06-inference/fig-6-04_smuce-intervals.R) | [fig-6-04_smuce-intervals.pdf](output/figures/fig-6-04_smuce-intervals.pdf) |
| Figure 6.5 | Null p-value quantiles with data reuse and sample splitting | [fig-6-05_splitting.R](chapters/ch06-inference/fig-6-05_splitting.R) | [fig-6-05_splitting.pdf](output/figures/fig-6-05_splitting.pdf) |
| Figure 6.6 | Perturbed observations that preserve the orthogonal projection | [fig-6-06_conditioning.R](chapters/ch06-inference/fig-6-06_conditioning.R) | [fig-6-06_conditioning.pdf](output/figures/fig-6-06_conditioning.pdf) |
| result-6-08 | Fixed split used for perturbation (120) | [fig-6-06_conditioning.R](chapters/ch06-inference/fig-6-06_conditioning.R) | [result-6-08_conditional-split.csv](output/results/result-6-08_conditional-split.csv) |
| Figure 6.7 | Extremal datasets in a binary segmentation conditioning event | [fig-6-07_selective-data.R](chapters/ch06-inference/fig-6-07_selective-data.R) | [fig-6-07_selective-data.pdf](output/figures/fig-6-07_selective-data.pdf) |
| result-6-09 | Location selected for the conditional binary segmentation example (101) | [fig-6-07_selective-data.R](chapters/ch06-inference/fig-6-07_selective-data.R) | [result-6-09_selected-split.csv](output/results/result-6-09_selected-split.csv) |
| Figure 6.8 | Admissible contrast values for two conditioning events | [fig-6-08_selective-sets.R](chapters/ch06-inference/fig-6-08_selective-sets.R) | [fig-6-08_selective-sets.pdf](output/figures/fig-6-08_selective-sets.pdf) |
| result-6-10 | Additional disjoint contrast intervals under weaker conditioning (3) | [fig-6-08_selective-sets.R](chapters/ch06-inference/fig-6-08_selective-sets.R) | [result-6-10_additional-intervals.csv](output/results/result-6-10_additional-intervals.csv) |
| Figure 6.9 | Null and alternative p-value quantiles for selective tests | [fig-6-09_selective-power.R](chapters/ch06-inference/fig-6-09_selective-power.R) | [fig-6-09_selective-power.pdf](output/figures/fig-6-09_selective-power.pdf) |
| result-6-11 | Four selected changes and four post-selection p-values on 200 observations | [fig-6-10_mosum-psi-200.R](chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-11_selected-count.csv](output/results/result-6-11_selected-count.csv) |
| Figure 6.10 | Data and raw and adjusted p-values for 200 observations | [fig-6-10_mosum-psi-200.R](chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [fig-6-10_mosum-psi-200.pdf](output/figures/fig-6-10_mosum-psi-200.pdf) |
| result-6-12 | Selective detections with family-wise adjustment at n=200 (2) | [fig-6-10_mosum-psi-200.R](chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-12_adjusted-detections.csv](output/results/result-6-12_adjusted-detections.csv) |
| result-6-13 | MOSUM detections with family-wise adjustment at n=200 (2) | [fig-6-10_mosum-psi-200.R](chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-12_adjusted-detections.csv](output/results/result-6-12_adjusted-detections.csv) |
| Figure 6.11 | Data and adjusted p-values for 2,000 observations | [fig-6-11_mosum-psi-2000.R](chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [fig-6-11_mosum-psi-2000.pdf](output/figures/fig-6-11_mosum-psi-2000.pdf) |
| result-6-14 | Selective detections with family-wise adjustment at n=2000 (3) | [fig-6-11_mosum-psi-2000.R](chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [result-6-14_adjusted-long.csv](output/results/result-6-14_adjusted-long.csv) |
| result-6-15 | MOSUM detections with family-wise adjustment at n=2000 (2) | [fig-6-11_mosum-psi-2000.R](chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [result-6-14_adjusted-long.csv](output/results/result-6-14_adjusted-long.csv) |
| result-6-16 | Approximation used for the extreme-value constant in nsp (0.82) | [result-6-16_nsp-calibration.R](chapters/ch06-inference/result-6-16_nsp-calibration.R) | [result-6-16_nsp-calibration.csv](output/results/result-6-16_nsp-calibration.csv) |
| Figure 6.12 | NSP trend intervals in UK cases by report date | [fig-6-12_covid.R](chapters/ch06-inference/fig-6-12_covid.R) | [fig-6-12_covid.pdf](output/figures/fig-6-12_covid.pdf) |
| data-uk-covid-cases-by-report-date | Daily UK case counts by reporting date | [uk-covid-cases-by-report-date.R](data-raw/uk-covid-cases-by-report-date.R) | [uk_covid_cases_by_report_date.csv](data/uk_covid_cases_by_report_date.csv) |
| result-6-17 | NSP intervals on daily UK cases (7) | [fig-6-12_covid.R](chapters/ch06-inference/fig-6-12_covid.R) | [result-6-17_covid-intervals.csv](output/results/result-6-17_covid-intervals.csv) |
| result-6-18 | NSP intervals on difficult blocks without overlap (7) | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-18_blocks-no-overlap.csv](output/results/result-6-18_blocks-no-overlap.csv) |
| result-6-19 | True changes missed by those intervals (4) | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-18_blocks-no-overlap.csv](output/results/result-6-18_blocks-no-overlap.csv) |
| Figure 6.13 | NSP intervals on difficult blocks data with and without overlap | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [fig-6-13_nsp-overlap.pdf](output/figures/fig-6-13_nsp-overlap.pdf) |
| result-6-20 | NSP intervals on difficult blocks with overlap (9) | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](output/results/result-6-20_blocks-overlap.csv) |
| result-6-21 | True changes covered collectively by those intervals (8) | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](output/results/result-6-20_blocks-overlap.csv) |
| result-6-22 | Uncovered true locations with overlap (307, 901, 1597) | [fig-6-13_nsp-overlap.R](chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](output/results/result-6-20_blocks-overlap.csv) |
| result-6-23 | Number of two-stage NSP intervals on easy blocks (11, covering all changes) | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-23_two-stage-lengths.csv](output/results/result-6-23_two-stage-lengths.csv) |
| result-6-24 | Two-stage NSP width frequencies (nine of width 1, one of width 3, one of width 4) | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-23_two-stage-lengths.csv](output/results/result-6-23_two-stage-lengths.csv) |
| result-6-25 | Single-stage NSP width range (10 to 45) | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-25_one-stage-lengths.csv](output/results/result-6-25_one-stage-lengths.csv) |
| result-6-26 | Spacings of the initial NSP interval grid (45 and 46) | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-26_initial-grid.csv](output/results/result-6-26_initial-grid.csv) |
| result-6-27 | Width of the first one-stage interval (45) | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-26_initial-grid.csv](output/results/result-6-26_initial-grid.csv) |
| Figure 6.14 | Noisy blocks signal and interval lengths after one- and two-stage searches | [fig-6-14_nsp-two-stage.R](chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [fig-6-14_nsp-two-stage.pdf](output/figures/fig-6-14_nsp-two-stage.pdf) |

</details>

<details><summary>Chapter 7. Multi-Dimensional Gaussian Change-in-Mean</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 7.1 | Signal size for half power with maximum and sum CUSUM tests | [fig-7-01_sparse-dense.R](chapters/ch07-multivariate/fig-7-01_sparse-dense.R) | [fig-7-01_sparse-dense.pdf](output/figures/fig-7-01_sparse-dense.pdf) |
| Figure 7.2 | Mixture likelihood statistic and its approximation over CUSUM values | [fig-7-02_mixture-statistic.R](chapters/ch07-multivariate/fig-7-02_mixture-statistic.R) | [fig-7-02_mixture-statistic.pdf](output/figures/fig-7-02_mixture-statistic.pdf) |
| Figure 7.3 | Power of three aggregation rules by sparsity and homogeneous or heterogeneous shifts | [fig-7-03_threshold-power.R](chapters/ch07-multivariate/fig-7-03_threshold-power.R) | [fig-7-03_threshold-power.pdf](output/figures/fig-7-03_threshold-power.pdf) |
| Figure 7.4 | Required signal strength by dimension and number of changed components | [fig-7-04_mixture-power.R](chapters/ch07-multivariate/fig-7-04_mixture-power.R) | [fig-7-04_mixture-power.pdf](output/figures/fig-7-04_mixture-power.pdf) |
| Figure 7.5 | Null Inspect histograms by regularisation and sample splitting | [fig-7-05_inspect-null.R](chapters/ch07-multivariate/fig-7-05_inspect-null.R) | [fig-7-05_inspect-null.pdf](output/figures/fig-7-05_inspect-null.pdf) |
| Figure 7.6 | Signal size for half power across sparsity levels and tuning parameters | [fig-7-06_inspect-power.R](chapters/ch07-multivariate/fig-7-06_inspect-power.R) | [fig-7-06_inspect-power.pdf](output/figures/fig-7-06_inspect-power.pdf) |
| Figure 7.7 | Inspect locations under four noise models | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [fig-7-07_inspect-noise.pdf](output/figures/fig-7-07_inspect-noise.pdf) |
| result-7-01 | First two Inspect detections under four noise models, including only one near a true break under heavy tails | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-01_inspect-counts.csv](output/results/result-7-01_inspect-counts.csv) |
| result-7-02 | Scenarios with two well-localised changes among the three violations of independence or Gaussianity (1 of 3) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-02_noise-models.csv](output/results/result-7-02_noise-models.csv) |
| result-7-03 | Lag-two correlation implied by lag-one correlation 0.2 (0.04) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-03_ar-lags.csv](output/results/result-7-03_ar-lags.csv) |
| result-7-04 | Detections with known marginal variance and no Inspect normalisation (65) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-04_ar-count.csv](output/results/result-7-04_ar-count.csv) |
| result-7-05 | Long-run variance inflation for the AR example (1.5) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-05_ar-inflation.csv](output/results/result-7-05_ar-inflation.csv) |
| result-7-06 | Detected changes after long-run variance adjustment (60) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-06_adjusted-inspect.csv](output/results/result-7-06_adjusted-inspect.csv) |
| result-7-07 | Maximum number of true changes retained by a threshold eliminating false positives under heavy tails (1 of 2) | [fig-7-07_inspect-noise.R](chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-07_heavy-tail-clean.csv](output/results/result-7-07_heavy-tail-clean.csv) |
| result-7-08 | Inspect count after trimming at threshold 8.1 (20) | [result-7-08_trimmed-inspect.R](chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](output/results/result-7-08_trimmed-inspect.csv) |
| result-7-09 | Two true-neighbour contrasts with trimming (15.66 and 21.72) | [result-7-08_trimmed-inspect.R](chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](output/results/result-7-08_trimmed-inspect.csv) |
| result-7-10 | Range of false contrasts with trimming (8.26 to 11.04) | [result-7-08_trimmed-inspect.R](chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](output/results/result-7-08_trimmed-inspect.csv) |
| result-7-11 | Threshold interval separating the two groups under trimming (11.1 to 15.6) | [result-7-11_threshold-range.R](chapters/ch07-multivariate/result-7-11_threshold-range.R) | [result-7-11_threshold-range.csv](output/results/result-7-11_threshold-range.csv) |
| result-7-12 | Inspect count without minimum segment length (65) | [result-7-12_untrimmed-inspect.R](chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-13 | True-neighbour contrasts without trimming (14.63 and 8.23) | [result-7-12_untrimmed-inspect.R](chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-14 | Strongest contrast near 500 without trimming (21.72 at 503) | [result-7-12_untrimmed-inspect.R](chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-15 | Excluding the false positives at 85 and 86 loses the change at 300. At most one true change remains without false positives. | [result-7-12_untrimmed-inspect.R](chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](output/results/result-7-12_untrimmed-inspect.csv) |

</details>

<details><summary>Chapter 8. Online Change-Point Detection</summary>

| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 8.1 | Contributing quadratic functions in the FOCuS upper envelope | [fig-8-01_focus-envelope.R](chapters/ch08-online/fig-8-01_focus-envelope.R) | [fig-8-01_focus-envelope.pdf](output/figures/fig-8-01_focus-envelope.pdf) |
| result-8-01 | Quadratics reaching the FOCuS envelope at t=20 (4) | [fig-8-01_focus-envelope.R](chapters/ch08-online/fig-8-01_focus-envelope.R) | [result-8-01_active-quadratics.csv](output/results/result-8-01_active-quadratics.csv) |
| result-8-02 | Change times for the active quadratics (3, 14, 17, 19) | [fig-8-01_focus-envelope.R](chapters/ch08-online/fig-8-01_focus-envelope.R) | [result-8-01_active-quadratics.csv](output/results/result-8-01_active-quadratics.csv) |
| Figure 8.2 | Convex-hull slope comparisons at two candidate change times | [fig-8-02_focus-pruning.R](chapters/ch08-online/fig-8-02_focus-pruning.R) | [fig-8-02_focus-pruning.pdf](output/figures/fig-8-02_focus-pruning.pdf) |
| result-8-03 | Convex-hull decisions for candidate times 10 and 14 | [fig-8-02_focus-pruning.R](chapters/ch08-online/fig-8-02_focus-pruning.R) | [result-8-03_pruned-candidates.csv](output/results/result-8-03_pruned-candidates.csv) |
| result-8-04 | Average number of retained quadratics at length 100000 (about 12) | [result-8-04_quadratic-count.R](chapters/ch08-online/result-8-04_quadratic-count.R) | [result-8-04_quadratic-count.csv](output/results/result-8-04_quadratic-count.csv) |
| result-8-05 | Known-baseline MOSUM threshold (26.7) | [fig-8-03_delay-known.R](chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](output/results/result-8-05_known-thresholds.csv) |
| result-8-06 | Known-baseline Page-CUSUM threshold (27.5) | [fig-8-03_delay-known.R](chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](output/results/result-8-05_known-thresholds.csv) |
| result-8-07 | Known-baseline FOCuS threshold (28.6) | [fig-8-03_delay-known.R](chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](output/results/result-8-05_known-thresholds.csv) |
| Figure 8.3 | Relative detection delays on the larger grids with known baseline | [fig-8-03_delay-known.R](chapters/ch08-online/fig-8-03_delay-known.R) | [fig-8-03_delay-known.pdf](output/figures/fig-8-03_delay-known.pdf) |
| Figure 8.4 | Relative detection delays on the smaller grids with known baseline | [fig-8-04_delay-short-grid.R](chapters/ch08-online/fig-8-04_delay-short-grid.R) | [fig-8-04_delay-short-grid.pdf](output/figures/fig-8-04_delay-short-grid.pdf) |
| result-8-08 | Shorter-grid Page-CUSUM threshold (26.8) | [fig-8-04_delay-short-grid.R](chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-08_short-grid-thresholds.csv](output/results/result-8-08_short-grid-thresholds.csv) |
| result-8-09 | Shorter-grid MOSUM threshold (25.1) | [fig-8-04_delay-short-grid.R](chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-08_short-grid-thresholds.csv](output/results/result-8-08_short-grid-thresholds.csv) |
| result-8-10 | Sampled shifts at which Page-CUSUM is faster than FOCuS (0.168 to 1.903) | [fig-8-04_delay-short-grid.R](chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-10_delay-range.csv](output/results/result-8-10_delay-range.csv) |
| result-8-11 | Unknown-baseline full-grid Page-CUSUM threshold (76.0) | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](output/results/result-8-11_trained-wide.csv) |
| result-8-12 | Unknown-baseline full-grid MOSUM threshold (48.4) | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](output/results/result-8-11_trained-wide.csv) |
| result-8-13 | Unknown-baseline FOCuS threshold (28.5) | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](output/results/result-8-11_trained-wide.csv) |
| result-8-14 | Unknown-baseline reduced-grid Page-CUSUM threshold (34.0) | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-14_trained-reduced.csv](output/results/result-8-14_trained-reduced.csv) |
| result-8-15 | Unknown-baseline reduced-grid MOSUM threshold (29.8) | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-14_trained-reduced.csv](output/results/result-8-14_trained-reduced.csv) |
| Figure 8.5 | Relative detection delays for a trained baseline and a change at 300 | [fig-8-05_delay-trained-300.R](chapters/ch08-online/fig-8-05_delay-trained-300.R) | [fig-8-05_delay-trained-300.pdf](output/figures/fig-8-05_delay-trained-300.pdf) |
| Figure 8.6 | Relative detection delays for a trained baseline and a change at 2,000 | [fig-8-06_delay-trained-2000.R](chapters/ch08-online/fig-8-06_delay-trained-2000.R) | [fig-8-06_delay-trained-2000.pdf](output/figures/fig-8-06_delay-trained-2000.pdf) |
| Figure 8.7 | Two gamma-ray bursts in short and long counting windows | [fig-8-07_gamma-ray-bursts.R](chapters/ch08-online/fig-8-07_gamma-ray-bursts.R) | [fig-8-07_gamma-ray-bursts.pdf](output/figures/fig-8-07_gamma-ray-bursts.pdf) |
| data-grb-081101167 | Photon count rates for GRB 081101167 at two bin widths | [grb-observations.R](data-raw/grb-observations.R) | [grb_081101167.csv](data/grb_081101167.csv) |
| data-grb-081122614 | Photon count rates for GRB 081122614 at two bin widths | [grb-observations.R](data-raw/grb-observations.R) | [grb_081122614.csv](data/grb_081122614.csv) |
| result-8-16 | Duration reported for GRB 111209A (at least 25,000 seconds) | Literature | Published source |
| data-grb-111209a | Duration example for the ultra-long GRB 111209A | Literature | Published source |
| result-8-17 | Empirical duration boundary between classes of gamma-ray burst (about 2 seconds) | Literature | Published source |
| Figure 8.8 | Three burst profiles and test statistics by photon intensity | [fig-8-08_burst-sensitivity.R](chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [fig-8-08_burst-sensitivity.pdf](output/figures/fig-8-08_burst-sensitivity.pdf) |
| data-grb-profiles | Background and three historical gamma-ray burst profiles for simulations | [grb-profiles.R](data-raw/grb-profiles.R) | [grb_profiles.csv](data/grb_profiles.csv) |
| result-8-18 | FOCuS sigma-level gain for the upper burst profile (about 0.5) | [fig-8-08_burst-sensitivity.R](chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](output/results/result-8-18_burst-gains.csv) |
| result-8-19 | FOCuS sigma-level gain for the middle burst profile (about 0.2) | [fig-8-08_burst-sensitivity.R](chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](output/results/result-8-18_burst-gains.csv) |
| result-8-20 | FOCuS sigma-level gain for the lower burst profile (about 0.0) | [fig-8-08_burst-sensitivity.R](chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](output/results/result-8-18_burst-gains.csv) |
| result-8-21 | Reported FOCuS sigma-level premium at matched average run length (0.1) | Literature | Published source |

</details>

<!-- end generated inventory -->

## Licence and citation

The authors' companion code uses the MIT licence. The data retain their
individual source terms. Cite Paul Fearnhead and Piotr Fryzlewicz,
*Change-Point Detection and Data Segmentation*, and the companion repository.
[Code licence](LICENSE) · [Data sources and terms](data/README.md) ·
[Citation metadata](CITATION.cff)

## Acknowledgement

The code in this repository was written by the authors and reorganised,
modernised and tested with the help of Codex (OpenAI), November and December 2026.
