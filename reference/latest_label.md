# Most recent label of a model under data/

For magenta, the most recent label holding runs in `config`: "default"
for magenta as it is, or a configuration in `params.yml`
magenta\_configs.

## Usage

``` r
latest_label(
  model = c("magenta", "ms", "fleet"),
  config = "default",
  must = TRUE
)
```

## Arguments

  - model:
    
    magenta, ms (malariasimulation) or fleet.

  - config:
    
    magenta configuration.

  - must:
    
    If FALSE, NA when there is none.
