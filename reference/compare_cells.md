# Compare magenta replicates with the bank, cell by cell

A cell is one scenario, metric and age band. Each side is summarised by
the mean and standard error over its replicates (each replicate is
already a window mean). The difference is relative, `d = magenta /
reference - 1`, with a delta-method standard error from both sides'
between-replicate spread and Welch-Satterthwaite degrees of freedom.
With `absolute = TRUE` it is the plain difference, `d = magenta -
reference`, for values that are already relative (a reduction).

## Usage

``` r
compare_cells(cand, ref, absolute = FALSE)
```

## Arguments

  - cand, ref:
    
    Rows of a `reps` table (see `read_label()`) for magenta and the
    reference (malariasimulation, parity config).

  - absolute:
    
    If TRUE, `d` is the difference of the means, not their ratio - 1.

## Value

One row per cell: `scenario, metric, band, n_cand, n_ref, mean_cand,
mean_ref, sd_cand, sd_ref, d, se, df, noise`. `noise` is the reference's
replicate SD on the scale of `d` (its coefficient of variation, or the
SD itself when absolute).
