# Plot whole-population metrics through time in both models

The mean over replicates for each 73-day period, for the claims that
list `series` in their test.

## Usage

``` r
plot_series(labels, scenarios, metrics, configs = labels[["config"]])
```

## Arguments

  - labels:
    
    `attr(ev, "labels")`.

  - scenarios, metrics:
    
    Scenarios and whole-population metrics to draw.

  - configs:
    
    malariasimulation configurations to draw.
