# Render the scoreboard

Render the scoreboard

## Usage

``` r
scoreboard_md(
  ev,
  claims = read_claims(),
  link_prefix = "articles/evidence.html"
)
```

## Arguments

  - ev:
    
    Output of `evaluate_claims()`.

  - claims:
    
    The register, from `read_claims()`.

  - link\_prefix:
    
    Prefix for links to each claim's evidence section.
