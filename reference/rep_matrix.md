# Replicates as a matrix

Replicates as a matrix

## Usage

``` r
rep_matrix(x, cells)
```

## Arguments

  - x:
    
    Rows of a `reps` table for one model.

  - cells:
    
    Data frame of the cells wanted (`scenario, metric, band`).

## Value

Matrix with one row per replicate and one column per row of `cells`.
