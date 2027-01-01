# Data accompanying Change-Point Detection and Data Segmentation

The [chapter scripts](../chapters/) use the 15 CSVs included here and one
Spikefinder recording fetched on first use. Each dataset has its own
sources and terms of use, listed below.

Each CSV uses UTF-8, with one header row and `NA` for a missing value.
Dates use ISO 8601. An observation index starts at one unless otherwise
indicated. Access dates are given where recorded.

## Rerunning the data conversions

You can run all the chapter scripts without the original downloads.
The directory `_inputs/data/` is not supplied. To rerun a conversion in
the table, create that directory in the repository root and place the
listed files there. The filenames below are relative to `_inputs/data/`.
The dataset notes give the sources, dates and observation windows.

| Conversion script | Original downloads |
|---|---|
| [Temperature](../data-raw/temperature-anomaly.R) | Our World in Data, World only, in `temperature-anomaly.filtered/temperature-anomaly.csv` |
| [Winter precipitation](../data-raw/winter-precipitation.R) | HadUKP seasonal totals for England and Wales, `HadEWP_seasonal_totals.txt` |
| [Human activity](../data-raw/har.R) | The training table `train.csv` from the Kaggle version of the UCI dataset |
| [Exchange rate](../data-raw/ecb-eurusd.R) | ECB series EXR.D.USD.EUR.SP00.A for 30 August 2024 to 28 August 2025, saved as `ecb_eurusd_raw.csv` |
| [UK Covid-19 cases](../data-raw/uk-covid-cases-by-report-date.R) | UK dashboard extracts `data_2022-Jan-20 (1).csv` by specimen date and `data_2022-Jan-20 (2).csv` by publication date |
| [Burst observations](../data-raw/grb-observations.R) | Poisson-FOCuS tables `081101167_bw_0.2.csv`, `081101167_bw_2.csv`, `081122614_bw_0.2.csv` and `081122614_bw_2.csv` |
| [Burst profiles](../data-raw/grb-profiles.R) | Poisson-FOCuS simulation inputs in `simulations.csv` |

