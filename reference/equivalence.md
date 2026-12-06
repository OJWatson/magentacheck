# Equivalence of magenta and malariasimulation in each cell

A cell is equivalent when the 90% confidence interval of magenta's
relative difference from malariasimulation (from `compare_cells()`) lies
inside +/- `tol`, the two one-sided tests at 5%. It differs when the
interval lies wholly outside, and is undecided otherwise.

## Usage

``` r
equivalence(x, tol)

EQ_K

EQ_SHARE
```

## Arguments

  - x:
    
    Output of `compare_cells()`.

  - tol:
    
    Relative tolerance (0.02 = 2%).

## Value

`x` with `ci_lo`, `ci_hi` and `verdict` (equivalent, different,
undecided).
