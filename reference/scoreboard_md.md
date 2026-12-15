# Render the scoreboard

Render the scoreboard

## Usage

``` r
scoreboard_md(
  ev,
  claims = read_claims(),
  link_prefix = "articles/evidence.html",
  aligned = NULL,
  self = NULL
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
