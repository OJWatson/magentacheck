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
magenta **1466b16** against malariasimulation **3.0.0**, configuration parity (mosquito ODE): 36 claims, 7 pass, 0 open, 27 fail, 1 reported, 1 untested.

The second column is the verdict against configuration parity_imos (individual mosquitoes).

| | | Claim | Criterion | Measured |
|---|---|---|---|---|
| **FAIL** | **FAIL** | [realised-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir) | equivalent within 2% at every EIR | equivalent within 2% in 8 of 9 cells, different in 0; median difference 0.8%, largest -2.0% at eir0.5; a magenta run is outside malariasimulation's replicate band in 47% of cells, a malariasimulation run in 22% |
| **FAIL** | **FAIL** | [kappa](https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa) | equivalent within 2% at every EIR | equivalent within 2% in 8 of 9 cells, different in 0; median difference 0.7%, largest -1.7% at eir0.5; a magenta run is outside malariasimulation's replicate band in 41% of cells, a malariasimulation run in 23% |
| pass | pass | [mosquito-density](https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density) | equivalent within 1% at every EIR | equivalent within 1% in 9 of 9 cells, different in 0; median difference 0.2%, largest -0.4% at eir64; a magenta run is outside malariasimulation's replicate band in 78% of cells, a malariasimulation run in 23% |
| **FAIL** | **FAIL** | [sporozoite-rate](https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate) | equivalent within 3% at every EIR | equivalent within 3% in 8 of 9 cells, different in 0; median difference 0.5%, largest -1.8% at eir0.5; a magenta run is outside malariasimulation's replicate band in 30% of cells, a malariasimulation run in 23% |
| **FAIL** | **FAIL** | [pfpr-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir) | equivalent within 2% at every EIR | equivalent within 2% in 8 of 9 cells, different in 0; median difference 1.0%, largest -1.6% at eir0.5; a magenta run is outside malariasimulation's replicate band in 63% of cells, a malariasimulation run in 26% |
| **FAIL** | **FAIL** | [clinical-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all) | equivalent within 3% at every EIR | equivalent within 3% in 7 of 9 cells, different in 1; median difference 1.6%, largest +4.1% at eir128; a magenta run is outside malariasimulation's replicate band in 70% of cells, a malariasimulation run in 30% |
| **FAIL** | **FAIL** | [clinical-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5) | equivalent within 3% at every EIR | equivalent within 3% in 7 of 9 cells, different in 1; median difference 1.3%, largest +3.9% at eir128; a magenta run is outside malariasimulation's replicate band in 60% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [severe-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all) | equivalent within 5% at every EIR | equivalent within 5% in 7 of 9 cells, different in 0; median difference 1.6%, largest +5.3% at eir128; a magenta run is outside malariasimulation's replicate band in 54% of cells, a malariasimulation run in 29% |
| **FAIL** | **FAIL** | [infections-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-all) | equivalent within 3% at every EIR | equivalent within 3% in 5 of 9 cells, different in 4; median difference 2.1%, largest +24.6% at eir128; a magenta run is outside malariasimulation's replicate band in 77% of cells, a malariasimulation run in 28% |
| **FAIL** | **FAIL** | [treated-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#treated-all) | equivalent within 3% at every EIR | equivalent within 3% in 7 of 9 cells, different in 1; median difference 1.5%, largest +4.1% at eir128; a magenta run is outside malariasimulation's replicate band in 73% of cells, a malariasimulation run in 29% |
| **FAIL** | **FAIL** | [severe-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5) | equivalent within 5% at every EIR | equivalent within 5% in 6 of 9 cells, different in 0; median difference 2.0%, largest +4.7% at eir128; a magenta run is outside malariasimulation's replicate band in 57% of cells, a malariasimulation run in 22% |
| **FAIL** | **FAIL** | [prevalence-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 65 of 72 cells, different in 1; median difference 0.8%, largest -6.5% at 1-2, eir128; a magenta run is outside malariasimulation's replicate band in 54% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [infections-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-age) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 48 of 72 cells, different in 18; median difference 2.6%, largest +29.6% at 40+, eir128; a magenta run is outside malariasimulation's replicate band in 66% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [clinical-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 55 of 72 cells, different in 7; median difference 2.3%, largest +15.2% at 40+, eir128; a magenta run is outside malariasimulation's replicate band in 66% of cells, a malariasimulation run in 28% |
| **FAIL** | **FAIL** | [severe-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-age) | equivalent within 10% in every age band at every EIR | equivalent within 10% in 39 of 72 cells, different in 3; median difference 3.6%, largest +38.7% at 40+, eir128; a magenta run is outside malariasimulation's replicate band in 33% of cells, a malariasimulation run in 28% |
| **FAIL** | **FAIL** | [states-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age) | equivalent within 5% in every band and state holding at least 1% of the band, at every EIR | equivalent within 5% in 205 of 233 cells, different in 9; median difference 1.1%, largest +11.7% at S, 1-2, eir128; a magenta run is outside malariasimulation's replicate band in 60% of cells, a malariasimulation run in 26% |
| pass | **FAIL** | [age-structure](https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure) | share of the population in each age band equivalent within 1% at every EIR | equivalent within 1% in 68 of 72 cells, different in 0; median difference 0.1%, largest +0.8% at 40+, eir0.5; a magenta run is outside malariasimulation's replicate band in 26% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [immunity-ib](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 66 of 72 cells, different in 1; median difference 2.3%, largest -5.3% at 20-40, eir128; a magenta run is outside malariasimulation's replicate band in 72% of cells, a malariasimulation run in 28% |
| **FAIL** | **FAIL** | [immunity-ica](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 60 of 72 cells, different in 2; median difference 1.5%, largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation's replicate band in 58% of cells, a malariasimulation run in 28% |
| pass | **FAIL** | [immunity-icm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm) | equivalent within 5% in the 0-1 and 1-2 bands at every EIR | equivalent within 5% in 18 of 18 cells, different in 0; median difference 0.5%, largest -2.3% at 0-1, eir0.5; a magenta run is outside malariasimulation's replicate band in 53% of cells, a malariasimulation run in 31% |
| **FAIL** | **FAIL** | [immunity-id](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 58 of 72 cells, different in 6; median difference 1.7%, largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation's replicate band in 60% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [immunity-iva](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 58 of 72 cells, different in 6; median difference 1.7%, largest -6.9% at 0-1, eir8; a magenta run is outside malariasimulation's replicate band in 60% of cells, a malariasimulation run in 27% |
| pass | **FAIL** | [immunity-ivm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm) | equivalent within 5% in the 0-1 and 1-2 bands at every EIR | equivalent within 5% in 18 of 18 cells, different in 0; median difference 0.4%, largest -2.4% at 0-1, eir0.5; a magenta run is outside malariasimulation's replicate band in 40% of cells, a malariasimulation run in 31% |
| pass | **FAIL** | [prob-infection](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 72 of 72 cells, different in 0; median difference 0.1%, largest +0.7% at 5-10, eir64; a magenta run is outside malariasimulation's replicate band in 56% of cells, a malariasimulation run in 26% |
| **FAIL** | **FAIL** | [prob-clinical](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 62 of 72 cells, different in 5; median difference 0.4%, largest -8.3% at 40+, eir128; a magenta run is outside malariasimulation's replicate band in 67% of cells, a malariasimulation run in 28% |
| **FAIL** | **FAIL** | [prob-severe](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 47 of 72 cells, different in 11; median difference 1.4%, largest -12.7% at 20-40, eir64; a magenta run is outside malariasimulation's replicate band in 66% of cells, a malariasimulation run in 27% |
| pass | pass | [prob-detect](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect) | equivalent within 5% in every age band at every EIR | equivalent within 5% in 72 of 72 cells, different in 0; median difference 0.0%, largest -0.5% at 20-40, eir32; a magenta run is outside malariasimulation's replicate band in 64% of cells, a malariasimulation run in 27% |
| **FAIL** | **FAIL** | [treatment-coverage](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with ft = 0 and 0.8 | equivalent within 3% in 10 of 12 cells, different in 2; median difference 1.6%, largest -4.5% at pfpr_2_10, eir1_ft80; a magenta run is outside malariasimulation's replicate band in 68% of cells, a malariasimulation run in 26% |
| **FAIL** | **FAIL** | [seasonal](https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with fleetcheck's seasonal profile and a Sahelian one | equivalent within 3% in 2 of 12 cells, different in 4; median difference 3.1%, largest -7.5% at pfpr_2_10, eir64_sahel; a magenta run is outside malariasimulation's replicate band in 85% of cells, a malariasimulation run in 32% |
| **FAIL** | **FAIL** | [treatment-change](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-change) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64, treatment rising from 40% to 80% at year 5 | equivalent within 3% in 3 of 4 cells, different in 0; median difference 1.3%, largest -2.7% at pfpr_2_10, eir64_ftstep; a magenta run is outside malariasimulation's replicate band in 82% of cells, a malariasimulation run in 25% |
| **FAIL** | **FAIL** | [population-size](https://ojwatson.github.io/magentacheck/articles/evidence.html#population-size) | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64 with 10,000 people | equivalent within 3% in 2 of 4 cells, different in 0; median difference 1.3%, largest +3.0% at clin_all, eir64_n1e4; a magenta run is outside malariasimulation's replicate band in 58% of cells, a malariasimulation run in 42% |
| reported | reported | [intervention-impact](https://ojwatson.github.io/magentacheck/articles/evidence.html#intervention-impact) | none, the reductions are reported, not tested | reductions in magenta are -58 to -6 percentage points from malariasimulation's over 24 cells; furthest for sev_all at eir64_itn_irs, 27% against 85% |
| pass | pass | [replicate-spread](https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread) | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | SD ratio 0.51 to 1.98; outside the 95% interval in 0 of 36 cells |
| **FAIL** | **FAIL** | [burn-in](https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in) | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR | magenta flat in 35 of 36 cells, largest +1.09%/yr (sev_all, eir4); malariasimulation flat in 35, largest +1.61%/yr (sev_all, eir0.5) |
| untested | untested | [seed-reproducible](https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible) | identical outputs from two runs with the same seed | needs a repeat run of one scenario with the same seed |
| **FAIL** | pass | [speed](https://ojwatson.github.io/magentacheck/articles/evidence.html#speed) | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation's at every EIR | magenta takes 0.38x to 6.34x malariasimulation's time per run; 4 to 94 min |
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
