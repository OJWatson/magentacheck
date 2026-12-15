# Package index

## Claims

<!-- end list -->

  - `read_claims()` : Read the claims register
  - `evaluate_claims()` `evaluate_claim()` : Evaluate every claim for
    one magenta label against the bank
  - `write_scoreboard()` : Write the scoreboard
  - `latest_label()` : Most recent label of a model under data/
  - `scoreboard_md()` : Render the scoreboard
  - `claim_md()` : Evidence section for one claim
  - `replace_block()` : Replace a generated block in a file
  - `plot_values()` : Plot the values behind a claim in the four runs
  - `plot_cells()` : Plot the cells behind an equivalence claim
  - `plot_target()` : Plot realised against requested EIR
  - `plot_series()` : Plot whole-population metrics through time in the
    four runs
  - `reduction_table()` : Reductions after an intervention in the four
    runs
  - `site_labels()` : Labels of the four runs on the site
  - `model_rows()` : Stored values of the four runs

## Comparison statistics

<!-- end list -->

  - `compare_cells()` : Compare magenta replicates with the bank, cell
    by cell
  - `equivalence()` : Equivalence of magenta and malariasimulation in
    each cell
  - `pool_cells()` `claim_verdict()` : Pool a claim's cells into one
    verdict
  - `outside_rates()` `outside_band()` `replicate_band()` `BAND_K` :
    Replicate band and held-out replicate rate
  - `rep_matrix()` : Replicates as a matrix
  - `spread_ratio()` `spread_pool()` : Between-replicate spread check
  - `window_halves()` : Means over the two halves of the comparison
    window

## Stored runs

<!-- end list -->

  - `collect_runs()` `summarise_run()` : Summarise raw run files into
    the stored tables
  - `write_label()` `read_label()` : Write and read the stored tables
    for one label
  - `mc_root()` : Repository root
  - `CHUNK_DAYS` `WINDOW` `BANDS` `BAND_METRICS` `REFERENCE` `CONFIGS`
    `MODEL_COLOURS` : Constants shared by the run, collect and compare
    code
