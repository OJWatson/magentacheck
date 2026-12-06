# Replicate band and held-out replicate rate

fleetcheck's description of how often a single run falls outside the
other model's spread. Each cell has a band from the bank's replicates:
median +/- `k` SD (1.28 SD is the 10-90% interval of a normal). About a
fifth of cells fall outside by construction, so each bank replicate in
turn is held out and scored against the band of the others, which gives
the share of cells a run of malariasimulation itself falls outside. Each
magenta replicate is scored against the same held-out bands. At 100,000
people the band is narrow, so this rate shows how detectable a
difference is, not how large it is (see `equivalence()`).

## Usage

``` r
outside_rates(ref, cand, tol = 0, k = BAND_K)

outside_band(x, ref, tol = 0, k = BAND_K)

replicate_band(ref, tol = 0, k = BAND_K)

BAND_K

SE_K
```

## Arguments

  - ref:
    
    Matrix of bank replicates, one row per replicate, one column per
    cell.

  - cand:
    
    Matrix of magenta replicates in the same cells (or one vector).

  - tol:
    
    Relative widening of the band (0.02 = 2% of the median).

  - k:
    
    Half-width of the band in SD.

  - x:
    
    Values to test, one per cell.

## Value

`outside_rates()`: `candidate` (each magenta replicate's share of cells
outside, averaged over the held-out bands) and `held_out` (each bank
replicate's share).
