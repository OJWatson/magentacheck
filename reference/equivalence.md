# Equivalence of magenta and malariasimulation in each cell

A cell's tolerance is the claim's `tol`, widened to `noise_margin` times
the reference's replicate SD on the scale of `d` where that is larger
(`noise`; the coefficient of variation for a relative `d`, the SD itself
for an absolute one): a difference smaller than one malariasimulation
run's spread is within its own run-to-run variation. The cell is
equivalent when the `level` confidence interval of `d` (Welch t, `df`)
lies inside +/- `tol_cell`, the two one-sided tests at (1 - `level`) /
2. It differs when the interval lies wholly outside, and is undecided
otherwise.

## Usage

``` r
equivalence(x, tol, level = 0.9, noise_margin = 1)
```

## Arguments

  - x:
    
    Output of `compare_cells()`: `d`, `se`, and optionally `df` (Inf if
    absent) and `noise` (no widening if absent).

  - tol:
    
    Relative tolerance (0.02 = 2%).

  - level:
    
    Confidence level of the interval.

  - noise\_margin:
    
    Multiple of the reference's replicate SD the tolerance is widened
    to.

## Value

`x` with `tol_cell`, `widened`, `ci_lo`, `ci_hi` and `verdict`
(equivalent, different, undecided).
