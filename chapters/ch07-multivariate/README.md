# Chapter 7. Multi-Dimensional Gaussian Change-in-Mean

The simulations use the dimensions, noise and regularisation given in the book.
The [Inspect fits](../../output/results/fig-7-07_inspect-fits.csv) give the
locations and contrasts for the noise examples in Section 7.5.

<!-- begin generated inventory -->
| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 7.1 | Signal size for half power with maximum and sum CUSUM tests | [fig-7-01_sparse-dense.R](../../chapters/ch07-multivariate/fig-7-01_sparse-dense.R) | [fig-7-01_sparse-dense.pdf](../../output/figures/fig-7-01_sparse-dense.pdf) |
| Figure 7.2 | Mixture likelihood statistic and its approximation over CUSUM values | [fig-7-02_mixture-statistic.R](../../chapters/ch07-multivariate/fig-7-02_mixture-statistic.R) | [fig-7-02_mixture-statistic.pdf](../../output/figures/fig-7-02_mixture-statistic.pdf) |
| Figure 7.3 | Power of three aggregation rules by sparsity and homogeneous or heterogeneous shifts | [fig-7-03_threshold-power.R](../../chapters/ch07-multivariate/fig-7-03_threshold-power.R) | [fig-7-03_threshold-power.pdf](../../output/figures/fig-7-03_threshold-power.pdf) |
| Figure 7.4 | Required signal strength by dimension and number of changed components | [fig-7-04_mixture-power.R](../../chapters/ch07-multivariate/fig-7-04_mixture-power.R) | [fig-7-04_mixture-power.pdf](../../output/figures/fig-7-04_mixture-power.pdf) |
| Figure 7.5 | Null Inspect histograms by regularisation and sample splitting | [fig-7-05_inspect-null.R](../../chapters/ch07-multivariate/fig-7-05_inspect-null.R) | [fig-7-05_inspect-null.pdf](../../output/figures/fig-7-05_inspect-null.pdf) |
| Figure 7.6 | Signal size for half power across sparsity levels and tuning parameters | [fig-7-06_inspect-power.R](../../chapters/ch07-multivariate/fig-7-06_inspect-power.R) | [fig-7-06_inspect-power.pdf](../../output/figures/fig-7-06_inspect-power.pdf) |
| Figure 7.7 | Inspect locations under four noise models | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [fig-7-07_inspect-noise.pdf](../../output/figures/fig-7-07_inspect-noise.pdf) |
| result-7-01 | First two Inspect detections under four noise models, including only one near a true break under heavy tails | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-01_inspect-counts.csv](../../output/results/result-7-01_inspect-counts.csv) |
| result-7-02 | Scenarios with two well-localised changes among the three violations of independence or Gaussianity (1 of 3) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-02_noise-models.csv](../../output/results/result-7-02_noise-models.csv) |
| result-7-03 | Lag-two correlation implied by lag-one correlation 0.2 (0.04) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-03_ar-lags.csv](../../output/results/result-7-03_ar-lags.csv) |
| result-7-04 | Detections with known marginal variance and no Inspect normalisation (65) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-04_ar-count.csv](../../output/results/result-7-04_ar-count.csv) |
| result-7-05 | Long-run variance inflation for the AR example (1.5) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-05_ar-inflation.csv](../../output/results/result-7-05_ar-inflation.csv) |
| result-7-06 | Detected changes after long-run variance adjustment (60) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-06_adjusted-inspect.csv](../../output/results/result-7-06_adjusted-inspect.csv) |
| result-7-07 | Maximum number of true changes retained by a threshold eliminating false positives under heavy tails (1 of 2) | [fig-7-07_inspect-noise.R](../../chapters/ch07-multivariate/fig-7-07_inspect-noise.R) | [result-7-07_heavy-tail-clean.csv](../../output/results/result-7-07_heavy-tail-clean.csv) |
| result-7-08 | Inspect count after trimming at threshold 8.1 (20) | [result-7-08_trimmed-inspect.R](../../chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](../../output/results/result-7-08_trimmed-inspect.csv) |
| result-7-09 | Two true-neighbour contrasts with trimming (15.66 and 21.72) | [result-7-08_trimmed-inspect.R](../../chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](../../output/results/result-7-08_trimmed-inspect.csv) |
| result-7-10 | Range of false contrasts with trimming (8.26 to 11.04) | [result-7-08_trimmed-inspect.R](../../chapters/ch07-multivariate/result-7-08_trimmed-inspect.R) | [result-7-08_trimmed-inspect.csv](../../output/results/result-7-08_trimmed-inspect.csv) |
| result-7-11 | Threshold interval separating the two groups under trimming (11.1 to 15.6) | [result-7-11_threshold-range.R](../../chapters/ch07-multivariate/result-7-11_threshold-range.R) | [result-7-11_threshold-range.csv](../../output/results/result-7-11_threshold-range.csv) |
| result-7-12 | Inspect count without minimum segment length (65) | [result-7-12_untrimmed-inspect.R](../../chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](../../output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-13 | True-neighbour contrasts without trimming (14.63 and 8.23) | [result-7-12_untrimmed-inspect.R](../../chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](../../output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-14 | Strongest contrast near 500 without trimming (21.72 at 503) | [result-7-12_untrimmed-inspect.R](../../chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](../../output/results/result-7-12_untrimmed-inspect.csv) |
| result-7-15 | Excluding the false positives at 85 and 86 loses the change at 300. At most one true change remains without false positives. | [result-7-12_untrimmed-inspect.R](../../chapters/ch07-multivariate/result-7-12_untrimmed-inspect.R) | [result-7-12_untrimmed-inspect.csv](../../output/results/result-7-12_untrimmed-inspect.csv) |
<!-- end generated inventory -->
