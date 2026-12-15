# Render the scoreboard

The totals for each run, then a table with one row per claim: its
criterion in short, and for magenta, magenta aligned and ms v ms the
verdict with the pooled difference from malariasimulation under it.

## Usage

``` r
scoreboard_md(
  ev,
  claims = read_claims(),
  link_prefix = "articles/evidence.html",
  aligned = NULL,
  self = NULL,
  criterion = TRUE
)
```

## Arguments

  - ev:
    
    Output of `evaluate_claims()` for magenta as it is.

  - claims:
    
    The register, from `read_claims()`.

  - link\_prefix:
    
    Prefix for links to each claim's evidence section.

  - aligned:
    
    Output of `evaluate_claims()` for magenta aligned with
    malariasimulation, or NULL.

  - self:
    
    Output of `evaluate_claims()` for malariasimulation against itself
    (ms v ms), or NULL.

  - criterion:
    
    If TRUE, a column with each claim's criterion in short.
