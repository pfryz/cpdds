# Chapter 5. Nonparametric Change-Point Testing and Detection

Run each script from the repository root. The rank routines also handle
the single available split for two observations.

<!-- begin generated inventory -->
| Book item | Description | Script | Output |
|---|---|---|---|
| Figure 5.1 | Data, transformed data and contrasts before and after exponentiation | [fig-5-01_rank-invariance.R](../../chapters/ch05-nonparametric/fig-5-01_rank-invariance.R) | [fig-5-01_rank-invariance.pdf](../../output/figures/fig-5-01_rank-invariance.pdf) |
| result-5-01 | Pooled order and signed membership sequence for the six-observation example | [result-5-01_pooled-ranks.R](../../chapters/ch05-nonparametric/result-5-01_pooled-ranks.R) | [result-5-01_pooled-ranks.csv](../../output/results/result-5-01_pooled-ranks.csv) |
| result-5-02 | Approximate peak of the 80th-percentile and Mann–Whitney scans (200) | [fig-5-02_quantile-changes.R](../../chapters/ch05-nonparametric/fig-5-02_quantile-changes.R) | [result-5-02_quantile-location.csv](../../output/results/result-5-02_quantile-location.csv) |
| Figure 5.2 | Signs at two quantiles and a Mann–Whitney scan for a common-median example | [fig-5-02_quantile-changes.R](../../chapters/ch05-nonparametric/fig-5-02_quantile-changes.R) | [fig-5-02_quantile-changes.pdf](../../output/figures/fig-5-02_quantile-changes.pdf) |
| Figure 5.3 | Three variance-change settings and their Mann–Whitney contrast profiles | [fig-5-03_mann-whitney.R](../../chapters/ch05-nonparametric/fig-5-03_mann-whitney.R) | [fig-5-03_mann-whitney.pdf](../../output/figures/fig-5-03_mann-whitney.pdf) |
| result-5-03 | Gaussian equal-centre pairwise ordering probability (one half in either direction) | [fig-5-03_mann-whitney.R](../../chapters/ch05-nonparametric/fig-5-03_mann-whitney.R) | [result-5-03_null-rank-prob.csv](../../output/results/result-5-03_null-rank-prob.csv) |
| listing-5-01 | Compute rank contrasts from pairwise comparisons | [listing-5-01_mann-whitney.R](../../chapters/ch05-nonparametric/listing-5-01_mann-whitney.R) | Console |
| listing-5-02 | Compute the Mann–Whitney contrasts from cumulative ranks | [listing-5-02_mann-whitney-fast.R](../../chapters/ch05-nonparametric/listing-5-02_mann-whitney-fast.R) | Console |
| listing-5-03 | Estimate a change using a summary of row contrasts | [listing-5-03_carlstein.R](../../chapters/ch05-nonparametric/listing-5-03_carlstein.R) | Console |
| listing-5-04 | Compute signed or absolute row CUSUMs | [listing-5-04_row-cusum.R](../../chapters/ch05-nonparametric/listing-5-04_row-cusum.R) | Console |
| Figure 5.4 | Signed and absolute row contrasts for level and variance changes | [fig-5-04_carlstein.R](../../chapters/ch05-nonparametric/fig-5-04_carlstein.R) | [fig-5-04_carlstein.pdf](../../output/figures/fig-5-04_carlstein.pdf) |
| result-5-04 | Opposite directions of row contrasts around the change at 200 | [fig-5-04_carlstein.R](../../chapters/ch05-nonparametric/fig-5-04_carlstein.R) | [result-5-04_variance-location.csv](../../output/results/result-5-04_variance-location.csv) |
| Figure 5.5 | Carlstein and Mann–Whitney criteria on constant and Gaussian inputs | [fig-5-05_rank-criteria.R](../../chapters/ch05-nonparametric/fig-5-05_rank-criteria.R) | [fig-5-05_rank-criteria.pdf](../../output/figures/fig-5-05_rank-criteria.pdf) |
| result-5-05 | Carlstein row-contrast sequence for ten identical observations (all zero) | [fig-5-05_rank-criteria.R](../../chapters/ch05-nonparametric/fig-5-05_rank-criteria.R) | [result-5-05_constant-ties.csv](../../output/results/result-5-05_constant-ties.csv) |
<!-- end generated inventory -->
