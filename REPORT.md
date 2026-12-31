# Reproducing the examples

[Start here](README.md) · [Inventory](manifest.csv) · [Data sources](data/README.md)

The eight chapters use 169 distinct R scripts. Some share an experiment
between several figures or results. The repository contains 99 figure PDFs.
The plots reproduce the analyses. Fonts, layout and other details can
differ from the typeset figures.

## Running the code

Run a script in `chapters/` from the repository root to start an example
in a fresh R session. These scripts set up the data and load the packages
that the shorter printed examples assume are already available. The
[listing test](tests/test-listings.R) runs the 60 [book listings](tests/listings-as-printed/)
in order within each chapter. It evaluates the commands in four console
transcripts and records warnings in the [run log](tests/listing-runs.csv).

Use R 4.6.2 and restore [the package versions](renv.lock) before running
the numerical checks. On macOS install XQuartz so that `mosum` can load
Tcl/Tk. The examples use the CRAN versions of `mosum`, `fpopw` and `focus`.
The first calcium example requires internet access to obtain the Spikefinder
recording. See the [download instructions](data/README.md#calcium-imaging).

```sh
Rscript run_all.R
Rscript tests/test-results.R
Rscript tests/test-listings.R
Rscript tests/test-rank-routines.R
Rscript tests/test-selective-tail.R
Rscript tests/test-focus.R
Rscript tests/test-inventory.R
```

Some scripts read saved simulations or timing replicates. To repeat an
expensive calculation, move the cache named in the script out of
`output/results/` and run that script again. Results can vary with the
software and hardware, particularly elapsed times.

## Reading the results

The [reference table](tests/expected-results.csv) contains 461 numerical
checks covering 176 results. Each entry identifies an output, column and
row. The tests allow for floating-point rounding and check timings against
the replicates or for positive elapsed time. They also check the threshold
grid in Figure 4.9 and the untrimmed contrasts in Section 7.5.2.
The `cited_value` column is reserved for results from other studies.

- **Chapter 3.** The signal pair in Figure 3.16 shares the same Gaussian
  draws. The noise standard deviations are 1.95 and 3. The comparison in
  Figure 3.27 is a visual assessment. Both fits are available.
- **Chapter 4.** The printed CROPS example starts at 1.5 times log(n).
  The additional path CSV extends the comparison to 0.5 times log(n)
  using the estimated noise scale. Figure 4.7 uses the known scale.
  In Figure 4.9 the L1 threshold of 0.26 gives a van Rossum distance of
  8.58. The [grid](output/results/fig-4-09_threshold-grid.csv) gives
  7.44 at 0.29, 0.30 and 0.31. The L0 distance is 4.56. The `vr` column
  uses the observation grid. The `source_alignment` column records a
  sensitivity check with a one-bin shift. Figure 4.12 fixes the geometric
  jump threshold at 0.5 and selects the penalty on the training sample.
- **Chapter 6.** A split at b lies between observations b and b + 1.
  The tolerance h uses a distance strictly less than h.
- **Chapter 7.** The [Inspect fits](output/results/fig-7-07_inspect-fits.csv)
  give all estimated locations. Without trimming, the five contrasts above
  13.4 occur at 85, 86, 302, 503 and 516. Excluding the estimates nearest
  the true changes (302 and 499) leaves four such contrasts.
- **Chapter 8.** Figure 8.7 uses observed rates in counts per second.
  Figure 8.8 uses three different profiles and a background series.
  The [burst data notes](data/README.md#gamma-ray-burst-data) describe both.

## Results cited from the literature

The following eight results are summaries of other studies. See the
linked sources for the experiments and their scope.

| Result | Topic | Source |
|---|---|---|
| 3-01 | Multiscale penalties in large samples | [Liehrmann and Rigaill](https://doi.org/10.1080/10618600.2024.2402895) |
| 4-08 | Scale of the imaging survey | [de Vries et al.](https://doi.org/10.1038/s41593-019-0550-9) |
| 6-02 | Simulated exceedance probabilities | [Fang, Li and Siegmund, Table 1](https://arxiv.org/pdf/1608.03032) |
| 6-03 and 6-04 | Coverage of confidence sets | [Frick, Munk and Sieling, Table 5](https://arxiv.org/pdf/1301.7212) |
| 8-16 | Duration of GRB 111209A | [Gendre et al.](https://doi.org/10.1088/0004-637X/766/1/30) |
| 8-17 | Two-second boundary between burst classes | [Kouveliotou et al.](https://ntrs.nasa.gov/citations/19930071101) |
| 8-21 | FOCuS calibration at matched run lengths | [Ward et al.](https://arxiv.org/abs/2208.01494) and [Ward’s thesis](https://eprints.lancs.ac.uk/id/eprint/232036/1/2025wardphd.pdf) |
