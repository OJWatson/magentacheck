# Plot realised against requested EIR

Each run's realised EIR as a percentage above or below the requested
EIR, with its confidence interval, in the transmission scenarios. The
dashed lines are the claim's tolerance, and short grey ticks a
scenario's own tolerance where it is widened to malariasimulation's
replicate SD; open points are not shown to be on target.

## Usage

``` r
plot_target(
  cells,
  tol,
  aligned = NULL,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - cells:
    
    Cells of an EIR target claim.

  - tol:
    
    The claim's tolerance.

  - aligned:
    
    The same claim's cells for magenta aligned, or NULL.
