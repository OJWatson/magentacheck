# Plot the values behind a claim in the four runs

The value of each metric against EIR: one point per replicate and a line
through the means (fleet is deterministic, so a line only).

## Usage

``` r
plot_values(
  labels,
  test,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - labels:
    
    Output of `site_labels()`.

  - test:
    
    The claim's `test`.
