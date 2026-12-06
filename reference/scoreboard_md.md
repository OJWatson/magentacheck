# Render the scoreboard

Render the scoreboard

## Usage

``` r
scoreboard_md(
  ev,
  claims = read_claims(),
  link_prefix = "articles/evidence.html",
  ev_alt = NULL
)
```

## Arguments

  - ev:
    
    Output of `evaluate_claims()` against the primary configuration.

  - claims:
    
    The register, from `read_claims()`.

  - link\_prefix:
    
    Prefix for links to each claim's evidence section.

  - ev\_alt:
    
    Optional `evaluate_claims()` against the other configuration, shown
    as a second verdict column.
