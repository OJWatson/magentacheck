# Evidence

Every claim is measured from the stored runs in `data/`: magenta at one
commit against the malariasimulation bank in its parity configuration.
Points are magenta’s relative difference from malariasimulation
(replicate means). The blue bar is malariasimulation’s replicate band,
its replicates’ median plus or minus 1.28 SD, widened by the claim’s
tolerance. A point in pink is outside it. A run of malariasimulation
itself falls outside its own band in some cells, so a claim passes when
magenta is outside in no greater a share of cells than the best single
malariasimulation replicate, held out and scored against the others.

magenta **8a3e5ed** against malariasimulation **3.0.0** (parity
configuration): 30 claims, 21 pass, 2 open, 3 fail, 0 reported, 4
untested.

|          | Claim                                       | Criterion                                                                                                                                              | Measured                                                                                                                                                                                          |
| -------- | ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| pass     | [realised-eir](#realised-eir)               | inside the replicate band (2%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.2% at eir0.5 (8 of 9 scenarios run)           |
| pass     | [kappa](#kappa)                             | inside the replicate band (2%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -1.9% at eir0.5 (8 of 9 scenarios run)           |
| pass     | [mosquito-density](#mosquito-density)       | inside the replicate band (1%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -0.4% at eir64 (8 of 9 scenarios run)            |
| pass     | [sporozoite-rate](#sporozoite-rate)         | inside the replicate band (3%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 12.5% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.0% at eir0.5 (8 of 9 scenarios run)           |
| pass     | [pfpr-eir](#pfpr-eir)                       | inside the replicate band (2%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.7% at eir0.5 (8 of 9 scenarios run)            |
| pass     | [clinical-all](#clinical-all)               | inside the replicate band (3%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure +3.2% at eir64 (8 of 9 scenarios run)             |
| pass     | [clinical-u5](#clinical-u5)                 | inside the replicate band (3%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -3.2% at eir0.5 (8 of 9 scenarios run)            |
| pass     | [severe-all](#severe-all)                   | inside the replicate band (5%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure +3.7% at eir32 (8 of 9 scenarios run)             |
| pass     | [severe-u5](#severe-u5)                     | inside the replicate band (5%) at every EIR                                                                                                            | outside in 0.0% of 8 cells, against 0.0% for the closest of the 10 malariasimulation replicates and 31.2% for the median one; largest departure +3.3% at eir32 (8 of 9 scenarios run)             |
| pass     | [prevalence-age](#prevalence-age)           | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 14.1% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -7.7% at 0-1, eir0.5 (8 of 9 scenarios run)     |
| pass     | [clinical-age](#clinical-age)               | inside the replicate band (10%) in every age band at every EIR                                                                                         | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.8% for the median one; largest departure +10.8% at 40+, eir64 (8 of 9 scenarios run)     |
| pass     | [states-age](#states-age)                   | inside the replicate band (5%) in every band and state holding at least 1% of the band, at every EIR                                                   | outside in 1.0% of 203 cells, against 20.2% for the closest of the 10 malariasimulation replicates and 25.1% for the median one; largest departure -8.5% at A, 0-1, eir0.5 (8 of 9 scenarios run) |
| pass     | [age-structure](#age-structure)             | share of the population in each age band inside the replicate band (1%) at every EIR                                                                   | outside in 1.6% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -2.0% at 40+, eir4 (8 of 9 scenarios run)       |
| pass     | [immunity-ib](#immunity-ib)                 | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -4.9% at 15-20, eir0.5 (8 of 9 scenarios run)   |
| pass     | [immunity-ica](#immunity-ica)               | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 15.6% for the closest of the 10 malariasimulation replicates and 27.3% for the median one; largest departure -7.4% at 0-1, eir0.5 (8 of 9 scenarios run)     |
| pass     | [immunity-icm](#immunity-icm)               | inside the replicate band (5%) in the 0-1 and 1-2 bands at every EIR                                                                                   | outside in 0.0% of 16 cells, against 6.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -2.2% at 1-2, eir0.5 (8 of 9 scenarios run)      |
| pass     | [immunity-id](#immunity-id)                 | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 24.2% for the median one; largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run)     |
| pass     | [immunity-iva](#immunity-iva)               | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run)     |
| pass     | [immunity-ivm](#immunity-ivm)               | inside the replicate band (5%) in the 0-1 and 1-2 bands at every EIR                                                                                   | outside in 0.0% of 16 cells, against 6.2% for the closest of the 10 malariasimulation replicates and 28.1% for the median one; largest departure -2.3% at 1-2, eir0.5 (8 of 9 scenarios run)      |
| pass     | [prob-infection](#prob-infection)           | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 20.3% for the closest of the 10 malariasimulation replicates and 27.3% for the median one; largest departure +0.8% at 5-10, eir64 (8 of 9 scenarios run)     |
| open     | [prob-clinical](#prob-clinical)             | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 3.1% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -6.7% at 15-20, eir64 (8 of 9 scenarios run)    |
| open     | [prob-severe](#prob-severe)                 | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 7.8% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 26.6% for the median one; largest departure -16.7% at 15-20, eir64 (8 of 9 scenarios run)   |
| pass     | [prob-detect](#prob-detect)                 | inside the replicate band (5%) in every age band at every EIR                                                                                          | outside in 0.0% of 64 cells, against 17.2% for the closest of the 10 malariasimulation replicates and 25.0% for the median one; largest departure -0.5% at 20-40, eir32 (8 of 9 scenarios run)    |
| untested | [treatment-coverage](#treatment-coverage)   | PfPR2-10 and clinical incidence inside the replicate band (3%) at EIR 1, 8 and 64 with ft = 0 and 0.8                                                  | scenarios not yet run                                                                                                                                                                             |
| untested | [seasonal](#seasonal)                       | PfPR2-10 and clinical incidence inside the replicate band (3%) at EIR 1, 8 and 64 with fleetcheck’s seasonal profile                                   | scenarios not yet run                                                                                                                                                                             |
| untested | [intervention-impact](#intervention-impact) | none, the reductions are reported, not tested                                                                                                          | scenarios not yet run                                                                                                                                                                             |
| **FAIL** | [replicate-spread](#replicate-spread)       | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | SD ratio 0.16 to 2.25; outside the 95% interval in 7 of 32 cells (8 of 9 scenarios run)                                                                                                           |
| **FAIL** | [burn-in](#burn-in)                         | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR                   | 31 of 32 cells flat; largest +0.95%/yr (sev\_all, eir0.5) (8 of 9 scenarios run)                                                                                                                  |
| untested | [seed-reproducible](#seed-reproducible)     | identical outputs from two runs with the same seed                                                                                                     | needs a repeat run of one scenario with the same seed                                                                                                                                             |
| **FAIL** | [speed](#speed)                             | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation’s at every EIR                                        | magenta takes 0.24x to 2.38x malariasimulation’s time per run; 4 to 44 min (8 of 9 scenarios run)                                                                                                 |

## Transmission

### realised-eir

pass. Realised EIR (adult equivalent) matches malariasimulation across
transmission intensity.

*Criterion:* inside the replicate band (2%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 12.5% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -2.2% at eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-realised-eir-1.png)

### kappa

pass. Human-to-mosquito infectivity (kappa) matches malariasimulation.

*Criterion:* inside the replicate band (2%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 12.5% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -1.9% at eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-kappa-1.png)

### mosquito-density

pass. Mosquito density per adult-equivalent human (m) at equilibrium
matches malariasimulation.

*Criterion:* inside the replicate band (1%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 12.5% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -0.4% at eir64 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-mosquito-density-1.png)

### sporozoite-rate

pass. The sporozoite rate in biting mosquitoes matches
malariasimulation.

*Criterion:* inside the replicate band (3%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 12.5% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -2.0% at eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-sporozoite-rate-1.png)

## Burden

### pfpr-eir

pass. Microscopy PfPR in 2-10 year olds matches malariasimulation across
transmission intensity.

*Criterion:* inside the replicate band (2%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 0.0% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -2.7% at eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-pfpr-eir-1.png)

### clinical-all

pass. Clinical incidence, all ages, matches malariasimulation.

*Criterion:* inside the replicate band (3%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 0.0% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure +3.2% at eir64 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-clinical-all-1.png)

### clinical-u5

pass. Clinical incidence in under-fives matches malariasimulation.

*Criterion:* inside the replicate band (3%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 0.0% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -3.2% at eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-clinical-u5-1.png)

### severe-all

pass. Severe incidence, all ages, matches malariasimulation.

*Criterion:* inside the replicate band (5%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 0.0% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure +3.7% at eir32 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-severe-all-1.png)

### severe-u5

pass. Severe incidence in under-fives matches malariasimulation.

*Criterion:* inside the replicate band (5%) at every EIR.  
*Measured:* outside in 0.0% of 8 cells, against 0.0% for the closest of
the 10 malariasimulation replicates and 31.2% for the median one;
largest departure +3.3% at eir32 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-severe-u5-1.png)

## Age profiles

### prevalence-age

pass. Microscopy prevalence by age band matches malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 14.1% for the closest
of the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -7.7% at 0-1, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-prevalence-age-1.png)

### clinical-age

pass. Clinical incidence by age band matches malariasimulation.

*Criterion:* inside the replicate band (10%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 17.2% for the closest
of the 10 malariasimulation replicates and 25.8% for the median one;
largest departure +10.8% at 40+, eir64 (8 of 9 scenarios run).

magenta does not log incidence by age, so its value is estimated from
the D and T counts at each snapshot (Little’s law with magenta’s
discrete sojourns), against malariasimulation’s rendered incidence. The
wider tolerance allows for the two estimators; logging incidence by band
in the magenta runs would remove it.

![](evidence_files/figure-html/fig-clinical-age-1.png)

### states-age

pass. The share of each age band in S, D, A, U and T matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in every band and state
holding at least 1% of the band, at every EIR.  
*Measured:* outside in 1.0% of 203 cells, against 20.2% for the closest
of the 10 malariasimulation replicates and 25.1% for the median one;
largest departure -8.5% at A, 0-1, eir0.5 (8 of 9 scenarios run).

malariasimulation has no prophylaxis state: a treated person returns to
S and is protected there. magenta holds them in P, so magenta’s S here
is S + P.

![](evidence_files/figure-html/fig-states-age-1.png)

### age-structure

pass. The population age structure matches malariasimulation.

*Criterion:* share of the population in each age band inside the
replicate band (1%) at every EIR.  
*Measured:* outside in 1.6% of 64 cells, against 20.3% for the closest
of the 10 malariasimulation replicates and 26.6% for the median one;
largest departure -2.0% at 40+, eir4 (8 of 9 scenarios run).

Both models have exponential lifetimes with a mean of 21 years. magenta
removes people at 100 years, so its ages are an exponential cut off at
100. malariasimulation starts from ages cut off at 100 but has no limit
afterwards, so its 40+ share rises through a run (1.1% above magenta’s
at year 4, 2.4% at year 10). The parity configuration caps
malariasimulation at 100 years too.

![](evidence_files/figure-html/fig-age-structure-1.png)

## Immunity

### immunity-ib

pass. Pre-erythrocytic immunity (IB) by age matches malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 20.3% for the closest
of the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -4.9% at 15-20, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-ib-1.png)

### immunity-ica

pass. Acquired clinical immunity (ICA) by age matches malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 15.6% for the closest
of the 10 malariasimulation replicates and 27.3% for the median one;
largest departure -7.4% at 0-1, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-ica-1.png)

### immunity-icm

pass. Maternal clinical immunity (ICM) in infants matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in the 0-1 and 1-2 bands at
every EIR.  
*Measured:* outside in 0.0% of 16 cells, against 6.2% for the closest of
the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -2.2% at 1-2, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-icm-1.png)

### immunity-id

pass. Detection immunity (ID) by age matches malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 20.3% for the closest
of the 10 malariasimulation replicates and 24.2% for the median one;
largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-id-1.png)

### immunity-iva

pass. Acquired severe-disease immunity (IVA) by age matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 17.2% for the closest
of the 10 malariasimulation replicates and 26.6% for the median one;
largest departure -7.3% at 0-1, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-iva-1.png)

### immunity-ivm

pass. Maternal severe-disease immunity (IVM) in infants matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in the 0-1 and 1-2 bands at
every EIR.  
*Measured:* outside in 0.0% of 16 cells, against 6.2% for the closest of
the 10 malariasimulation replicates and 28.1% for the median one;
largest departure -2.3% at 1-2, eir0.5 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-immunity-ivm-1.png)

## Per-infection probabilities

### prob-infection

pass. The probability an infectious bite infects (b) by age matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 20.3% for the closest
of the 10 malariasimulation replicates and 27.3% for the median one;
largest departure +0.8% at 5-10, eir64 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-prob-infection-1.png)

### prob-clinical

open. The probability an infection is clinical (phi) by age matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 3.1% of 64 cells, against 17.2% for the closest
of the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -6.7% at 15-20, eir64 (8 of 9 scenarios run).

Open because phi is 6 to 7% lower in magenta in 15 to 40 year olds at
EIR 32 and 64, outside the band. malariasimulation puts people in five
biting groups and magenta draws each person’s relative biting rate from
the lognormal itself. A magenta run with the five groups removes the
gap. It is the same gap as in prob-severe.

![](evidence_files/figure-html/fig-prob-clinical-1.png)

### prob-severe

open. The probability an infection is severe (theta) by age matches
malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 7.8% of 64 cells, against 17.2% for the closest
of the 10 malariasimulation replicates and 26.6% for the median one;
largest departure -16.7% at 15-20, eir64 (8 of 9 scenarios run).

Open because theta is 12 to 17% lower in magenta in 15 to 40 year olds
at EIR 32 and 64, outside the band. This is the biting heterogeneity:
five groups in malariasimulation, a continuous lognormal in magenta, and
a magenta run with the five groups removes the gap. Severe incidence in
adults is small, so whole-population severe incidence still agrees
(severe-all).

![](evidence_files/figure-html/fig-prob-severe-1.png)

### prob-detect

pass. The probability an asymptomatic infection is detected by
microscopy (q) by age matches malariasimulation.

*Criterion:* inside the replicate band (5%) in every age band at every
EIR.  
*Measured:* outside in 0.0% of 64 cells, against 17.2% for the closest
of the 10 malariasimulation replicates and 25.0% for the median one;
largest departure -0.5% at 20-40, eir32 (8 of 9 scenarios run).

![](evidence_files/figure-html/fig-prob-detect-1.png)

## Treatment and seasonality

### treatment-coverage

untested. PfPR and clinical incidence match malariasimulation with no
treatment and with 80% treatment.

*Criterion:* PfPR2-10 and clinical incidence inside the replicate band
(3%) at EIR 1, 8 and 64 with ft = 0 and 0.8.  
*Measured:* scenarios not yet run.

### seasonal

untested. PfPR and clinical incidence match malariasimulation under
seasonal transmission.

*Criterion:* PfPR2-10 and clinical incidence inside the replicate band
(3%) at EIR 1, 8 and 64 with fleetcheck’s seasonal profile.  
*Measured:* scenarios not yet run.

The claim is on means over whole years. Within the year the two differ:
malariasimulation’s rainfall sets the larval carrying capacity, so adult
mosquitoes and the EIR follow the rain by a month or two. magenta scales
the adult mosquito population by the rainfall curve directly, so its EIR
rises and falls earlier.

## Interventions

### intervention-impact

untested. ITNs and IRS lower PfPR, clinical and severe incidence by a
similar amount in both models.

*Criterion:* none, the reductions are reported, not tested.  
*Measured:* scenarios not yet run.

The two models do not implement nets and spraying the same way, so no
equivalence is claimed. malariasimulation gives each person a net that
ages and is lost, and sprays houses in rounds. magenta runs its
deterministic model with the coverage to get the mosquito death and
feeding rates over time and drives the individual model with those. Both
are set up as magenta’s `site_to_pipeline()` and a malariasimulation
site run would be: 60% net use held steady by yearly distributions and
60% spraying each year from year 5, with the same net and vector
parameters, and net efficacy in magenta held at its mean over a net’s
life. The insecticide sprayed is not matched: each model has its own
killing, repellency and decay parameters. The reduction is 1 - (mean of
years 7 to 10) / (mean of years 2 to 5).

## Stochastic behaviour

### replicate-spread

**FAIL**. magenta’s run-to-run spread is the same as
malariasimulation’s.

*Criterion:* ratio of between-replicate SDs inside its 95% F interval in
at least 90% of cells (realised EIR, PfPR2-10, clinical and severe
incidence at every EIR).  
*Measured:* SD ratio 0.16 to 2.25; outside the 95% interval in 7 of 32
cells (8 of 9 scenarios run).

### burn-in

**FAIL**. magenta is settled by year 4, so the comparison window holds
steady state.

*Criterion:* slope over years 4-10 no more than 0.5% per year (plus
noise) for realised EIR, PfPR2-10, clinical and severe incidence at
every EIR.  
*Measured:* 31 of 32 cells flat; largest +0.95%/yr (sev\_all, eir0.5) (8
of 9 scenarios run).

### seed-reproducible

untested. A magenta run is reproduced exactly by rerunning it with the
same seed.

*Criterion:* identical outputs from two runs with the same seed.  
*Measured:* needs a repeat run of one scenario with the same seed.

## Speed

### speed

**FAIL**. magenta takes no longer than malariasimulation for the same
run.

*Criterion:* mean minutes per run (100,000 people, 10 years, one cluster
core) no more than malariasimulation’s at every EIR.  
*Measured:* magenta takes 0.24x to 2.38x malariasimulation’s time per
run; 4 to 44 min (8 of 9 scenarios run).

Runs share cluster nodes of different speeds, so single-run times are
noisy. The magenta runs also pull the full state at every 73-day period
to compute kappa, which adds to its time.
