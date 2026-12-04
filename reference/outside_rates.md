# Replicate band and held-out replicate rule

The rule fleetcheck uses, with magenta's replicate mean as the
candidate. Each cell has a band from the bank's replicates: median +/-
`k` SD (1.28 SD is the 10-90% interval of a normal).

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
    
    magenta's value in each cell (its mean over replicates).

  - tol:
    
    Relative tolerance allowed to magenta (0.02 = 2% of the median), one
    value or one per cell.

  - k:
    
    Half-width of the band in SD.

  - x:
    
    Values to test, one per cell.

## Value

`outside_rates()`: `candidate` (magenta's share of cells outside, the
median over the held-out bands) and `held_out` (each replicate's share).

## Details

No single replicate is inside every band (about a fifth of cells fall
outside by construction), so a claim is judged against what the bank's
own replicates do. Each replicate in turn is held out and scored against
the band of the others, which gives the share of cells a run of
malariasimulation itself falls outside. magenta is scored against the
same bands, widened by the claim's tolerance either side (the difference
that would not matter in use), and passes when it is outside in no
greater a share of cells than the best held-out replicate.
