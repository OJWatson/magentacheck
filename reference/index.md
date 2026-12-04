# Package index

## Claims

<!-- end list -->

  - `read_claims()` : Read the claims register
  - `evaluate_claims()` `evaluate_claim()` : Evaluate every claim for
    one magenta label against the bank
  - `latest_label()` : Most recent label of a model under data/
  - `scoreboard_md()` : Render the scoreboard
  - `claim_md()` : Evidence section for one claim
  - `replace_block()` : Replace a generated block in a file
  - `plot_cells()` : Plot the cells behind a band claim
  - `plot_series()` : Plot whole-population metrics through time in both
    models

## Comparison statistics

<!-- end list -->

  - `compare_cells()` : Compare magenta replicates with the bank, cell
    by cell
  - `outside_rates()` `outside_band()` `replicate_band()` `BAND_K`
    `SE_K` : Replicate band and held-out replicate rule
  - `rep_matrix()` : Replicates as a matrix
  - `spread_ratio()` : Between-replicate spread check
  - `window_drift()` : Drift over the comparison window

## Stored runs

<!-- end list -->

  - `collect_runs()` `summarise_run()` : Summarise raw run files into
    the stored tables
  - `write_label()` `read_label()` : Write and read the stored tables
    for one label
  - `mc_root()` : Repository root
  - `CHUNK_DAYS` `WINDOW` `BANDS` `BAND_METRICS` `REFERENCE` : Constants
    shared by the run, collect and compare code
