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
magenta **8a3e5ed** against malariasimulation **3.0.0**, configuration parity_imos (individual mosquitoes): 36 claims, 0 pass, 0 open, 0 fail, 0 reported, 36 untested.

The second column is the verdict against configuration parity (mosquito ODE).

| | | Claim | Criterion | Measured |
|---|---|---|---|---|
| untested | **FAIL** | [realised-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir) | equivalent within 2% at every EIR | scenarios not yet run |
| untested | **FAIL** | [kappa](https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa) | equivalent within 2% at every EIR | scenarios not yet run |
| untested | pass | [mosquito-density](https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density) | equivalent within 1% at every EIR | scenarios not yet run |
| untested | **FAIL** | [sporozoite-rate](https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate) | equivalent within 3% at every EIR | scenarios not yet run |
| untested | **FAIL** | [pfpr-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir) | equivalent within 2% at every EIR | scenarios not yet run |
| untested | **FAIL** | [clinical-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all) | equivalent within 3% at every EIR | scenarios not yet run |
| untested | **FAIL** | [clinical-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5) | equivalent within 3% at every EIR | scenarios not yet run |
| untested | pass | [severe-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all) | equivalent within 5% at every EIR | scenarios not yet run |
| untested | untested | [infections-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-all) | equivalent within 3% at every EIR | scenarios not yet run |
| untested | untested | [treated-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#treated-all) | equivalent within 3% at every EIR | scenarios not yet run |
| untested | pass | [severe-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5) | equivalent within 5% at every EIR | scenarios not yet run |
| untested | **FAIL** | [prevalence-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | untested | [infections-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-age) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | untested | [clinical-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | untested | [severe-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-age) | equivalent within 10% in every age band at every EIR | scenarios not yet run |
| untested | **FAIL** | [states-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age) | equivalent within 5% in every band and state holding at least 1% of the band, at every EIR | scenarios not yet run |
| untested | **FAIL** | [age-structure](https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure) | share of the population in each age band equivalent within 1% at every EIR | scenarios not yet run |
| untested | pass | [immunity-ib](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | **FAIL** | [immunity-ica](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | pass | [immunity-icm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm) | equivalent within 5% in the 0-1 and 1-2 bands at every EIR | scenarios not yet run |
| untested | **FAIL** | [immunity-id](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | **FAIL** | [immunity-iva](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | pass | [immunity-ivm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm) | equivalent within 5% in the 0-1 and 1-2 bands at every EIR | scenarios not yet run |
| untested | pass | [prob-infection](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | **FAIL** | [prob-clinical](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | **FAIL** | [prob-severe](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | pass | [prob-detect](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect) | equivalent within 5% in every age band at every EIR | scenarios not yet run |
| untested | untested | [treatment-coverage](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with ft = 0 and 0.8 | scenarios not yet run |
| untested | untested | [seasonal](https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with fleetcheck's seasonal profile and a Sahelian one | scenarios not yet run |
| untested | untested | [treatment-change](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-change) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64, treatment rising from 40% to 80% at year 5 | scenarios not yet run |
| untested | untested | [population-size](https://ojwatson.github.io/magentacheck/articles/evidence.html#population-size) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64 with 10,000 people | scenarios not yet run |
| untested | untested | [intervention-impact](https://ojwatson.github.io/magentacheck/articles/evidence.html#intervention-impact) | none, the reductions are reported, not tested | scenarios not yet run |
| untested | **FAIL** | [replicate-spread](https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread) | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | scenarios not yet run |
| untested | **FAIL** | [burn-in](https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in) | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR | scenarios not yet run |
| untested | untested | [seed-reproducible](https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible) | identical outputs from two runs with the same seed | needs a repeat run of one scenario with the same seed |
| untested | **FAIL** | [speed](https://ojwatson.github.io/magentacheck/articles/evidence.html#speed) | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation's at every EIR | scenarios not yet run |
<!-- END scoreboard -->

## Use

Runs go on the DIDE cluster; mount the share first. The scripts in `analysis/` are run
interactively, in order (`analysis/README.md`):

1. `01_malariasimulation_bank.R` makes the malariasimulation bank, once per release.
2. `02_magenta.R` runs magenta at a commit over the same grid.
3. `03_compare.R` writes the scoreboard and publishes the evidence site.

Both simulators read the same `params.yml` and `grid.csv`.

| Folder | What |
|---|---|
| `analysis/` | the run code for both models and the three scripts |
| `R/` | collecting runs, comparison statistics, claims evaluation, plots |
| `data/` | summaries per label: `ms-<version>` (bank), `magenta-<sha7>` |
| `report/` | the scoreboard as a table |
| `vignettes/` | the evidence page, one section and figures per claim |
