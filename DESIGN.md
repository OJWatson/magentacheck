# Design

magentacheck measures how closely magenta reproduces malariasimulation
for *P. falciparum*. It follows
[fleetcheck](https://pwinskill.github.io/fleetcheck/): a register of
claims, each with a criterion, a measured value and a verdict, a
scoreboard and evidence pages. Two things differ. Both models are
stochastic, so every criterion is judged against the replicates’ spread,
with fleetcheck’s replicate band. And the register is re-measured for
each magenta commit, so `report/make_scoreboard.R` computes the measured
values and verdicts from stored runs instead of having them typed by
hand.

## Two run sets

  - **The bank.** malariasimulation over the whole grid, run once per
    malariasimulation release (`data/ms-<version>/`). It is rerun only
    when malariasimulation changes or the grid grows.
  - **magenta at a commit.** The same grid with the same seeds, run for
    any sha (`data/magenta-<sha7>/`). This is the routine step: run,
    collect, make the scoreboard.

Both run on the DIDE cluster (hipercow, `dide-windows`, R 4.5.3), one
hipercow root per label under `nas5_malaria/OJ/magentacheck/<label>/`.
Only summaries come back into the repo. Each run is 100,000 people for
10 years in 73-day periods, with 10 replicates per scenario.

## Grid (`grid.csv`)

| Group         | Scenarios                                               |
| ------------- | ------------------------------------------------------- |
| transmission  | EIR 0.5, 1, 2, 4, 8, 16, 32, 64, 128; perennial; ft 0.4 |
| treatment     | EIR 1, 8, 64 × ft 0 and 0.8                             |
| seasonal      | EIR 1, 8, 64 × fleetcheck’s seasonal profile; ft 0.4    |
| interventions | EIR 8, 64 × ITN 60%, IRS 60%, both, from year 5         |

Seeds are `seed_base + rep`, plus 10,000 for the parity bank and 5,000
for the default bank, so the two models’ replicates are independent. A
magenta pass is 240 tasks, with EIR 64 at about 45 minutes a run. A bank
pass is 330 tasks (parity for all 24 scenarios, default for the
transmission group) of about 17 minutes each.

**Seasonal.** The rainfall curve is fleetcheck’s (`g0 = 0.285`, `g =
-0.33, -0.13, 0.052`, `h = -0.35, 0.020, 0.10`), given to
malariasimulation with `model_seasonality` and to magenta through
`pipeline(seasonality = )`. The EIR is the annual mean in both. The two
models use the curve differently. In malariasimulation it sets the
larval carrying capacity, so adult mosquitoes follow the rain by a month
or two. magenta scales the adult mosquito population by the curve
directly, so its EIR rises and falls earlier. The seasonal claim is
therefore on whole-year means, and the evidence page shows both models
through time.

**Interventions.** Nets and spraying are set up as magenta’s
`site_to_pipeline()` and a malariasimulation site run would be: 60% net
use held steady by yearly distributions, 60% spraying each year, the
same net parameters (fleetcheck’s), and net efficacy in magenta held at
its mean over a net’s life. The models do not implement them the same
way. malariasimulation gives each person a net and sprays houses.
magenta runs its deterministic model with the coverage to get mosquito
death and feeding rates over time, and drives the individual model with
those, so there is no personal protection. The insecticide sprayed is
not matched either. The reductions are shown for both models and no
equivalence is claimed.

SMC is left out. magenta has no SMC.

## Parity configuration

The bank’s primary configuration (“parity”) makes malariasimulation run
as much like magenta as the models allow:

  - malariasimulation parameters that it rounds are set to magenta’s
    values (average age, durations of U, infectiousness cD/cU/cT, aD,
    b0, IB0, kB, uB, phi0, phi1, uCA).
  - AL prophylaxis is set to magenta’s 25 days: exponential, mean 30.5
    days from treatment (`drug_prophylaxis_shape = 1`, `scale = 30.5`).
  - Nobody lives past 100 years, as in magenta (`set_demography()` with
    one age group to 100 and the same death rate). Without this
    malariasimulation starts from ages cut off at 100 and then lets
    people live on, so its 40+ band grows by about 2% over ten years.
  - NMF is off in magenta (the default, `nmf_list_create(nmf_flag =
    FALSE)`).

The “default” configuration leaves malariasimulation as it comes. It is
banked for the transmission group only, to show how much of any gap is
these choices.

Two differences stay in:

  - **Biting heterogeneity.** malariasimulation puts people in five
    biting groups. magenta draws each person’s relative biting rate from
    the lognormal. This is the 7 to 17% gap in phi and theta in adults
    at EIR 32 and 64 (a magenta run with five groups removes it). Those
    two claims are open.
  - **Prophylaxis state.** malariasimulation has no P state: a treated
    person returns to S and is protected there. magenta’s S is compared
    as S + P.

Both models have exponential lifetimes with a mean of 21 years.
Age-specific death rates would need work in magenta: a death draw by age
group in place of the single exponential draw at birth, starting ages
drawn from the matching age distribution, and the equilibrium
(`equilibrium_init_create()`) worked through with a death rate per age
bracket in place of one `eta`.

## Storage (`data/<label>/`)

| File                | Contents                                                                                                                                      |
| ------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| `reps.csv.gz`       | one row per scenario × replicate × metric × age band: the mean over years 4 to 10 (`scenario, model, config, rep, seed, metric, band, value`) |
| `timeseries.csv.gz` | whole-population metrics per 73-day period per replicate, for burn-in and drift                                                               |
| `runs.csv`          | seed, N, years, minutes, host, finish time and package versions per run                                                                       |
| `meta.yml`          | model, version or sha, what was installed, configurations, scenarios, window, source root on the share, date                                  |

Metrics:

  - Whole population: `realised_eir` (adult equivalent), `m`, `kappa`
    (with the gametocyte lag), `z` (sporozoite rate), `pfpr_2_10`
    (microscopy), `clin_all`, `clin_u5`, `sev_all`, `sev_u5`, and the
    S/D/A/U/T shares.
  - By age band (0-1, 1-2, 2-5, 5-10, 10-15, 15-20, 20-40, 40+), from
    snapshots at the end of each period: `age_share`, S/D/A/U/T,
    `prev_micro`, `clin_little`, IB, ICA, ICM, ID, IVA, IVM, and
    `b_inf`, `phi_clin`, `theta_sev`, `q_det` (from each person’s
    immunity).

One label is about 0.5 to 1 MB, so the summaries are committed. The raw
rds (about 125 kB per run) stay on the share.

## Claims and criteria (`claims.yml`)

Each claim names a test. The verdict is computed.

  - **band**: fleetcheck’s rule. A cell is one scenario × metric × age
    band. Its band is the malariasimulation replicates’ median ± 1.28
    SD. Each malariasimulation replicate in turn is held out and scored
    against the band of the other nine: the share of cells where it
    falls outside is what a run of the reference itself does. magenta’s
    replicate mean is scored against the same bands, widened by the
    claim’s tolerance either side. A claim passes when magenta is
    outside in no greater a share of cells than the best held-out
    replicate.
  - **spread**: ratio of the between-replicate SDs, against its 95% F
    interval. A claim passes when no more than 10% of cells fall
    outside.
  - **drift**: per-replicate slope over years 4 to 10. A claim passes
    when every cell is within 0.5% per year plus noise.
  - **runtime**: mean minutes per run, magenta over malariasimulation.
  - **report**: the relative reduction after an intervention in each
    model. Shown, not tested.
  - **pending**: not measurable yet.

The tolerance is what fleetcheck does not have. fleetcheck’s replicates
are 10,000 people, so their band is wide. These are 100,000, the
replicate SD is about 0.5% of the mean, and with no tolerance a 1%
difference between the models fails a claim: magenta is outside in 40 to
75% of cells, a held-out replicate in about 20%. The tolerance says how
large a difference counts. With it, magenta’s mean sits inside almost
every band and every comparison claim passes, including two with a known
gap in a few cells, which are marked open by hand.

Statuses are pass, fail, reported and untested, plus open, set by hand
with a note when a claim passes but something material is unresolved. A
claim whose group is only partly run is judged on the cells that exist,
and the measured text says “k of n scenarios run”.

| Claims                                                                  | Tolerance                                     |
| ----------------------------------------------------------------------- | --------------------------------------------- |
| realised EIR, kappa, PfPR2-10                                           | 2%                                            |
| m, age structure                                                        | 1%                                            |
| sporozoite rate, clinical (all, under 5), treatment and seasonal groups | 3%                                            |
| severe (all, under 5)                                                   | 5%                                            |
| prevalence, states, immunity, b/phi/theta/q by age band                 | 5%                                            |
| clinical by age band                                                    | 10% (magenta value estimated by Little’s law) |

## Still to decide

1.  The tolerances above.
3.  Whether to log incidence by age band in magenta (a logger change),
    which would replace the Little’s-law estimate.
5.  Speed: compare runs without the per-period full-state pull (kappa),
    or time a separate plain run.

## Routine use

    Rscript cluster/setup.R magenta <sha>          # hipercow root + provision
    Rscript cluster/submit.R magenta-<sha7>        # grid on the cluster
    Rscript cluster/collect.R magenta-<sha7>       # summaries into data/
    Rscript report/make_scoreboard.R magenta-<sha7>
    Rscript -e 'pkgdown::deploy_to_branch()'       # evidence site, to the gh-pages branch
