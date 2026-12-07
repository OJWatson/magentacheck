# Write the scoreboard

Evaluates the register for magenta as it is and for magenta aligned with
malariasimulation against the bank, and writes `report/scoreboard.csv`
and the scoreboard block in `README.md`.

## Usage

``` r
write_scoreboard(check = FALSE, root = mc_root())
```

## Arguments

  - check:
    
    If TRUE, writes nothing and stops if either file is stale.

## Value

The evaluated claims, invisibly.
