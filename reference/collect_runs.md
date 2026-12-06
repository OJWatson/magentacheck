# Summarise raw run files into the stored tables

Reads the per-run rds files written by `analysis/functions.R` (one per
scenario, model and replicate) and returns the three tables stored under
`data/<label>/`: `reps` (window mean of every metric per replicate),
`timeseries` (whole-population metrics per 73-day period) and `runs`
(seed, runtime, host per run).

## Usage

``` r
collect_runs(files, window = WINDOW)

summarise_run(r, window = WINDOW)
```

## Arguments

  - files:
    
    Paths to run rds files.

  - window:
    
    Years averaged over, after burn-in.

  - r:
    
    One run as read from its rds.

## Details

malariasimulation has no prophylaxis state: a treated person returns to
S and is protected there. magenta holds them in P, so its S is reported
as S + P.