Run the relevant script from the repository root, for example
`Rscript data-raw/har.R`. The [other converters](../data-raw/) use R
datasets, [oil.dat](oil.dat), simulated signals or the automatic
[Spikefinder download](#calcium-imaging).

## Nile flow

[nile.csv](nile.csv) contains 100 annual measurements at Aswan. `year` runs
from 1871 to 1970 and `flow` is annual discharge in units of 10⁸ m³.
The conversion pairs the time index with the values in `datasets::Nile`,
accessed in R 4.6.2 on 20 November 2026. Credit the R datasets package and
Cobb (1978), *The problem of the Nile*. The package is distributed with R
under its GPL terms. [R dataset documentation](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/Nile.html)

## Well log

[well_log_raw.csv](well_log_raw.csv) contains all 4,050 observations from
[oil.dat](oil.dat). `depth_index` gives the acquisition order and `measurement` is the
probe response on the original NMR scale. Physical depth and a calibrated
response unit are unspecified.

[well_log_clean.csv](well_log_clean.csv) contains the 3,956 observations
retained after filtering. At each raw index the conversion takes the median
over the 25 neighbouring observations on either side, including the centre
and truncating at either end of the series. It retains observations whose
absolute residual is strictly less than 7,500. `index` numbers the retained
observations and `depth_index` maps back to the original series. The
access date was not recorded. Credit
Ó Ruanaidh and Fitzgerald (1996), *Numerical Bayesian Methods Applied to
Signal Processing*, for the measurements, and Fearnhead and Clifford
(2003) for their change-point analysis.
[Original source](https://doi.org/10.1007/978-1-4612-0717-7) ·
[Well-log analysis](https://doi.org/10.1111/1467-9868.00421)

## World temperature anomalies

[temperature_anomaly.csv](temperature_anomaly.csv) gives 176 annual world
values for 1850–2025. `anomaly_c` is the difference from the 1861–1890
global land–sea mean, in °C. `lower_c` and `upper_c` are the
95% uncertainty bounds, also in °C. The conversion checks the entity and
unique years, drops the constant entity and code fields, and renames the
four remaining columns. It preserves the downloaded decimal strings.
Credit Met Office Hadley Centre, HadCRUT5, via Our World in Data,
accessed 22 August 2025. Cite Morice et al. (2021).
© British Crown Copyright, Met Office. Contains public sector
information licensed under the Open Government Licence v3.0.
[OWID series](https://ourworldindata.org/grapher/temperature-anomaly) ·
[HadCRUT5](https://www.metoffice.gov.uk/hadobs/hadcrut5/) ·
[Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

## Winter precipitation in England and Wales

[winter_precipitation.csv](winter_precipitation.csv) contains the 258
winters in Figure 1.4. `year` is the year containing January and February,
and `winter_mm` is the December–February total in millimetres. The
conversion skips the four header lines of `HadEWP_seasonal_totals.txt`,
recognises both missing-value codes and selects `Year` and `Win` from
complete annual rows for 1767–2024. Credit the Met Office Hadley Centre,
HadUKP, accessed 22 August 2025, and acknowledge
[www.metoffice.gov.uk/hadobs](https://www.metoffice.gov.uk/hadobs/).
Cite Alexander and Jones (2000), [Updated precipitation series for the U.K.
and discussion of recent extremes](https://doi.org/10.1006/asle.2000.0016),
*Atmospheric Science Letters*, 1, 142–150.
© British Crown Copyright, Met Office. Contains public sector
information licensed under the Open Government Licence v3.0.
[HadUKP](https://www.metoffice.gov.uk/hadobs/hadukp/data/download.html) ·
[HadUKP terms](https://www.metoffice.gov.uk/hadobs/hadukp/terms_and_conditions.html) ·
[Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

## Human activity recognition

[har.csv](har.csv) contains 347 consecutive training windows for subject 1.
The conversion selects the 13 time-domain `tBodyAccMag` features from
`train.csv`, filters on subject 1 and preserves the row order.
`time` is the ordinal window index. `subject` is the participant identifier.
`activity` preserves the original categorical label, including `LAYING`.
The unitless, normalised measurements are `mean`, `std` (standard
deviation), `mad` (median absolute deviation), `max`, `min`, `sma`
(signal magnitude area), `energy`, `iqr` (interquartile range), `entropy`,
and the four autoregressive coefficients `ar_coeff_1` through `ar_coeff_4`.
Original access date unrecorded. Adapted from Reyes-Ortiz et al. (2013),
UCI Machine Learning Repository, CC BY 4.0. Cite Anguita et al. (2013).
[UCI dataset](https://doi.org/10.24432/C54S4K) ·
[Training-file source cited in the book](https://www.kaggle.com/datasets/uciml/human-activity-recognition-with-smartphones) ·
[Licence](https://creativecommons.org/licenses/by/4.0/)

## Euro reference exchange rate

[ecb_eurusd.csv](ecb_eurusd.csv) contains 254 reference rates from
30 August 2024 to 28 August 2025. `date` is the published observation date
and `usd_per_eur` is US dollars per euro. The conversion selects
`TIME_PERIOD` and `OBS_VALUE` from ECB series EXR.D.USD.EUR.SP00.A and
sorts the observations by date. It retains the exact decimal strings and
omits non-publication days. Credit ECB statistics, accessed 20 November
2026. Reuse is free, including commercial reuse, provided the source is
quoted and the statistics remain unmodified.
[ECB series](https://data.ecb.europa.eu/data/datasets/EXR/EXR.D.USD.EUR.SP00.A)

## Calcium imaging

Chapter 4 downloads the recording from the Spikefinder organisers on first
use. To prepare it in advance, run `Rscript data-raw/calcium.R` from the
repository root. The script verifies the SHA-256 digests of the fluorescence
and ground-truth spike files, selects column `12` (the 13th cell) from each
and writes `data/calcium.csv` locally. Subsequent runs work offline.
[Preparation script](../data-raw/calcium.R) ·
[Pinned Spikefinder source files](https://github.com/berenslab/spikefinder_analysis/tree/def1f8c2c5268eb71e83f57c265d4b3c102fb5f8/data/raw/truth)

`index` is the sample number at 100 Hz, `fluorescence` the published
fluorescence value and `spike_count` the reference count in that bin.
All 23,973 positions are retained, including three final missing samples
in both channels and one bin with two spikes. The analyses use the 23,970
observed positions. Credit Chen et al. (2013), the GENIE Project at HHMI
Janelia and CRCNS (cai-1, 2015), and the Spikefinder challenge of Berens
et al. (2018), training series 7. The source files were verified on
22 November 2026. CRCNS's standard terms limit redistribution.
[Chen et al.](https://doi.org/10.1038/nature12354) ·
[GENIE dataset](https://doi.org/10.6080/K02R3PMN) ·
[Spikefinder study](https://doi.org/10.1371/journal.pcbi.1006157) ·
[Source terms](https://crcns.org/terms)

## UK Covid-19 cases by reporting date

[uk_covid_cases_by_report_date.csv](uk_covid_cases_by_report_date.csv) gives
233 daily UK counts from 1 June 2021 to 19 January 2022. `date` is the
publication date. `cases_by_report_date` is the number of cases newly
reported on that date. The conversion sorts the dates common to both
extracts and retains the publication counts for this period, before the
Anscombe transformation. Credit UK Health Security Agency, Coronavirus
(COVID-19) in the UK dashboard. The original download date was not
recorded. UKHSA has closed the dashboard and now provides a bulk archive.
Rerunning the conversion requires the two January 2022 extracts listed above.
Contains public sector information licensed under the Open Government Licence v3.0.
[UKHSA historical data archive](https://ukhsa-dashboard.data.gov.uk/covid-19-archive-data-download) ·
[Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

## Simulated benchmarks

In each of these four unitless benchmarks, `index` starts at one and
`mean` is the noiseless signal.

To the extent that they hold rights in these four CSVs, Paul Fearnhead
and Piotr Fryzlewicz dedicate them to the public domain under
[CC0 1.0 Universal](https://creativecommons.org/publicdomain/zero/1.0/).
We would appreciate a citation to the book and its
[companion repository](https://github.com/pfryz/cpdds).
Please also credit Donoho and Johnstone for Blocks.

| CSV | Columns, construction and source |
|---|---|
| [blocks.csv](blocks.csv) | `index, mean`. Twelve constant segments span 2,048 observations. The final level includes a small rounding residual. Credit Donoho and Johnstone (1994), *Ideal spatial adaptation by wavelet shrinkage*. [Paper](https://doi.org/10.1093/biomet/81.3.425) |
| [multiscale.csv](multiscale.csv) | `index, mean, easy, difficult`. Section 3.8.2 has levels 0, 5 and 4 for lengths 150, 30 and 120. The last two columns add the same seed-1 Gaussian errors scaled by 1.95 and 3. |
| [teeth.csv](teeth.csv) | `design, index, mean, observed`. The 200-point `selection` series uses teeth of length 10 and noise SD 0.5. The 10,000-point `timing` mean uses teeth of length 10. Its observed field is missing because timings generate fresh noise in each replicate. The two 300-point `sdll` designs use teeth of length 30 and share seed-1 errors at SDs 0.8 and 1. |
| [teeth30.csv](teeth30.csv) | `index, mean, observed`. The Chapter 6 mean alternates every 30 observations for a total length of 600. The observed series uses seed 3 and noise SD 0.5. |

## Gamma-ray burst data

[grb_081101167.csv](grb_081101167.csv) and
[grb_081122614.csv](grb_081122614.csv) contain 970 and 438 rows.
Each combines two time series. GRB 081101167 has 881 bins of 0.2 seconds
and 89 bins of 2 seconds. GRB 081122614 has 398 and 40 respectively.
`bin_width_s` is the bin width in seconds. `time_s` gives the start of the
bin in Fermi mission elapsed seconds. Figure 8.7 subtracts the first time
for each series. `counts_per_s` is the number of photons in the bin divided
by its width in seconds.

The time ranges below give the first and last **bin starts** at 0.2-second
resolution. The observation windows extend beyond the bursts.

| | GRB 081101167 | GRB 081122614 |
|---|---|---|
| Fermi GBM trigger | bn081101167 (GRB 081101C) | bn081122614 (trigger 249057807), known as **GRB 081122B** |
| Duration (T90) | 9.984 ± 9.051 s, detectors 4 and 5 | About 0.3 s (50–300 keV), a single spike |
| Mission elapsed time (s) | 247204814.904 to 247204990.904 | 249057778.183 to 249057857.583 |
| Approximate UTC | 1 Nov 2008, 04:00:14 to 04:03:10 | 22 Nov 2008, 14:42:57 to 14:44:17 |
| Source | [Fermi GBM catalogue](https://arxiv.org/abs/2002.11460), [Table 5](https://arxiv.org/pdf/2002.11460#page=24) and [Table 6](https://arxiv.org/pdf/2002.11460#page=96) | [GCN Circular 8579](https://gcn.nasa.gov/circulars/8579) |

The [Poisson-FOCuS notebook](https://github.com/kesward/FOCuS/blob/f43c5f199355bf890fea3b5eb97f8f9d65429540/plot-creation/other_plots.ipynb)
shows how to bin the arrival times, omit the final 150 seconds for GRB
081101167 and 250 seconds for GRB 081122614 and convert counts to
rates. The companion uses the published binned tables. No individual
photon arrival files are needed.

[grb_profiles.csv](grb_profiles.csv) contains the 240 rows of
`simulations.csv`. `time_s` is time in seconds from the start of the
profile, with 0.05-second bins. `background` is the background count.
`grb_180703949`, `grb_170803729` and `grb_140624423` are the original
profile weights for the three named bursts. The conversion renames
columns and leaves normalisation to the simulation.

The five source CSVs come from the Poisson-FOCuS repository, verified on
22 November 2026. The observed bursts are Fermi Gamma-ray Burst Monitor
measurements. The background and burst profiles are inputs for Figure 8.8.
Credit the Fermi GBM team and NASA/GSFC's HEASARC archive, and cite Ward,
Dilillo, Eckley and Fearnhead (2025) for the processed tables.
[Source files](https://github.com/kesward/FOCuS/tree/f43c5f199355bf890fea3b5eb97f8f9d65429540/data) ·
[Poisson-FOCuS study](https://arxiv.org/abs/2208.01494)

Kes Ward gave permission to include the processed tables and associated
code in this companion. The study repository provides an MIT software
licence and does not specify a separate licence for its processed data.
We retain its original notice and the archive credits above.
[NASA science data licences](https://science.data.nasa.gov/about/license) ·
[HEASARC acknowledgement](https://heasarc.gsfc.nasa.gov/docs/heasarc/data_policy.html) ·
[Study repository licence](FOCuS-LICENSE.txt)

## Examples cited from other studies

Two inventory entries refer to studies cited for context. Neither
observation series was used to produce a book figure.

- The Allen Brain Observatory survey reports **nearly 60,000 neurons**.
  Chapter 4 quotes its scale to illustrate the cost of repeated fits.
  [de Vries et al. (2020)](https://doi.org/10.1038/s41593-019-0550-9)
- GRB 111209A illustrates a long prompt-emission period. The cited study
  estimates **at least 25,000 seconds**. The two bursts in Figure 8.7 have
  different event identifiers.
  [Gendre et al. (2013)](https://doi.org/10.1088/0004-637X/766/1/30)
