# magentacheck

How closely does [magenta](https://github.com/OJWatson/magenta) reproduce
[malariasimulation](https://github.com/mrc-ide/malariasimulation) for *P. falciparum*?

This repo holds a register of claims (`claims.yml`), each with a criterion, a measured
value and a verdict. A bank of malariasimulation runs over a grid of scenarios
(`grid.csv`) is made once per malariasimulation release. magenta is run over the same
grid at any commit and compared with the bank. Both models are stochastic, so each
criterion allows for the spread between replicates. The approach follows Pete Winskill's
[fleetcheck](https://pwinskill.github.io/fleetcheck/). `DESIGN.md` covers the grid,
parity settings, storage and criteria.

This checks that one model reproduces the other. It does not validate either model
against data.

## Scoreboard

Each claim links to its figures on the [evidence page](https://ojwatson.github.io/magentacheck/articles/evidence.html).

<!-- BEGIN scoreboard -->
magenta **8a3e5ed** against malariasimulation **3.0.0** (parity configuration): 30 claims, 21 pass, 2 open, 3 fail, 0 reported, 4 untested.

| | Claim | Criterion | Measured |
|---|---|---|---|
| pass | [realised-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir) | inside the replicate band (2%) at every EIR | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.2% at eir0.5 (8 of 9 scenarios run) |
| pass | [kappa](https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa) | inside the replicate band (2%) at every EIR | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -1.9% at eir0.5 (8 of 9 scenarios run) |
| pass | [mosquito-density](https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density) | inside the replicate band (1%) at every EIR | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -0.4% at eir64 (8 of 9 scenarios run) |
| pass | [sporozoite-rate](https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate) | inside the replicate band (3%) at every EIR | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.0% at eir0.5 (8 of 9 scenarios run) |
| pass | [pfpr-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir) | inside the replicate band (2%) at every EIR | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.7% at eir0.5 (8 of 9 scenarios run) |
| pass | [clinical-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all) | inside the replicate band (3%) at every EIR | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure +3.2% at eir64 (8 of 9 scenarios run) |
| pass | [clinical-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5) | inside the replicate band (3%) at every EIR | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -3.2% at eir0.5 (8 of 9 scenarios run) |
| pass | [severe-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all) | inside the replicate band (5%) at every EIR | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure +3.7% at eir32 (8 of 9 scenarios run) |
| pass | [severe-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5) | inside the replicate band (5%) at every EIR | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 31.2% for the median one; largest departure +3.3% at eir32 (8 of 9 scenarios run) |
| pass | [prevalence-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 14.1% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -7.7% at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [clinical-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age) | inside the replicate band (10%) in every age band at every EIR | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.8% for the median one; largest departure +10.8% at 40+, eir64 (8 of 9 scenarios run) |
| pass | [states-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age) | inside the replicate band (5%) in every band and state holding at least 1% of the band, at every EIR | outside in 1.0% of 203 cells, against 20.2% for the closest of the 10 malariasimulation replicates and 25.1% for the median one; largest departure -8.5% at A, 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [age-structure](https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure) | share of the population in each age band inside the replicate band (1%) at every EIR | outside in 1.6% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -2.0% at 40+, eir4 (8 of 9 scenarios run) |
| pass | [immunity-ib](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -4.9% at 15-20, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-ica](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 15.6% for the closest of the 10 malariasimulation replicates and 27.3% for the median one; largest departure -7.4% at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-icm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm) | inside the replicate band (5%) in the 0-1 and 1-2 bands at every EIR | outside in 0.0% of 16 cells, against 6.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.2% at 1-2, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-id](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 24.2% for the median one; largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-iva](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-ivm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm) | inside the replicate band (5%) in the 0-1 and 1-2 bands at every EIR | outside in 0.0% of 16 cells, against 6.2% for the closest of the 10 malariasimulation replicates and 28.1% for the median one; largest departure -2.3% at 1-2, eir0.5 (8 of 9 scenarios run) |
| pass | [prob-infection](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 27.3% for the median one; largest departure +0.8% at 5-10, eir64 (8 of 9 scenarios run) |
| open | [prob-clinical](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical) | inside the replicate band (5%) in every age band at every EIR | outside in 3.1% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -6.7% at 15-20, eir64 (8 of 9 scenarios run) |
| open | [prob-severe](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe) | inside the replicate band (5%) in every age band at every EIR | outside in 7.8% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -16.7% at 15-20, eir64 (8 of 9 scenarios run) |
| pass | [prob-detect](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect) | inside the replicate band (5%) in every age band at every EIR | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -0.5% at 20-40, eir32 (8 of 9 scenarios run) |
| untested | [treatment-coverage](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage) | PfPR2-10 and clinical incidence inside the replicate band (3%) at EIR 1, 8 and 64 with ft = 0 and 0.8 | scenarios not yet run |
| untested | [seasonal](https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal) | PfPR2-10 and clinical incidence inside the replicate band (3%) at EIR 1, 8 and 64 with fleetcheck's seasonal profile | scenarios not yet run |
| untested | [intervention-impact](https://ojwatson.github.io/magentacheck/articles/evidence.html#intervention-impact) | none, the reductions are reported, not tested | scenarios not yet run |
| **FAIL** | [replicate-spread](https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread) | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | SD ratio 0.16 to 2.25; outside the 95% interval in 7 of 32 cells (8 of 9 scenarios run) |
| **FAIL** | [burn-in](https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in) | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR | 31 of 32 cells flat; largest +0.95%/yr (sev_all, eir0.5) (8 of 9 scenarios run) |
| untested | [seed-reproducible](https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible) | identical outputs from two runs with the same seed | needs a repeat run of one scenario with the same seed |
| **FAIL** | [speed](https://ojwatson.github.io/magentacheck/articles/evidence.html#speed) | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation's at every EIR | magenta takes 0.24x to 2.38x malariasimulation's time per run; 4 to 44 min (8 of 9 scenarios run) |
<!-- END scoreboard -->

## Use

Runs go on the DIDE cluster. Mount the share first.

```
Rscript cluster/setup.R magenta <sha>          # hipercow root on the share, provisioned
Rscript cluster/submit.R magenta-<sha7>        # the grid, 10 replicates per scenario
Rscript cluster/collect.R magenta-<sha7>       # summaries into data/magenta-<sha7>/
Rscript report/make_scoreboard.R magenta-<sha7>
Rscript -e 'pkgdown::deploy_to_branch(install = TRUE)'  # evidence site, to the gh-pages branch
```

| Folder | What |
|---|---|
| `R/` | collecting runs, comparison statistics, claims evaluation, rendering |
| `cluster/` | run code for both models (`funs.R`) and the setup, submit and collect scripts |
| `data/` | summaries per label: `ms-<version>` (bank), `magenta-<sha7>` |
| `report/` | `make_scoreboard.R` and the scoreboard it writes |
| `vignettes/` | the evidence page, one section and figure per claim |
