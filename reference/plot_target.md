# Plot realised against requested EIR

Each model's realised EIR as a percentage above or below the requested
EIR, with its 90% confidence interval, faceted by setting. The dashed
lines are the claim's tolerance; open points are scenarios not shown to
be on target.

## Usage

``` r
plot_target(
  cells,
  tol,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - cells:
    
    Cells of an EIR target claim.

  - tol:
    
    The claim's tolerance.
