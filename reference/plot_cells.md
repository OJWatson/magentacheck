# Plot the cells behind an equivalence claim

The relative difference from malariasimulation of magenta, and of
magenta aligned with malariasimulation, against EIR with their
confidence intervals, faceted by metric, age band and setting. The
dashed lines are the claim's tolerance, and short grey ticks a cell's
own tolerance where it is widened to malariasimulation's replicate SD.
Filled points are equivalent, open points undecided and crosses
different.

## Usage

``` r
plot_cells(
  cells,
  tol,
  aligned = NULL,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - cells:
    
    Cells of one claim, from `attr(ev, "cells")[[id]]`.

  - tol:
    
    The claim's tolerance.

  - aligned:
    
    The same claim's cells for magenta aligned, or NULL.
