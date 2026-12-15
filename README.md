# magentacheck

How closely does [magenta](https://github.com/OJWatson/magenta) reproduce
[malariasimulation](https://github.com/mrc-ide/malariasimulation) for *P. falciparum*?

This repo holds a register of claims (`claims.yml`), each with a criterion, a measured
value and a verdict. A bank of malariasimulation runs over a grid of scenarios
(`grid.csv`) is made once per malariasimulation release. magenta is run over the same
grid at any commit and compared with the bank. Both models are stochastic, so each
criterion allows for the spread between replicates: each claim is pass, fail or
inconclusive, and malariasimulation is scored against itself (ms v ms) by the same rule
to show what noise alone gives. The approach follows Pete Winskill's
[fleetcheck](https://pwinskill.github.io/fleetcheck/). `DESIGN.md` covers the grid,
parity settings, storage and criteria.

magenta is checked twice: as it is, and aligned with malariasimulation, with
malariasimulation's five fixed biting groups and one infection draw per bitten
person-day, the two things the models do differently by design. fleet, a
deterministic twin of malariasimulation, is drawn alongside.

This checks that one model reproduces the other. It does not validate either model
against data.

## Scoreboard

Each verdict has the pooled difference from malariasimulation under it. Each claim links to its criterion, measurement and figure on the [evidence page](https://ojwatson.github.io/magentacheck/articles/evidence.html); [methods](https://ojwatson.github.io/magentacheck/articles/methods.html) says how verdicts are decided.

<!-- BEGIN scoreboard -->
37 claims against malariasimulation 3.0.0 (parity configuration, mosquito ODE; interventions from ms-3.0.0-interventions):

- **magenta** 1466b16, interventions e182b77: 15 pass, 12 fail, 9 inconclusive, 1 untested
- **magenta aligned** feaf9f6, interventions e182b77: 27 pass (2 open), 6 fail, 3 inconclusive, 1 untested
- **ms v ms**, malariasimulation's odd replicates against its even ones: 33 pass, 1 fail, 2 inconclusive, 1 untested

| Claim | magenta | aligned | ms v ms |
| :-- | :-- | :-- | :-- |
| **Requested EIR** |  |  |  |
| [eir-on-target](https://ojwatson.github.io/magentacheck/articles/evidence.html#eir-on-target) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−0.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.8%</span> |
| **Transmission** |  |  |  |
| [realised-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir) | <span class="verdict pass">pass</span><br><span class="pooled">−0.7%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−1.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [kappa](https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa) | <span class="verdict pass">pass</span><br><span class="pooled">−0.7%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.9%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [mosquito-density](https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density) | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [sporozoite-rate](https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate) | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| **Burden** |  |  |  |
| [pfpr-eir](https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir) | <span class="verdict pass">pass</span><br><span class="pooled">−1.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−1.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> |
| [clinical-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all) | <span class="verdict fail">fail</span><br><span class="pooled">+1.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [clinical-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5) | <span class="verdict fail">fail</span><br><span class="pooled">+0.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> |
| [severe-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all) | <span class="verdict pass">pass</span><br><span class="pooled">+1.8%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+1.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [infections-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-all) | <span class="verdict fail">fail</span><br><span class="pooled">+6.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> |
| [treated-all](https://ojwatson.github.io/magentacheck/articles/evidence.html#treated-all) | <span class="verdict fail">fail</span><br><span class="pooled">+1.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [severe-u5](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5) | <span class="verdict pass">pass</span><br><span class="pooled">+1.4%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.7%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.5%</span> |
| **Age profiles** |  |  |  |
| [prevalence-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age) | <span class="verdict fail">fail</span><br><span class="pooled">−1.2%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−1.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> |
| [infections-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-age) | <span class="verdict fail">fail</span><br><span class="pooled">+4.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−1.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> |
| [clinical-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age) | <span class="verdict fail">fail</span><br><span class="pooled">+1.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> |
| [severe-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-age) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">+1.9%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.8%</span> | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−0.3%</span> |
| [states-age](https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age) | <span class="verdict fail">fail</span><br><span class="pooled">−0.7%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−0.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [age-structure](https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure) | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> |
| **Immunity** |  |  |  |
| [immunity-ib](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib) | <span class="verdict fail">fail</span><br><span class="pooled">−2.2%</span> | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−2.4%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> |
| [immunity-ica](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−1.4%</span> | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−2.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> |
| [immunity-icm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm) | <span class="verdict pass">pass</span><br><span class="pooled">+0.4%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−1.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> |
| [immunity-id](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−2.1%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−3.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> |
| [immunity-iva](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−2.0%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−2.9%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [immunity-ivm](https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm) | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−1.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> |
| **Per-infection probabilities** |  |  |  |
| [prob-infection](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection) | <span class="verdict pass">pass</span><br><span class="pooled">+0.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.2%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [prob-clinical](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−0.9%</span> | <span class="verdict open">open</span><br><span class="pooled">+0.5%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [prob-severe](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe) | <span class="verdict fail">fail</span><br><span class="pooled">−2.1%</span> | <span class="verdict open">open</span><br><span class="pooled">+1.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.1%</span> |
| [prob-detect](https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect) | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.1%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| **Treatment and seasonality** |  |  |  |
| [treatment-coverage](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage) | <span class="verdict fail">fail</span><br><span class="pooled">−0.2%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−0.7%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.2%</span> |
| [seasonal](https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal) | <span class="verdict fail">fail</span><br><span class="pooled">−0.9%</span> | <span class="verdict fail">fail</span><br><span class="pooled">−2.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.0%</span> |
| [treatment-change](https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-change) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−0.3%</span> | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">−0.9%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> |
| [population-size](https://ojwatson.github.io/magentacheck/articles/evidence.html#population-size) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">+0.6%</span> | <span class="verdict pass">pass</span><br><span class="pooled">+0.4%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.4%</span> |
| **Interventions** |  |  |  |
| [intervention-reduction](https://ojwatson.github.io/magentacheck/articles/evidence.html#intervention-reduction) | <span class="verdict pass">pass</span><br><span class="pooled">−0.2 pts</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.4 pts</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1 pts</span> |
| **Stochastic behaviour** |  |  |  |
| [replicate-spread](https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread) | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">SD ×1.10</span> | <span class="verdict pass">pass</span><br><span class="pooled">SD ×0.98</span> | <span class="verdict inconclusive">inconclusive</span><br><span class="pooled">SD ×0.90 underpowered</span> |
| [burn-in](https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in) | <span class="verdict pass">pass</span><br><span class="pooled">−0.3%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.0%</span> | <span class="verdict pass">pass</span><br><span class="pooled">−0.1%</span> |
| [seed-reproducible](https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible) | <span class="verdict untested">untested</span> | <span class="verdict untested">untested</span> | <span class="verdict untested">untested</span> |
| **Speed** |  |  |  |
| [speed](https://ojwatson.github.io/magentacheck/articles/evidence.html#speed) | <span class="verdict pass">pass</span><br><span class="pooled">0.27–0.91×</span> | <span class="verdict pass">pass</span><br><span class="pooled">0.30–0.58×</span> | <span class="verdict fail">fail</span><br><span class="pooled">0.98–1.02×</span> |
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
| `R/` | collecting runs, comparison statistics, claims evaluation, the scoreboard and figures |
| `data/` | summaries per label: `ms-<version>` (bank), `magenta-<sha7>` |
| `report/` | the scoreboard as a table |
| `vignettes/` | the evidence page (one section and figure per claim) and the methods page |
