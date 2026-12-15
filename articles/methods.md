# Methods

This page says how each claim on the [evidence
page](https://ojwatson.github.io/magentacheck/articles/evidence.md) is
measured and decided. `DESIGN.md` in the repository has the full design:
the grid, the malariasimulation settings, storage and the tolerances.

## The four runs

  - **magenta** as it is, at the commit named on the evidence page.
  - **magenta aligned** with malariasimulation: the same magenta with
    malariasimulation’s five fixed biting groups in place of its
    lognormal biting rates, and one infection draw per bitten person-day
    in place of one per infectious bite. These are the two things the
    models do differently by design, so the aligned run shows what is
    left once they are removed.
  - **malariasimulation**, the reference, in its parity configuration:
    mosquitoes as an ODE, magenta’s prophylaxis, nobody older than 100,
    and the parameters it rounds set to magenta’s values.
  - **fleet**, Pete Winskill’s deterministic twin of malariasimulation,
    drawn alongside but not scored.

## Grid and window

The scenarios are in `grid.csv`: perennial transmission at EIR 0.5 to
128; EIR 1, 8 and 64 with no treatment and with 80% treated; the same
EIRs under two seasonal profiles; treatment rising from 40% to 80% at
year 5; 60% nets, 60% spraying and both from year 5 at EIR 8 and 64; and
10,000 people in place of 100,000. Each scenario is run 10 times for 10
years in 73-day periods. A value is the mean over years 4 to 10, the
comparison window, so the first four years are burn-in.

## Cells

A cell is one scenario, metric and age band. In each cell magenta’s
relative difference from malariasimulation is

\[d = \frac{{\bar{x}}_{\text{magenta}}}{{\bar{x}}_{\text{malariasimulation}}} - 1,\]

with a delta-method standard error from the two sets of 10 replicates
and a 90% confidence interval from the t distribution with
Welch-Satterthwaite degrees of freedom.

The cell’s tolerance is the claim’s (1 to 10%, by claim), widened to
malariasimulation’s replicate SD over its mean where that is larger: a
difference smaller than one run’s spread is within malariasimulation’s
own run-to-run variation. A cell is **equivalent** when its interval is
inside its tolerance, **different** when it is wholly outside, and
**undecided** otherwise. On the figures these are filled points, crosses
and open points, and the grey bar is the cell’s tolerance.

## Claims

A claim pools its cells with a Paule-Mandel random-effects mean: the
pooled difference with its 90% interval, and τ, the SD of the difference
between cells beyond what their standard errors explain. The claim

  - **fails** when the pooled interval is wholly outside the tolerance,
    or a cell is different even with a Bonferroni interval over the
    claim’s cells;
  - **passes** when the pooled interval is inside the tolerance, τ is at
    most half the tolerance and no cell is different;
  - is **inconclusive** otherwise, and **underpowered** when the cells’
    intervals are typically wider than their tolerances.

A claim can be set **open** by hand, with a note, when it passes but
something material is unresolved. A claim that cannot be measured yet is
**untested**.

Four claims are measured differently:

  - **Requested EIR.** Each scenario’s realised EIR over the requested
    one, less one, is a cell judged by the same rule with a 2%
    tolerance. Where malariasimulation itself misses its requested EIR
    the scenario is left out of every other claim, so every run is
    scored on the same cells.
  - **Replicate spread.** The ratio of magenta’s between-replicate SD to
    malariasimulation’s in each cell. The claim’s ratio is the geometric
    mean over cells with a 90% interval from the F distribution; it
    passes when the interval is inside 0.8 to 1.25.
  - **Burn-in.** Whether magenta’s difference from malariasimulation is
    the same in years 4 to 7 as in years 7 to 10, judged by the same
    rule with a 2% tolerance.
  - **Nets and spraying.** In each run, the reduction from years 2 to 5
    to years 7 to 10, 1 − mean after / mean before. A cell is magenta’s
    mean reduction minus malariasimulation’s, in percentage points,
    judged by the same rule with a 3-point tolerance. These scenarios
    were rerun after their set-up changed, so they come from their own
    runs, named above the figure.

## ms v ms

Every claim is also scored for malariasimulation against itself, its odd
replicates against its even ones, by the same rule. It shows what noise
alone gives. With 5 replicates against 5 its intervals are wider than
magenta’s, so it is a conservative yardstick.

## Figures

Each claim has one figure. The values panel shows the mean of magenta’s
and magenta aligned’s replicates, malariasimulation’s median with its
replicate band (median ± 1.28 SD) and fleet’s single run. The difference
panel shows magenta’s and magenta aligned’s difference from
malariasimulation in every cell, with its 90% interval and the cell’s
tolerance. Age-band claims show the values at a few EIRs and the
difference at all of them; claims about seasons, a change in treatment
and nets and spraying show the runs through time. Click a figure to open
it full size.
