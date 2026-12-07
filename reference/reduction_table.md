# Reductions after an intervention in the four runs

Reductions after an intervention in the four runs

## Usage

``` r
reduction_table(
  labels,
  test,
  grid = utils::read.csv(file.path(mc_root(), "grid.csv"))
)
```

## Arguments

  - test:
    
    A `report` claim's test.

## Value

One row per scenario and metric, one column per run, in %.
