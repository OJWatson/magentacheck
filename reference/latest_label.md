# Most recent labels of a model under data/

The most recent label holding the whole grid, followed by any more
recent label that holds only some grid groups (`groups` in its
`meta.yml`), oldest first, whose rows replace those groups' (see
`read_label()`). For magenta, only labels holding runs in `config`:
"default" for magenta as it is, or a configuration in `params.yml`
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
