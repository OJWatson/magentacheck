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

<!-- BEGIN scoreboard -->
magenta **8a3e5ed** against malariasimulation **3.0.0** (parity configuration): 30 claims, 19 pass, 0 open, 7 fail, 4 untested.

| | Claim | Criterion | Measured |
|---|---|---|---|
| pass | [realised-eir](articles/evidence.html#realised-eir) | within 2% at every EIR | 8 of 8 cells agree; largest -2.2% (SE 0.8%) at eir0.5 (8 of 9 scenarios run) |
| pass | [kappa](articles/evidence.html#kappa) | within 2% at every EIR | 8 of 8 cells agree; largest -1.9% (SE 0.8%) at eir0.5 (8 of 9 scenarios run) |
| pass | [mosquito-density](articles/evidence.html#mosquito-density) | within 1% at every EIR | 8 of 8 cells agree; largest -0.4% (SE 0.0%) at eir64 (8 of 9 scenarios run) |
| pass | [sporozoite-rate](articles/evidence.html#sporozoite-rate) | within 3% at every EIR | 8 of 8 cells agree; largest -2.0% (SE 0.8%) at eir0.5 (8 of 9 scenarios run) |
| pass | [pfpr-eir](articles/evidence.html#pfpr-eir) | within 2% at every EIR | 8 of 8 cells agree; largest -2.7% (SE 0.7%) at eir0.5 (8 of 9 scenarios run) |
| pass | [clinical-all](articles/evidence.html#clinical-all) | within 3% at every EIR | 8 of 8 cells agree; largest +3.2% (SE 0.3%) at eir64 (8 of 9 scenarios run) |
| pass | [clinical-u5](articles/evidence.html#clinical-u5) | within 3% at every EIR | 8 of 8 cells agree; largest -3.2% (SE 0.8%) at eir0.5 (8 of 9 scenarios run) |
| pass | [severe-all](articles/evidence.html#severe-all) | within 5% at every EIR | 8 of 8 cells agree; largest +3.7% (SE 0.5%) at eir32 (8 of 9 scenarios run) |
| pass | [severe-u5](articles/evidence.html#severe-u5) | within 5% at every EIR | 8 of 8 cells agree; largest +3.3% (SE 0.4%) at eir32 (8 of 9 scenarios run) |
| pass | [prevalence-age](articles/evidence.html#prevalence-age) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -7.7% (SE 1.6%) at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [clinical-age](articles/evidence.html#clinical-age) | within 10% in every age band at every EIR | 64 of 64 cells agree; largest +10.8% (SE 1.5%) at 40+, eir64 (8 of 9 scenarios run) |
| **FAIL** | [states-age](articles/evidence.html#states-age) | within 5% in every band and state holding at least 1% of the band, at every EIR | 188 of 203 cells agree; largest -15.4% (SE 0.2%) at S, 1-2, eir64 (8 of 9 scenarios run) |
| **FAIL** | [age-structure](articles/evidence.html#age-structure) | share of the population in each age band within 1% at every EIR | 60 of 64 cells agree; largest -2.0% (SE 0.3%) at 40+, eir4 (8 of 9 scenarios run) |
| pass | [immunity-ib](articles/evidence.html#immunity-ib) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -4.9% (SE 0.7%) at 15-20, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-ica](articles/evidence.html#immunity-ica) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -7.4% (SE 1.6%) at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-icm](articles/evidence.html#immunity-icm) | within 5% in the 0-1 and 1-2 bands at every EIR | 16 of 16 cells agree; largest -2.2% (SE 0.6%) at 1-2, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-id](articles/evidence.html#immunity-id) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -7.3% (SE 1.6%) at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-iva](articles/evidence.html#immunity-iva) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -7.3% (SE 1.6%) at 0-1, eir0.5 (8 of 9 scenarios run) |
| pass | [immunity-ivm](articles/evidence.html#immunity-ivm) | within 5% in the 0-1 and 1-2 bands at every EIR | 16 of 16 cells agree; largest -2.3% (SE 0.5%) at 1-2, eir0.5 (8 of 9 scenarios run) |
| pass | [prob-infection](articles/evidence.html#prob-infection) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest +0.8% (SE 0.1%) at 5-10, eir64 (8 of 9 scenarios run) |
| **FAIL** | [prob-clinical](articles/evidence.html#prob-clinical) | within 5% in every age band at every EIR | 61 of 64 cells agree; largest -6.7% (SE 0.7%) at 15-20, eir64 (8 of 9 scenarios run) |
| **FAIL** | [prob-severe](articles/evidence.html#prob-severe) | within 5% in every age band at every EIR | 56 of 64 cells agree; largest -16.7% (SE 1.9%) at 15-20, eir64 (8 of 9 scenarios run) |
| pass | [prob-detect](articles/evidence.html#prob-detect) | within 5% in every age band at every EIR | 64 of 64 cells agree; largest -0.5% (SE 0.1%) at 20-40, eir32 (8 of 9 scenarios run) |
| untested | [treatment-coverage](articles/evidence.html#treatment-coverage) | PfPR2-10 and clinical incidence within 3% at EIR 1, 8 and 64 with ft = 0 and 0.8 | scenarios not yet run |
| untested | [seasonal](articles/evidence.html#seasonal) | PfPR2-10 and clinical incidence within 3% at EIR 1, 8 and 64 with a seasonal profile | scenarios not yet run |
| untested | [intervention-impact](articles/evidence.html#intervention-impact) | relative reduction from the counterfactual within 3 percentage points at EIR 8 and 64 | ITN and IRS parameters not yet matched between the models (see DESIGN.md) |
| **FAIL** | [replicate-spread](articles/evidence.html#replicate-spread) | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | SD ratio 0.16 to 2.25; outside the 95% interval in 7 of 32 cells (8 of 9 scenarios run) |
| **FAIL** | [burn-in](articles/evidence.html#burn-in) | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR | 31 of 32 cells flat; largest +0.95%/yr (sev_all, eir0.5) (8 of 9 scenarios run) |
| untested | [seed-reproducible](articles/evidence.html#seed-reproducible) | identical outputs from two runs with the same seed | needs a repeat run of one scenario with the same seed |
| **FAIL** | [speed](articles/evidence.html#speed) | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation's at every EIR | magenta takes 0.24x to 2.38x malariasimulation's time per run; 4 to 44 min (8 of 9 scenarios run) |
<!-- END scoreboard -->

## Use

Runs go on the DIDE cluster. Mount the share first.

```
Rscript cluster/setup.R magenta <sha>          # hipercow root on the share, provisioned
Rscript cluster/submit.R magenta-<sha7>        # the grid, 10 replicates per scenario
Rscript cluster/collect.R magenta-<sha7>       # summaries into data/magenta-<sha7>/
Rscript report/make_scoreboard.R magenta-<sha7>
```

| Folder | What |
|---|---|
| `R/` | collecting runs, comparison statistics, claims evaluation, rendering |
| `cluster/` | run code for both models (`funs.R`) and the setup, submit and collect scripts |
| `data/` | summaries per label: `ms-<version>` (bank), `magenta-<sha7>` |
| `report/` | `make_scoreboard.R` and the scoreboard it writes |
| `vignettes/` | the evidence page, one section and figure per claim |
