# Design

magentacheck measures how closely magenta reproduces malariasimulation
for *P. falciparum*. It follows
[fleetcheck](https://pwinskill.github.io/fleetcheck/): a register of
claims, each with a criterion, a measured value and a verdict, a
scoreboard and evidence pages. Two things differ. Both models are
stochastic, so every criterion allows for the replicates’ spread. And
the register is re-measured for each magenta commit, so
`write_scoreboard()` computes the measured values and verdicts from
stored runs instead of having them typed by hand.

## Two run sets

  - **The bank.** malariasimulation over the whole grid, run once per
    malariasimulation release (`analysis/01_malariasimulation_bank.R`,
    `data/ms-<version>/`). It is rerun only when malariasimulation, the
    grid or the outputs change.
  - **magenta at a commit.** The same grid with its own seeds, run for
    any sha (`analysis/02_magenta.R`, `data/magenta-<sha7>/`). This is
    the routine step: run, collect, then `analysis/03_compare.R` for the
    scoreboard and site.

Both scripts read `params.yml` (versions, outputs, seeds,
malariasimulation configurations, seasonality, nets and spraying) and
`grid.csv` (the scenarios), and copy them with the run code
(`analysis/functions.R`) into a hipercow root per label under
`nas5_malaria/OJ/magentacheck/<label>/` on the DIDE cluster
(`dide-windows`, R 4.5.3). Task ids are saved there, the raw rds stay
there, and only summaries come back into the repo. Each run is 100,000
people for 10 years in 73-day periods, with 10 replicates per scenario.

## Grid (`grid.csv`)

| Group         | Scenarios                                                      |
| ------------- | -------------------------------------------------------------- |
| transmission  | EIR 0.5, 1, 2, 4, 8, 16, 32, 64, 128; perennial; ft 0.4        |
| treatment     | EIR 1, 8, 64 × ft 0 and 0.8                                    |
| seasonal      | EIR 1, 8, 64 × fleetcheck’s profile and a Sahelian one; ft 0.4 |
| interventions | EIR 8, 64 × ITN 60%, IRS 60%, both, from year 5                |
| dynamics      | EIR 8, 64 with ft rising from 0.4 to 0.8 at year 5             |
| size          | EIR 8, 64 with 10,000 people                                   |

Seeds are `seed_base + rep` plus an offset per model and configuration
(`params.yml`), so no two runs share a seed. A magenta pass is 310
tasks. The bank is 310 tasks in each parity configuration and 90 in the
default one.

**Seasonal.** Two rainfall curves: fleetcheck’s (60% of the rain in the
wettest three months) and Biltine, Chad, from magenta’s
`admin_units_seasonal` (85%). They are given to malariasimulation with
`model_seasonality` and to magenta through `pipeline(seasonality = )`,
and the EIR is the annual mean in both. The two models use the curve
differently. In malariasimulation it sets the larval carrying capacity,
so adult mosquitoes follow the rain by a month or two. magenta scales
the adult mosquito population by the curve directly, so its EIR rises
and falls earlier. The seasonal claim is therefore on whole-year means,
and the evidence page shows both models through time.

**Interventions.** Nets and spraying are set up in malariasimulation as
magenta models them. magenta runs its deterministic model with the
coverage to get the mosquito death and feeding rates, mosquito density
and the share of bites on humans over time, and drives the individual
model with those, so there is no personal protection. Its deterministic
model keeps a fixed share of people covered. So in malariasimulation:

  - nets (fleetcheck’s dn0, rn, rnm and half-life in both) are given
    once, at year 5, to 60% of people and kept, with no decay, at the
    efficacy magenta holds them at: its mean over a 5-year net life
    (`itn_decay_clock = "constant"`);
  - spraying covers the same 60% every year (inter-round correlation 1),
    with malariasimulation’s logistic ls, ks and ms fitted to magenta’s
    own IRS curves (repelling 0.6 and killing 0.86, half-life 6 months).
    The fit is within 0.02 (repelling) and 0.05 (surviving) on every day
    of the year, and the yearly mean chance a mosquito feeds and
    survives is within 0.001;
  - nets and spraying go to people independently, as magenta’s four
    coverage groups.

The bites taken in bed and indoors are malariasimulation’s An. gambiae
values in both. What is left is how the models work: personal protection
in malariasimulation and none in magenta’s individual model. The claim
is on the reduction each model gives, from the years before the
intervention to the years after it.

SMC is left out. magenta has no SMC.

## malariasimulation configurations

The bank is run in three configurations (`params.yml`). All set the
parameters malariasimulation rounds to magenta’s values (average age,
durations of U, infectiousness cD/cU/cT, aD, b0, IB0, kB, uB, phi0,
phi1, uCA).

  - **parity**, the reference: as much like magenta as the models allow.
      - AL prophylaxis is magenta’s 25 days: exponential, mean 30.5 days
        from treatment (`drug_prophylaxis_shape = 1`, `scale = 30.5`).
      - Nobody lives past 100 years, as in magenta (`set_demography()`
        with one age group to 100 and the same death rate). Without this
        malariasimulation starts from ages cut off at 100 and then lets
        people live on, so its 40+ band grows by about 2% over ten
        years.
      - Adult mosquitoes follow malariasimulation’s default ODE.
  - **parity\_imos**: the same with adult mosquitoes as individuals
    (`individual_mosquitoes = TRUE`), as in magenta. It is the
    comparison for the speed claim, since both then have individual
    mosquitoes. It is not the reference because malariasimulation’s
    individual mosquitoes do not hold its own equilibrium: an infected
    mosquito becomes infectious after an exponential delay with mean
    `dem` (`log_uniform(n, dem)`), where the equilibrium and the ODE use
    a fixed delay of `dem` days. More mosquitoes survive an exponential
    delay (1 / (1 + mu dem), about 0.43, against exp(-mu dem), about
    0.27), so the sporozoite rate sits 37 to 80% above the ODE’s from
    the first year, with the same mosquito density, and the realised EIR
    is 11.6 at a target of 8. magenta’s individual mosquitoes match the
    ODE.
  - **default**: malariasimulation’s AL prophylaxis, no age limit,
    mosquito ODE. Banked for the transmission group only, to show how
    much of any gap is these choices.

NMF is off in magenta (the default, `nmf_list_create(nmf_flag =
FALSE)`).

The first two differences below can be switched off in magenta (1.5.4
on): `biting_groups = 5` and `bite_once_a_day = TRUE`. magenta is run a
second time over the whole grid with both, as **magenta aligned**
(`params.yml` magenta\_configs, label `magenta-<sha7>-aligned`), and
every claim is scored for both. fleet, a deterministic twin of
malariasimulation, is run over the grid from the same parameters
(`analysis/04_fleet.R`, `data/fleet-<version>/`) and drawn alongside.

Three differences stay in malariasimulation’s parity configuration:

  - **Biting heterogeneity.** malariasimulation puts people in five
    biting groups. magenta draws each person’s relative biting rate from
    the lognormal. This is the 7 to 17% gap in phi and theta in adults
    at EIR 32 and 64 (a magenta run with five groups removes it).
  - **Infections per bite.** magenta draws whether each infectious bite
    infects, so a person bitten k times in a day is infected with
    probability 1 - (1 - b)^k. malariasimulation draws once a day for
    anyone bitten at least once, with probability b. Both count at most
    one infection a person a day. The difference grows with bites per
    person a day: a calculation with the lognormal biting rates and b at
    its lower limit gives magenta 4, 11, 19 and 31% more infections at
    EIR 8, 32, 64 and 128, against 2, 9, 16 and 25% measured, and it is
    larger in older age groups, who are bitten more. magenta’s per-bite
    draw is the Griffin et al. force of infection, b times the EIR.
    fleet (a deterministic twin of malariasimulation) run with one draw
    per bitten person-day and with one draw per bite reproduces the
    extra infections (+24% against +25% at EIR 128, and by age band) but
    moves clinical incidence by only 0.2 to 0.9% overall and PfPR 2-10
    by 0.3%.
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

  - Whole population, per period: `realised_eir` (adult equivalent),
    `m`, `kappa` (with the gametocyte lag), `z` (sporozoite rate),
    `pfpr_2_10` (microscopy), `clin_all`, `clin_u5`, `sev_all`,
    `sev_u5`, `inf_all` (new infections), `treated_all` (all per
    person-year), and the S/D/A/U/T shares.
  - By age band (0-1, 1-2, 2-5, 5-10, 10-15, 15-20, 20-40, 40+):
    `inf_age`, `clin_age`, `sev_age`, counted over each period
    (malariasimulation’s incidence renderers, magenta’s by-age loggers);
    and from snapshots at the end of each period, `age_share`,
    S/D/A/U/T, `prev_micro`, IB, ICA, ICM, ID, IVA, IVM, and `b_inf`,
    `phi_clin`, `theta_sev`, `q_det` (from each person’s immunity).

A label that holds only some grid groups lists them in `meta.yml`
(`groups`), and its rows replace those groups’ in the most recent full
label when it is newer (`latest_label()`), so a group can be rerun on
its own: the intervention claims use `ms-3.0.0-interventions` and
magenta `e182b77`, named on the scoreboard and above the claim.

One label is about 1 to 2 MB, so the summaries are committed. The raw
rds (about 125 kB per run) stay on the share.

## Claims and criteria (`claims.yml`)

Each claim names a test. The verdict is computed.

  - **target**: realised EIR against the requested EIR, in the perennial
    scenarios without interventions (transmission, treatment and size
    groups). Each scenario is a cell with `d = realised / requested
    - 1`, judged by the equivalence rule below with a 2% tolerance, and
    the verdict is magenta’s. Scenarios where malariasimulation, over
    all its replicates, is different from the request are left out of
    the equivalence, spread and drift claims, so magenta, magenta
    aligned and ms v ms are scored on the same cells. A magenta run that
    misses its target shows here and in the claims that follow.
    Seasonality, nets, spraying and a change in treatment move the EIR
    away from the request by design, so those scenarios are compared as
    run.

  - **equivalence**: a cell is one scenario × metric × age band. In each
    cell magenta’s relative difference from malariasimulation, `d =
    mean_magenta / mean_ms - 1`, has a delta-method standard error from
    the two sets of 10 replicates and a 90% confidence interval from the
    t distribution with Welch-Satterthwaite degrees of freedom. The
    cell’s tolerance is the claim’s, widened to `noise_margin` (1)
    times malariasimulation’s replicate SD over its mean where that is
    larger: a difference smaller than one run’s spread is within
    malariasimulation’s own run-to-run variation. A claim with an
    absolute tolerance would use the SD itself. The cell is equivalent
    when the interval is inside its tolerance (the two one-sided tests
    at 5%), different when it is wholly outside, and undecided
    otherwise. The level and margin are in `params.yml`.
    
    A claim pools its cells: the Paule-Mandel random-effects mean of
    `d`, its 90% interval, and τ, the SD of `d` between cells beyond
    what their standard errors explain. The claim
    
      - **fails** when the pooled interval is wholly outside the claim’s
        tolerance, or a cell is different with a Bonferroni interval
        over the claim’s k cells (`qt(1 - 0.1 / (2k), df)`);
      - **passes** when the pooled interval is inside the tolerance, τ
        is at most half the tolerance (no pattern left across cells) and
        no cell is different;
      - is **inconclusive** otherwise, and underpowered when the median
        cell interval half-width is wider than the median cell
        tolerance.

  - **ms v ms**: every claim is also scored for malariasimulation
    against itself, its odd replicates against its even ones, by the
    same rule. It shows what noise alone gives. With 5 replicates
    against 5 its intervals are wider than magenta’s, so it is a
    conservative yardstick.

  - **spread**: ratio of the between-replicate SDs in each cell, with
    its 95% F interval. The claim pools them: the geometric mean ratio
    with its 90% interval from the F distribution, with the degrees of
    freedom of all the scenarios’ replicates (metrics of one scenario
    share runs, so add none). It passes when the interval is inside the
    claim’s bounds, fails when it is wholly outside and is inconclusive
    otherwise.

  - **drift**: whether magenta’s difference from malariasimulation is
    the same in the two halves of the window (years 4 to 7 and 7 to 10).
    In each replicate the mean over the second half is divided by the
    mean over the first, and a cell is the relative difference of that
    ratio between the models, `(1 + d_second) / (1 + d_first) - 1`.
    Cells and the claim are judged by the equivalence rule with the
    claim’s tolerance.

  - **reduction**: in each replicate, the relative reduction from the
    years before an intervention to the years after it, 1 - mean after /
    mean before. A cell is magenta’s mean reduction minus
    malariasimulation’s, in percentage points, judged and pooled by the
    equivalence rule with the tolerance in points (widened to
    malariasimulation’s replicate SD of the reduction). A difference of
    3 points is a difference in the level after the intervention of 3%
    of the level before it.

  - **runtime**: mean minutes per run, magenta over malariasimulation.

  - **report**: the relative reduction after an intervention in each
    model. Shown, not tested.

  - **pending**: not measurable yet.

Why not fleetcheck’s rule as it stands. fleetcheck scores a run against
the band of the reference replicates (median ± 1.28 SD) and asks whether
it falls outside no more often than a reference run does. Its replicates
are 10,000 people, so the band is wide. These are 100,000: the replicate
SD is about 0.5% of the mean, so a 1% difference puts a magenta run
outside the band in half the cells, against about a quarter for a
malariasimulation run, although a 1% difference does not matter in use.
Scoring magenta’s mean over replicates against that band widened by a
tolerance (the first version here) is the other way wrong: the mean of
10 runs is far less noisy than the band allows for, so almost anything
passes. The equivalence test asks the question directly, is the
difference smaller than the tolerance, and says when the runs cannot
tell. fleetcheck’s rate is still given in each claim’s measured value,
as a description of how detectable the difference is.

Statuses are pass, fail, inconclusive, reported and untested, plus open,
set by hand with a note when a claim passes but something material is
unresolved. A claim whose group is only partly run is judged on the
cells that exist, and the measured text says “k of n scenarios run”.

| Claims                                                                                                       | Tolerance           |
| ------------------------------------------------------------------------------------------------------------ | ------------------- |
| realised against requested EIR, realised EIR, kappa, PfPR2-10                                                | 2%                  |
| m, age structure                                                                                             | 1%                  |
| sporozoite rate, clinical, infections, treated (all, under 5), treatment, seasonal, dynamics and size groups | 3%                  |
| severe (all, under 5)                                                                                        | 5%                  |
| prevalence, infections, clinical, states, immunity, b/phi/theta/q by age band                                | 5%                  |
| severe by age band                                                                                           | 10%                 |
| drift between the halves of the window                                                                       | 2%                  |
| reduction after nets and spraying (EIR, PfPR2-10, clinical)                                                  | 3 percentage points |
| replicate spread (pooled SD ratio)                                                                           | 0.8 to 1.25         |

## Still to decide

1.  The tolerances above.
3.  Speed: compare runs without the per-period full-state pull (kappa),
    or time a separate plain run.
