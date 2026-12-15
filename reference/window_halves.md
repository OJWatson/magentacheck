# Means over the two halves of the comparison window

Per replicate, the mean of each whole-population metric over the first
and the second half of the window, and their ratio, second over first.
`compare_cells()` on the ratios gives how much magenta's difference from
malariasimulation changes between the halves, (1 + d\_second) / (1 +
d\_first) - 1. Taking the ratio within each run keeps the correlation
between its two halves.

## Usage

``` r
window_halves(ts, window = WINDOW)
```

## Arguments

  - ts:
    
    Rows of a `timeseries` table for one model.

## Value

Rows like a `reps` table, with `band` first, second or ratio.
