# Evaluate every claim for one magenta label against the bank

Evaluate every claim for one magenta label against the bank

## Usage

``` r
evaluate_claims(
  candidate = latest_label("magenta"),
  reference = latest_label("ms"),
  config = REFERENCE[["config"]],
  claims = read_claims()
)

evaluate_claim(cl, dat)
```

## Arguments

  - candidate:
    
    Label under `data/` of the magenta runs, e.g. `magenta-8a3e5ed`.

  - reference:
    
    Label of the malariasimulation bank.

  - config:
    
    Bank configuration compared against.

  - cl:
    
    One claim.

  - dat:
    
    Data list built by `evaluate_claims()`.

## Value

A data frame with one row per claim (`id, section, status, measured`),
with the per-cell results for each claim in attribute `cells`.
