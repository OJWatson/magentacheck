# Plot the cells behind a band claim

magenta's relative difference from malariasimulation against EIR, on the
bank's replicate band (grey bar), faceted by metric and age band. A
point outside its band is pink.

## Usage

``` r
plot_cells(cells, grid = utils::read.csv(file.path(mc_root(), "grid.csv")))
```

## Arguments

  - cells:
    
    Cells of one claim, from `attr(ev, "cells")[[id]]`.
