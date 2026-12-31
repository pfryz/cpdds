# Reproducing the examples

[Start here](README.md) · [Inventory](manifest.csv) · [Data sources](data/README.md)

The eight chapters use 169 distinct R scripts. Some share an experiment
between several figures or results. The 99 [PDFs](output/figures/) are the
figures used in the book. The [inventory](manifest.csv) maps each figure
number to the corresponding script and PDF.

## Running the code

Run a script in `chapters/` from the repository root to start an example
in a fresh R session. These scripts set up the data and load the packages
that the shorter printed examples assume are already available. The
[listing test](tests/test-listings.R) runs the 60 [book listings](tests/listings-as-printed/)
in order within each chapter. It evaluates the commands in four console
transcripts and records warnings in the [run log](tests/listing-runs.csv).

Follow the [setup instructions](README.md#run-an-example) for R 4.6.2,
[the pinned packages](renv.lock) and Python before running the scripts.
On macOS install XQuartz so that `mosum` can load Tcl/Tk.
The examples use the CRAN versions of `mosum`, `fpopw` and `focus`.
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

The full run took eight minutes on the reference system. The manifest
records elapsed minutes per script, including R startup.
Items that share a script share its running time. The measurements use
the supplied caches and an existing local copy of the calcium extract.
Data conversion times were measured separately. A first download or a
new simulation will take longer.

## Figures

The [plot helper](R/theme_book.R) saves a white, opaque page using Cairo.
Check that `capabilities("cairo")` returns `TRUE` in R. The
[PDF finishing step](tools/finish-pdf.py) checks for transparency, removes
Cairo’s redundant page group and uses the embedded font widths to space
letters in ordinary words. It runs as part of each figure script.

All 99 figures regenerated on the reference system matched the book PDFs
byte for byte. All fonts are embedded. The build used Helvetica on macOS.
The font chosen by Cairo and the PDF encoding can depend on the system.
The manifest gives the sizes passed to the graphics device in inches.
Cairo writes whole PDF points (72 points per inch).

Line styles, symbols, widths and labels distinguish series in greyscale.
For instance, circles mark every simulated shift for Page-CUSUM in
Figures 8.3 to 8.6. Figures 2.6 and 7.1 use spaced symbols where marking
every point would cause overlaps. Figure 7.2 labels the four curves directly.
Dark outlines identify the edges of pale intervals. The contrast check
compares foreground colours with white and the relevant tints, excluding
background grids. The lowest ratio in the checked set was 3.17 to 1.

The print revision retains the original data, seeds, results and page sizes.
Two vertical ranges were widened to show every simulated shift. This
reveals two pairs of values at the top of Figure 8.4 and three at the
bottom of Figure 8.5. Figure 4.12 now takes its upper limit from the data.
All 11,985 observations are in view. The ten above 10 lie between 98.96
and 99.05 seconds, so some overlap at print size. All other panel ranges
are unchanged.

## Reading the results

The [reference table](tests/expected-results.csv) contains 468 numerical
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
  give all estimated locations. For the untrimmed fit we use the same
  tolerance of 20 observations as in Figure 7.7. The two largest false
  positives are at 85 and 86, with absolute CUSUMs of 21.12 and 21.46.
  Both exceed 14.63 at 302. The threshold check prunes the fitted tree at
  every distinct score. At most one change can be retained without false
  positives, near 500. The closest estimate is 499 and the largest nearby
  contrast is at 503.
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
