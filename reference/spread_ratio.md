# Between-replicate spread check

`spread_ratio()` is the ratio of magenta's between-replicate SD to the
reference's in each cell, with the two-sided 95% interval for that ratio
when both come from the same normal spread (square root of an F
quantile).

## Usage

``` r
spread_ratio(x)

spread_pool(x, bounds, level = 0.9)
```

## Arguments

  - x:
    
    Output of `compare_cells()`; for `spread_pool()`, of
    `spread_ratio()`.

  - bounds:
    
    Lower and upper bounds on the SD ratio.

  - level:
    
    Confidence level of the interval.

## Value

`spread_pool()`: a list with `ratio`, `lo`, `hi`, `status` and
`underpowered`.

## Details

`spread_pool()` is the claim's verdict: the geometric mean of the cells'
ratios, with its `level` interval from the F distribution with the
degrees of freedom of all the scenarios' replicates. Metrics of one
scenario come from the same runs, so they add no degrees of freedom. The
claim passes when the interval is inside `bounds`, fails when it is
wholly outside and is inconclusive otherwise (underpowered when the
interval is wider than the bounds).
