# Design

magentacheck measures how closely magenta reproduces malariasimulation for
*P. falciparum*. It follows [fleetcheck](https://pwinskill.github.io/fleetcheck/): a
register of claims, each with a criterion, a measured value and a verdict, a scoreboard
and evidence pages. Two things differ. Both models are stochastic, so every criterion is
judged against the replicates' spread. And the register is re-measured for each magenta
commit, so `report/make_scoreboard.R` computes the measured values and verdicts from
stored runs instead of having them typed by hand.

## Two run sets

- **The bank.** malariasimulation over the whole grid, run once per malariasimulation
  release (`data/ms-<version>/`). It is rerun only when malariasimulation changes or the
  grid grows.
- **magenta at a commit.** The same grid with the same seeds, run for any sha
  (`data/magenta-<sha7>/`). This is the routine step: run, collect, make the scoreboard.

Both run on the DIDE cluster (hipercow, `dide-windows`, R 4.5.3), one hipercow root per
label under `nas5_malaria/OJ/magentacheck/<label>/`. Only summaries come back into the
repo. Each run is 100,000 people for 10 years in 73-day periods, with 10 replicates per
scenario.

## Grid (`grid.csv`)

| Group | Scenarios | Status |
|---|---|---|
| transmission | EIR 0.5, 1, 2, 4, 8, 16, 32, 64, 128; perennial; ft 0.4 | 0.5 to 64 banked (final_140 / final_140b); 128 to run |
| treatment | EIR 1, 8, 64 × ft 0 and 0.8 | to run |
| seasonal | EIR 1, 8, 64 × one seasonal profile; ft 0.4 | profile to agree, then run |
| interventions | EIR 8, 64 × ITN 60%, IRS 60%, both, from year 5 | needs ITN/IRS parity first |

Seeds are `seed_base + rep`, plus 10,000 for the parity bank and 5,000 for the default
bank, so the two models' replicates are independent. The transmission seeds match
final_140, so the imported runs are the same runs the grid would make. A magenta pass
over the 15 scenarios that run now (transmission and treatment) is 150 tasks, about 50
core-hours, with EIR 64 at about 45 minutes a run and EIR 128 likely about 90. A bank
pass is 240 tasks (parity for all 15, default for the transmission group) of about 17
minutes each.

SMC is left out for now. magenta has no SMC, and malariasimulation's would need a
matching drug and schedule.

## Parity configuration

The bank's primary configuration ("parity") makes malariasimulation run as much like
magenta as the models allow:

- malariasimulation parameters that it rounds are set to magenta's values (average age,
  durations of U, infectiousness cD/cU/cT, aD, b0, IB0, kB, uB, phi0, phi1, uCA), as in
  the final_140 sweep's setup check.
- AL prophylaxis is set to magenta's 25 days: exponential, mean 30.5 days from treatment
  (`drug_prophylaxis_shape = 1`, `scale = 30.5`).
- NMF is off in magenta (the default, `nmf_list_create(nmf_flag = FALSE)`).

The "default" configuration keeps malariasimulation's AL prophylaxis. It is banked for
the transmission group only, to show how much of any gap is the prophylaxis choice.

Optional later: magenta with malariasimulation's five-point biting groups. This needs a
switch in magenta (the zeta5 experiment used a patched copy). It is not part of the
claims: it explains the adult phi/theta gap (that gap is the zeta discretisation) but
it is not how magenta runs.

## Storage (`data/<label>/`)

| File | Contents |
|---|---|
| `reps.csv.gz` | one row per scenario × replicate × metric × age band: the mean over years 4 to 10 (`scenario, model, config, rep, seed, metric, band, value`) |
| `timeseries.csv.gz` | whole-population metrics per 73-day period per replicate, for burn-in and drift |
| `runs.csv` | seed, N, years, minutes, host, finish time and package versions per run |
| `meta.yml` | model, version or sha, what was installed, configurations, scenarios, window, source root on the share, date |

Metrics:

- Whole population: `realised_eir` (adult equivalent), `m`, `kappa` (with the gametocyte lag),
  `z` (sporozoite rate), `pfpr_2_10` (microscopy), `clin_all`, `clin_u5`, `sev_all`,
  `sev_u5`, and the S/D/A/U/T shares.
