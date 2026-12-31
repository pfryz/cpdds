# Chapter 6. Inference

Run an example from the repository root. Figure 6.9 includes selective tests
at both ends of the observed series. The coverage tables for Figure 6.13
use the convention that a change at b occurs between observations b and b + 1.

<!-- begin generated inventory -->
| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 6.1 | Null p-values after estimating the split by CUSUM | [fig-6-01_selected-p-values.R](../../chapters/ch06-inference/fig-6-01_selected-p-values.R) | [fig-6-01_selected-p-values.pdf](../../output/figures/fig-6-01_selected-p-values.pdf) |
| result-6-01 | Number of selected splits yielding a two-sample p-value (891) | [fig-6-01_selected-p-values.R](../../chapters/ch06-inference/fig-6-01_selected-p-values.R) | [result-6-01_valid-tests.csv](../../output/results/result-6-01_valid-tests.csv) |
| result-6-02 | Published simulated exceedance probabilities (about 4% to 12% through n=500) | Literature | Published source |
| result-6-03 | Reported coverage of nominal 95% sets at n=1500 (55%) | Literature | Published source |
| result-6-04 | Reported coverage of nominal 80% sets at n=1500 (84%) | Literature | Published source |
| data-teeth30 | Alternating mean with segment length 30 for the SMUCE examples | [teeth30.R](../../data-raw/teeth30.R) | [teeth30.csv](../../data/teeth30.csv) |
| listing-6-01 | Generate the alternating teeth30 mean | [listing-6-01_teeth30.R](../../chapters/ch06-inference/listing-6-01_teeth30.R) | Console |
| Figure 6.2 | Noisy alternating mean with thirty observations per tooth | [fig-6-02_teeth30.R](../../chapters/ch06-inference/fig-6-02_teeth30.R) | [fig-6-02_teeth30.pdf](../../output/figures/fig-6-02_teeth30.pdf) |
| result-6-05 | Observed coverage of nominal 95% SMUCE sets (0%) | [fig-6-03_smuce-counts.R](../../chapters/ch06-inference/fig-6-03_smuce-counts.R) | [result-6-05_smuce-coverage.csv](../../output/results/result-6-05_smuce-coverage.csv) |
| result-6-06 | Observed exact-count frequency at nominal 50% (26.5%, an upper bound for observed coverage) | [fig-6-03_smuce-counts.R](../../chapters/ch06-inference/fig-6-03_smuce-counts.R) | [result-6-05_smuce-coverage.csv](../../output/results/result-6-05_smuce-coverage.csv) |
| Figure 6.3 | SMUCE change counts at two nominal levels | [fig-6-03_smuce-counts.R](../../chapters/ch06-inference/fig-6-03_smuce-counts.R) | [fig-6-03_smuce-counts.pdf](../../output/figures/fig-6-03_smuce-counts.pdf) |
| result-6-07 | SMUCE intervals covering no true break (0 of 13) | [fig-6-04_smuce-intervals.R](../../chapters/ch06-inference/fig-6-04_smuce-intervals.R) | [result-6-07_spurious-intervals.csv](../../output/results/result-6-07_spurious-intervals.csv) |
| Figure 6.4 | SMUCE location intervals on the teeth30 signal | [fig-6-04_smuce-intervals.R](../../chapters/ch06-inference/fig-6-04_smuce-intervals.R) | [fig-6-04_smuce-intervals.pdf](../../output/figures/fig-6-04_smuce-intervals.pdf) |
| Figure 6.5 | Null p-value quantiles with data reuse and sample splitting | [fig-6-05_splitting.R](../../chapters/ch06-inference/fig-6-05_splitting.R) | [fig-6-05_splitting.pdf](../../output/figures/fig-6-05_splitting.pdf) |
| Figure 6.6 | Perturbed observations that preserve the orthogonal projection | [fig-6-06_conditioning.R](../../chapters/ch06-inference/fig-6-06_conditioning.R) | [fig-6-06_conditioning.pdf](../../output/figures/fig-6-06_conditioning.pdf) |
| result-6-08 | Fixed split used for perturbation (120) | [fig-6-06_conditioning.R](../../chapters/ch06-inference/fig-6-06_conditioning.R) | [result-6-08_conditional-split.csv](../../output/results/result-6-08_conditional-split.csv) |
| Figure 6.7 | Extremal datasets in a binary segmentation conditioning event | [fig-6-07_selective-data.R](../../chapters/ch06-inference/fig-6-07_selective-data.R) | [fig-6-07_selective-data.pdf](../../output/figures/fig-6-07_selective-data.pdf) |
| result-6-09 | Location selected for the conditional binary segmentation example (101) | [fig-6-07_selective-data.R](../../chapters/ch06-inference/fig-6-07_selective-data.R) | [result-6-09_selected-split.csv](../../output/results/result-6-09_selected-split.csv) |
| Figure 6.8 | Admissible contrast values for two conditioning events | [fig-6-08_selective-sets.R](../../chapters/ch06-inference/fig-6-08_selective-sets.R) | [fig-6-08_selective-sets.pdf](../../output/figures/fig-6-08_selective-sets.pdf) |
| result-6-10 | Additional disjoint contrast intervals under weaker conditioning (3) | [fig-6-08_selective-sets.R](../../chapters/ch06-inference/fig-6-08_selective-sets.R) | [result-6-10_additional-intervals.csv](../../output/results/result-6-10_additional-intervals.csv) |
| Figure 6.9 | Null and alternative p-value quantiles for selective tests | [fig-6-09_selective-power.R](../../chapters/ch06-inference/fig-6-09_selective-power.R) | [fig-6-09_selective-power.pdf](../../output/figures/fig-6-09_selective-power.pdf) |
| result-6-11 | Four selected changes and four post-selection p-values on 200 observations | [fig-6-10_mosum-psi-200.R](../../chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-11_selected-count.csv](../../output/results/result-6-11_selected-count.csv) |
| Figure 6.10 | Data and raw and adjusted p-values for 200 observations | [fig-6-10_mosum-psi-200.R](../../chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [fig-6-10_mosum-psi-200.pdf](../../output/figures/fig-6-10_mosum-psi-200.pdf) |
| result-6-12 | Selective detections with family-wise adjustment at n=200 (2) | [fig-6-10_mosum-psi-200.R](../../chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-12_adjusted-detections.csv](../../output/results/result-6-12_adjusted-detections.csv) |
| result-6-13 | MOSUM detections with family-wise adjustment at n=200 (2) | [fig-6-10_mosum-psi-200.R](../../chapters/ch06-inference/fig-6-10_mosum-psi-200.R) | [result-6-12_adjusted-detections.csv](../../output/results/result-6-12_adjusted-detections.csv) |
| Figure 6.11 | Data and adjusted p-values for 2,000 observations | [fig-6-11_mosum-psi-2000.R](../../chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [fig-6-11_mosum-psi-2000.pdf](../../output/figures/fig-6-11_mosum-psi-2000.pdf) |
| result-6-14 | Selective detections with family-wise adjustment at n=2000 (3) | [fig-6-11_mosum-psi-2000.R](../../chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [result-6-14_adjusted-long.csv](../../output/results/result-6-14_adjusted-long.csv) |
| result-6-15 | MOSUM detections with family-wise adjustment at n=2000 (2) | [fig-6-11_mosum-psi-2000.R](../../chapters/ch06-inference/fig-6-11_mosum-psi-2000.R) | [result-6-14_adjusted-long.csv](../../output/results/result-6-14_adjusted-long.csv) |
| result-6-16 | Approximation used for the extreme-value constant in nsp (0.82) | [result-6-16_nsp-calibration.R](../../chapters/ch06-inference/result-6-16_nsp-calibration.R) | [result-6-16_nsp-calibration.csv](../../output/results/result-6-16_nsp-calibration.csv) |
| Figure 6.12 | NSP trend intervals in UK cases by report date | [fig-6-12_covid.R](../../chapters/ch06-inference/fig-6-12_covid.R) | [fig-6-12_covid.pdf](../../output/figures/fig-6-12_covid.pdf) |
| data-uk-covid-cases-by-report-date | Daily UK case counts by reporting date | [uk-covid-cases-by-report-date.R](../../data-raw/uk-covid-cases-by-report-date.R) | [uk_covid_cases_by_report_date.csv](../../data/uk_covid_cases_by_report_date.csv) |
| result-6-17 | NSP intervals on daily UK cases (7) | [fig-6-12_covid.R](../../chapters/ch06-inference/fig-6-12_covid.R) | [result-6-17_covid-intervals.csv](../../output/results/result-6-17_covid-intervals.csv) |
| result-6-18 | NSP intervals on difficult blocks without overlap (7) | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-18_blocks-no-overlap.csv](../../output/results/result-6-18_blocks-no-overlap.csv) |
| result-6-19 | True changes missed by those intervals (4) | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-18_blocks-no-overlap.csv](../../output/results/result-6-18_blocks-no-overlap.csv) |
| Figure 6.13 | NSP intervals on difficult blocks data with and without overlap | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [fig-6-13_nsp-overlap.pdf](../../output/figures/fig-6-13_nsp-overlap.pdf) |
| result-6-20 | NSP intervals on difficult blocks with overlap (9) | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](../../output/results/result-6-20_blocks-overlap.csv) |
| result-6-21 | True changes covered collectively by those intervals (8) | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](../../output/results/result-6-20_blocks-overlap.csv) |
| result-6-22 | Uncovered true locations with overlap (307, 901, 1597) | [fig-6-13_nsp-overlap.R](../../chapters/ch06-inference/fig-6-13_nsp-overlap.R) | [result-6-20_blocks-overlap.csv](../../output/results/result-6-20_blocks-overlap.csv) |
| result-6-23 | Number of two-stage NSP intervals on easy blocks (11, covering all changes) | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-23_two-stage-lengths.csv](../../output/results/result-6-23_two-stage-lengths.csv) |
| result-6-24 | Two-stage NSP width frequencies (nine of width 1, one of width 3, one of width 4) | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-23_two-stage-lengths.csv](../../output/results/result-6-23_two-stage-lengths.csv) |
| result-6-25 | Single-stage NSP width range (10 to 45) | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-25_one-stage-lengths.csv](../../output/results/result-6-25_one-stage-lengths.csv) |
| result-6-26 | Spacings of the initial NSP interval grid (45 and 46) | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-26_initial-grid.csv](../../output/results/result-6-26_initial-grid.csv) |
| result-6-27 | Width of the first one-stage interval (45) | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [result-6-26_initial-grid.csv](../../output/results/result-6-26_initial-grid.csv) |
| Figure 6.14 | Noisy blocks signal and interval lengths after one- and two-stage searches | [fig-6-14_nsp-two-stage.R](../../chapters/ch06-inference/fig-6-14_nsp-two-stage.R) | [fig-6-14_nsp-two-stage.pdf](../../output/figures/fig-6-14_nsp-two-stage.pdf) |
<!-- end generated inventory -->
