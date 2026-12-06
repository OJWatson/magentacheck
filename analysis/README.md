# Analysis

Run from the repo root, in order, interactively. 01 and 02 run on the DIDE cluster
(hipercow) and write summaries into `data/`; 03 needs only `data/`.

| Script | What |
|---|---|
| `functions.R` | run code for one scenario of either model, sourced by the cluster tasks |
| `01_malariasimulation_bank.R` | the malariasimulation bank, once per release: hipercow root, submit, collect into `data/ms-<version>/` |
| `02_magenta.R` | magenta at one commit, the routine step: hipercow root, submit, collect into `data/magenta-<sha7>/` |
| `03_compare.R` | scoreboard (`README.md`, `report/scoreboard.csv`) and the evidence site |

Both simulators read `params.yml` (versions, outputs, seeds, malariasimulation
configurations, seasonality, nets and spraying) and `grid.csv` (the scenarios). Task
ids are saved on the share in each label's hipercow root as `ids_<date>.rds`, and the
raw run files stay there in `results/`.
