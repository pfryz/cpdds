# Chapter 8. Online Change-Point Detection

From the repository root, run one script to reproduce a plot and its numerical
results. Figures 8.3 to 8.6 share 10,000 null paths for calibration. Their
delay curves use 1,000 independent paths at each size of change.

<!-- begin generated inventory -->
| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 8.1 | Contributing quadratic functions in the FOCuS upper envelope | [fig-8-01_focus-envelope.R](../../chapters/ch08-online/fig-8-01_focus-envelope.R) | [fig-8-01_focus-envelope.pdf](../../output/figures/fig-8-01_focus-envelope.pdf) |
| result-8-01 | Quadratics reaching the FOCuS envelope at t=20 (4) | [fig-8-01_focus-envelope.R](../../chapters/ch08-online/fig-8-01_focus-envelope.R) | [result-8-01_active-quadratics.csv](../../output/results/result-8-01_active-quadratics.csv) |
| result-8-02 | Change times for the active quadratics (3, 14, 17, 19) | [fig-8-01_focus-envelope.R](../../chapters/ch08-online/fig-8-01_focus-envelope.R) | [result-8-01_active-quadratics.csv](../../output/results/result-8-01_active-quadratics.csv) |
| Figure 8.2 | Convex-hull slope comparisons at two candidate change times | [fig-8-02_focus-pruning.R](../../chapters/ch08-online/fig-8-02_focus-pruning.R) | [fig-8-02_focus-pruning.pdf](../../output/figures/fig-8-02_focus-pruning.pdf) |
| result-8-03 | Convex-hull decisions for candidate times 10 and 14 | [fig-8-02_focus-pruning.R](../../chapters/ch08-online/fig-8-02_focus-pruning.R) | [result-8-03_pruned-candidates.csv](../../output/results/result-8-03_pruned-candidates.csv) |
| result-8-04 | Average number of retained quadratics at length 100000 (about 12) | [result-8-04_quadratic-count.R](../../chapters/ch08-online/result-8-04_quadratic-count.R) | [result-8-04_quadratic-count.csv](../../output/results/result-8-04_quadratic-count.csv) |
| result-8-05 | Known-baseline MOSUM threshold (26.7) | [fig-8-03_delay-known.R](../../chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](../../output/results/result-8-05_known-thresholds.csv) |
| result-8-06 | Known-baseline Page-CUSUM threshold (27.5) | [fig-8-03_delay-known.R](../../chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](../../output/results/result-8-05_known-thresholds.csv) |
| result-8-07 | Known-baseline FOCuS threshold (28.6) | [fig-8-03_delay-known.R](../../chapters/ch08-online/fig-8-03_delay-known.R) | [result-8-05_known-thresholds.csv](../../output/results/result-8-05_known-thresholds.csv) |
| Figure 8.3 | Relative detection delays on the larger grids with known baseline | [fig-8-03_delay-known.R](../../chapters/ch08-online/fig-8-03_delay-known.R) | [fig-8-03_delay-known.pdf](../../output/figures/fig-8-03_delay-known.pdf) |
| Figure 8.4 | Relative detection delays on the smaller grids with known baseline | [fig-8-04_delay-short-grid.R](../../chapters/ch08-online/fig-8-04_delay-short-grid.R) | [fig-8-04_delay-short-grid.pdf](../../output/figures/fig-8-04_delay-short-grid.pdf) |
| result-8-08 | Shorter-grid Page-CUSUM threshold (26.8) | [fig-8-04_delay-short-grid.R](../../chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-08_short-grid-thresholds.csv](../../output/results/result-8-08_short-grid-thresholds.csv) |
| result-8-09 | Shorter-grid MOSUM threshold (25.1) | [fig-8-04_delay-short-grid.R](../../chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-08_short-grid-thresholds.csv](../../output/results/result-8-08_short-grid-thresholds.csv) |
| result-8-10 | Sampled shifts at which Page-CUSUM is faster than FOCuS (0.168 to 1.903) | [fig-8-04_delay-short-grid.R](../../chapters/ch08-online/fig-8-04_delay-short-grid.R) | [result-8-10_delay-range.csv](../../output/results/result-8-10_delay-range.csv) |
| result-8-11 | Unknown-baseline full-grid Page-CUSUM threshold (76.0) | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](../../output/results/result-8-11_trained-wide.csv) |
| result-8-12 | Unknown-baseline full-grid MOSUM threshold (48.4) | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](../../output/results/result-8-11_trained-wide.csv) |
| result-8-13 | Unknown-baseline FOCuS threshold (28.5) | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-11_trained-wide.csv](../../output/results/result-8-11_trained-wide.csv) |
| result-8-14 | Unknown-baseline reduced-grid Page-CUSUM threshold (34.0) | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-14_trained-reduced.csv](../../output/results/result-8-14_trained-reduced.csv) |
| result-8-15 | Unknown-baseline reduced-grid MOSUM threshold (29.8) | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [result-8-14_trained-reduced.csv](../../output/results/result-8-14_trained-reduced.csv) |
| Figure 8.5 | Relative detection delays for a trained baseline and a change at 300 | [fig-8-05_delay-trained-300.R](../../chapters/ch08-online/fig-8-05_delay-trained-300.R) | [fig-8-05_delay-trained-300.pdf](../../output/figures/fig-8-05_delay-trained-300.pdf) |
| Figure 8.6 | Relative detection delays for a trained baseline and a change at 2,000 | [fig-8-06_delay-trained-2000.R](../../chapters/ch08-online/fig-8-06_delay-trained-2000.R) | [fig-8-06_delay-trained-2000.pdf](../../output/figures/fig-8-06_delay-trained-2000.pdf) |
| Figure 8.7 | Two gamma-ray bursts in short and long counting windows | [fig-8-07_gamma-ray-bursts.R](../../chapters/ch08-online/fig-8-07_gamma-ray-bursts.R) | [fig-8-07_gamma-ray-bursts.pdf](../../output/figures/fig-8-07_gamma-ray-bursts.pdf) |
| data-grb-081101167 | Photon count rates for GRB 081101167 at two bin widths | [grb-observations.R](../../data-raw/grb-observations.R) | [grb_081101167.csv](../../data/grb_081101167.csv) |
| data-grb-081122614 | Photon count rates for GRB 081122614 at two bin widths | [grb-observations.R](../../data-raw/grb-observations.R) | [grb_081122614.csv](../../data/grb_081122614.csv) |
| result-8-16 | Duration reported for GRB 111209A (at least 25,000 seconds) | Literature | Published source |
| data-grb-111209a | Duration example for the ultra-long GRB 111209A | Literature | Published source |
| result-8-17 | Empirical duration boundary between classes of gamma-ray burst (about 2 seconds) | Literature | Published source |
| Figure 8.8 | Three burst profiles and test statistics by photon intensity | [fig-8-08_burst-sensitivity.R](../../chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [fig-8-08_burst-sensitivity.pdf](../../output/figures/fig-8-08_burst-sensitivity.pdf) |
| data-grb-profiles | Background and three historical gamma-ray burst profiles for simulations | [grb-profiles.R](../../data-raw/grb-profiles.R) | [grb_profiles.csv](../../data/grb_profiles.csv) |
| result-8-18 | FOCuS sigma-level gain for the upper burst profile (about 0.5) | [fig-8-08_burst-sensitivity.R](../../chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](../../output/results/result-8-18_burst-gains.csv) |
| result-8-19 | FOCuS sigma-level gain for the middle burst profile (about 0.2) | [fig-8-08_burst-sensitivity.R](../../chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](../../output/results/result-8-18_burst-gains.csv) |
| result-8-20 | FOCuS sigma-level gain for the lower burst profile (about 0.0) | [fig-8-08_burst-sensitivity.R](../../chapters/ch08-online/fig-8-08_burst-sensitivity.R) | [result-8-18_burst-gains.csv](../../output/results/result-8-18_burst-gains.csv) |
| result-8-21 | Reported FOCuS sigma-level premium at matched average run length (0.1) | Literature | Published source |
<!-- end generated inventory -->
