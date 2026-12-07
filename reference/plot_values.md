# Plot the values behind a claim in both models

The value of each metric against EIR in magenta and in each
malariasimulation configuration: one point per replicate and a line
through the means, so the size of a relative difference can be read
against the level and the trend.

## Usage

``` r
plot_values(
  labels,
  test,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv")),
  configs = labels[["config"]]
)
```

## Arguments

  - labels:
    
    `attr(ev, "labels")`.

  - test:
    
    The claim's `test`.

  - configs:
    
    malariasimulation configurations to draw.
