# Evaluate every claim for one magenta label against the bank

Scenarios where malariasimulation, over all its replicates, is different
from the requested EIR (the target test) are left out of the
equivalence, spread and drift claims, so every run is scored on the same
cells.

## Usage

``` r
evaluate_claims(
  candidate = latest_label("magenta"),
  reference = latest_label("ms"),
  config = REFERENCE[["config"]],
  claims = read_claims(),
  candidate_config = "default"
)

evaluate_claim(cl, dat)
```

## Arguments

  - candidate:
    
    Label under `data/` of the magenta runs, e.g. `magenta-8a3e5ed`. The
    reference label scores malariasimulation against itself, its odd
    replicates against its even ones (5 against 5, so a conservative
    yardstick of what noise alone gives).

  - reference:
    
    Label of the malariasimulation bank.

  - config:
    
    Bank configuration compared against.

  - candidate\_config:
    
    magenta configuration (`params.yml` magenta\_configs), or "default"
    for magenta as it is.

  - cl:
    
    One claim.

  - dat:
    
    Data list built by `evaluate_claims()`.

## Value

A data frame with one row per claim (`id, section, status, measured`,
and the pooled difference `d, d_lo, d_hi, tau` with `underpowered`),
with the per-cell results for each claim in attribute `cells`.
