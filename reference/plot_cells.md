# Plot the cells behind an equivalence claim

magenta's relative difference from malariasimulation against EIR with
its 90% confidence interval, on the bank's replicate band (blue bar),
faceted by metric, age band and setting. The dashed lines are the
claim's tolerance. A cell is grey when equivalent, orange when undecided
and pink when different.

## Usage

``` r
plot_cells(
  cells,
  tol,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - cells:
    
    Cells of one claim, from `attr(ev, "cells")[[id]]`.

  - tol:
    
    The claim's tolerance.
