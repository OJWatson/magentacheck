# Pool a claim's cells into one verdict

`pool_cells()` is the Paule-Mandel random-effects mean of the cells'
`d`, with its standard error, `level` normal interval and `tau`, the SD
of `d` between cells beyond what their own standard errors explain.

## Usage

``` r
pool_cells(d, se, level = 0.9)

claim_verdict(x, tol, level = 0.9)
```

## Arguments

  - d, se:
    
    Cells' differences and standard errors.

  - x:
    
    Output of `equivalence()` for the claim's cells.

  - tol:
    
    The claim's tolerance.

## Value

A list: `d, se, lo, hi, tau`, and from `claim_verdict()` also `status`,
`n_diff_adj` (cells different after Bonferroni) and `underpowered`.

## Details

`claim_verdict()` is pass, fail or inconclusive:

  - **fail** when the pooled interval is wholly outside +/- `tol`, or a
    cell is different with a Bonferroni interval over the claim's k
    cells (`qt(1 - (1 - level) / (2k), df)`) wholly outside +/-
    `tol_cell`;

  - **pass** when the pooled interval is inside +/- `tol`, `tau <= tol
    / 2` (no pattern left between cells) and no cell is different at
    `level`;

  - **inconclusive** otherwise, and underpowered when the median cell
    interval half-width is larger than the median `tol_cell`.
