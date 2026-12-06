# Write the scoreboard

Evaluates the register for one magenta label against the bank and writes
`report/scoreboard.csv` and the scoreboard block in `README.md`.

## Usage

``` r
write_scoreboard(
  candidate = latest_label("magenta"),
  check = FALSE,
  root = mc_root()
)
```

## Arguments

  - candidate:
    
    magenta label under `data/`; the most recent by default.

  - check:
    
    If TRUE, writes nothing and stops if either file is stale.

## Value

The evaluated claims, invisibly.