- By age band (0-1, 1-2, 2-5, 5-10, 10-15, 15-20, 20-40, 40+), from snapshots at the end
  of each period: `age_share`, S/D/A/U/T, `prev_micro`, `clin_little`, IB, ICA, ICM, ID,
  IVA, IVM, and `b_inf`, `phi_clin`, `theta_sev`, `q_det` (from each person's immunity).

One label is about 0.5 to 1 MB, so the summaries are committed. The raw rds (about
125 kB per run) stay on the share.

## Claims and criteria (`claims.yml`)

Each claim names a test. The verdict is computed.

- **ratio**: per cell (scenario × metric × band), `d = mean_magenta / mean_ms - 1` over
  replicates, with a delta-method SE from both sides' between-replicate SD. A cell
  agrees when `|d| <= tol + 1.96 SE`, so it fails only when its 95% interval lies
  wholly outside the tolerance. A claim passes when every cell agrees.
- **spread**: ratio of the between-replicate SDs, against its 95% F interval. A claim
  passes when no more than 10% of cells fall outside.
- **drift**: per-replicate slope over years 4 to 10. A claim passes when every cell is
  within 0.5% per year plus noise.
- **runtime**: mean minutes per run, magenta over malariasimulation.
- **pending**: not measurable yet.

Statuses are pass, fail and untested, plus open, set by hand with a note when a claim
passes but something material is unresolved. A claim whose group is only partly run is
judged on the cells that exist, and the measured text says "k of n scenarios run".

Proposed tolerances (to agree):

| Claims | Tolerance |
|---|---|
| realised EIR, kappa, PfPR2-10 | 2% |
| m | 1% |
| sporozoite rate, clinical (all, under 5), treatment and seasonal groups | 3% |
| severe (all, under 5) | 5% |
| prevalence, states, immunity, b/phi/theta/q by age band | 5% |
| clinical by age band | 10% (magenta value estimated by Little's law) |
| age structure | 1% |
| intervention impact | 3 percentage points on the relative reduction |

## First scoreboard

magenta 8a3e5ed (final_140b) against malariasimulation 3.0.0 parity (final_140). It
reproduces the final_140b headline table exactly.

- **Pass:** transmission, burden, prevalence and clinical by age, immunity, and b and q
  by age.
- **Fail:**
  - states by age (S in 1-2 year olds at EIR 64 is -15%)
  - age structure (40+ is 1.7 to 2% smaller in magenta)
  - phi and theta by age (adults at EIR 64, which is the zeta discretisation)
  - replicate spread (magenta's severe incidence varies less between replicates at EIR 4 to 16)
  - burn-in (severe at EIR 0.5 drifts 0.95% per year)
  - speed (magenta is 2.4x slower at EIR 64)
- **Untested:** treatment, seasonal, intervention impact and seed reproducibility.

## Decisions for OJ

1. The tolerances above, and whether "every cell agrees" is the right rule for claims
   with 64 to 200 cells, or whether to use fleetcheck's held-out-replicate rate.
2. Whether age structure should be a claim at all. The 2% gap in the 40+ band is
   demography (magenta's age cap or death process), not malaria.
3. The seasonal profile: one standard profile (e.g. a malariasimulation vignette site) or
   two (single and double peak). Check that both models read EIR as the annual mean
   under seasonality.
4. ITN/IRS parity: map magenta's odin-style ITN/IRS parameters (constant ITN clock) onto
   malariasimulation's `set_bednets`/`set_spraying`, or skip interventions in the bank.
5. Whether to log incidence by age band in magenta (a logger change), which would
   replace the Little's-law estimate.
6. Speed: compare runs without the per-period full-state pull (kappa), or time a separate
   plain run.
7. GitHub: create `OJWatson/magentacheck` (private) and turn on Pages for the evidence
   site.

## Routine use

```
Rscript cluster/setup.R magenta <sha>          # hipercow root + provision
Rscript cluster/submit.R magenta-<sha7>        # grid on the cluster
Rscript cluster/collect.R magenta-<sha7>       # summaries into data/
Rscript report/make_scoreboard.R magenta-<sha7>
```
