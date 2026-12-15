# Figure for one claim

One figure per claim, in one style. For an equivalence or drift claim:
the values of the four runs across the grid, and magenta's and magenta
aligned's difference from malariasimulation in every cell with its 90%
CI against the cell's tolerance. A claim with `series` shows the series
through time in place of the values. The EIR target, replicate spread
and speed claims have their own two panels.

## Usage

``` r
plot_claim(
  id,
  claims,
  ev,
  aligned = NULL,
  labels = site_labels(),
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)

save_claim_figure(path, id, claims, ev, aligned = NULL, labels = site_labels())
```

## Arguments

  - id:
    
    Claim id.

  - claims:
    
    The register, from `read_claims()`.

  - ev, aligned:
    
    Output of `evaluate_claims()` for magenta and for magenta aligned
    (or NULL).

  - labels:
    
    Output of `site_labels()`.

  - path:
    
    File to write the figure to (PNG, 2200 pixels wide).

## Value

A list with `plot` (a patchwork) and its `height` in inches at 11 inches
wide, or NULL when the claim has nothing to draw.

`save_claim_figure()`: `path`, or NULL when there is no figure.
