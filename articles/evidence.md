# Evidence

Every figure shows four runs:

  - **magenta** as it is (pink).
  - **magenta aligned** with malariasimulation (orange): the same
    magenta with malariasimulation’s five fixed biting groups in place
    of its lognormal biting rates, and one infection draw per bitten
    person-day in place of one per infectious bite. These are the two
    things the models do differently by design.
  - **malariasimulation** (blue), the reference, with mosquitoes as an
    ODE and its parameters set to magenta’s.
  - **fleet** (green), Pete Winskill’s deterministic twin of
    malariasimulation.

For each claim the first figure has the values, one point per replicate
and a line through the means. The second has magenta’s and magenta
aligned’s difference from malariasimulation with its 90% confidence
interval. A point is filled when the interval is inside the claim’s
tolerance (the dashed lines), a cross when it is wholly outside and open
when the runs cannot tell. A claim passes when at least 90% of its cells
are filled and none is a cross. Scenarios where a run misses its
requested EIR by more than 2% are left out of the comparisons for that
run.

magenta **1466b16** against malariasimulation **3.0.0** (parity
configuration, mosquito ODE), 37 claims: 12 pass, 23 fail. Aligned with
malariasimulation (magenta **feaf9f6** with five biting groups and one
infection draw per bitten person-day): 16 pass, 19 fail.

| magenta  | aligned  | Claim                                       | Criterion                                                                                                                                              | Measured (magenta)                                                                                                                                                                                                                                                                    |
| -------- | -------- | ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **FAIL** | **FAIL** | [eir-on-target](#eir-on-target)             | realised EIR within 2% of the requested EIR in every perennial scenario without interventions                                                          | within 2% of the requested EIR in 15 of 17 scenarios in magenta and 15 in malariasimulation; not shown to be in eir0.5 (magenta -1.0%), eir1\_ft0 (malariasimulation +1.5%), eir1\_ft80 (magenta -3.3%), eir64\_n1e4 (malariasimulation +1.5%), left out of the comparisons           |
| pass     | **FAIL** | [realised-eir](#realised-eir)               | equivalent within 2% at every EIR                                                                                                                      | equivalent within 2% in 8 of 8 cells, different in 0; median difference 0.8%, largest -0.8% at eir16; a magenta run is outside malariasimulation’s replicate band in 44% of cells, a malariasimulation run in 22% (eir0.5 left out, EIR off target)                                   |
| pass     | **FAIL** | [kappa](#kappa)                             | equivalent within 2% at every EIR                                                                                                                      | equivalent within 2% in 8 of 8 cells, different in 0; median difference 0.7%, largest -0.9% at eir1; a magenta run is outside malariasimulation’s replicate band in 40% of cells, a malariasimulation run in 24% (eir0.5 left out, EIR off target)                                    |
| pass     | pass     | [mosquito-density](#mosquito-density)       | equivalent within 1% at every EIR                                                                                                                      | equivalent within 1% in 8 of 8 cells, different in 0; median difference 0.3%, largest -0.4% at eir64; a magenta run is outside malariasimulation’s replicate band in 88% of cells, a malariasimulation run in 24% (eir0.5 left out, EIR off target)                                   |
| pass     | pass     | [sporozoite-rate](#sporozoite-rate)         | equivalent within 3% at every EIR                                                                                                                      | equivalent within 3% in 8 of 8 cells, different in 0; median difference 0.4%, largest -0.7% at eir1; a magenta run is outside malariasimulation’s replicate band in 27% of cells, a malariasimulation run in 24% (eir0.5 left out, EIR off target)                                    |
| pass     | **FAIL** | [pfpr-eir](#pfpr-eir)                       | equivalent within 2% at every EIR                                                                                                                      | equivalent within 2% in 8 of 8 cells, different in 0; median difference 1.0%, largest -1.1% at eir32; a magenta run is outside malariasimulation’s replicate band in 63% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                                   |
| **FAIL** | pass     | [clinical-all](#clinical-all)               | equivalent within 3% at every EIR                                                                                                                      | equivalent within 3% in 6 of 8 cells, different in 1; median difference 1.6%, largest +4.1% at eir128; a magenta run is outside malariasimulation’s replicate band in 74% of cells, a malariasimulation run in 31% (eir0.5 left out, EIR off target)                                  |
| **FAIL** | pass     | [clinical-u5](#clinical-u5)                 | equivalent within 3% at every EIR                                                                                                                      | equivalent within 3% in 7 of 8 cells, different in 1; median difference 1.2%, largest +3.9% at eir128; a magenta run is outside malariasimulation’s replicate band in 59% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                                  |
| **FAIL** | **FAIL** | [severe-all](#severe-all)                   | equivalent within 5% at every EIR                                                                                                                      | equivalent within 5% in 6 of 8 cells, different in 0; median difference 1.8%, largest +5.3% at eir128; a magenta run is outside malariasimulation’s replicate band in 57% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                                  |
| **FAIL** | pass     | [infections-all](#infections-all)           | equivalent within 3% at every EIR                                                                                                                      | equivalent within 3% in 4 of 8 cells, different in 4; median difference 3.2%, largest +24.6% at eir128; a magenta run is outside malariasimulation’s replicate band in 81% of cells, a malariasimulation run in 29% (eir0.5 left out, EIR off target)                                 |
| **FAIL** | pass     | [treated-all](#treated-all)                 | equivalent within 3% at every EIR                                                                                                                      | equivalent within 3% in 6 of 8 cells, different in 1; median difference 1.5%, largest +4.1% at eir128; a magenta run is outside malariasimulation’s replicate band in 77% of cells, a malariasimulation run in 30% (eir0.5 left out, EIR off target)                                  |
| **FAIL** | **FAIL** | [severe-u5](#severe-u5)                     | equivalent within 5% at every EIR                                                                                                                      | equivalent within 5% in 6 of 8 cells, different in 0; median difference 2.0%, largest +4.7% at eir128; a magenta run is outside malariasimulation’s replicate band in 58% of cells, a malariasimulation run in 21% (eir0.5 left out, EIR off target)                                  |
| **FAIL** | **FAIL** | [prevalence-age](#prevalence-age)           | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 59 of 64 cells, different in 1; median difference 0.6%, largest -6.5% at 1-2, eir128; a magenta run is outside malariasimulation’s replicate band in 55% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                           |
| **FAIL** | pass     | [infections-age](#infections-age)           | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 41 of 64 cells, different in 18; median difference 2.9%, largest +29.6% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 68% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target)                         |
| **FAIL** | **FAIL** | [clinical-age](#clinical-age)               | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 48 of 64 cells, different in 7; median difference 2.4%, largest +15.2% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 69% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                          |
| **FAIL** | **FAIL** | [severe-age](#severe-age)                   | equivalent within 10% in every age band at every EIR                                                                                                   | equivalent within 10% in 36 of 64 cells, different in 3; median difference 3.6%, largest +38.7% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 33% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                         |
| **FAIL** | **FAIL** | [states-age](#states-age)                   | equivalent within 5% in every band and state holding at least 1% of the band, at every EIR                                                             | equivalent within 5% in 184 of 210 cells, different in 9; median difference 1.1%, largest +11.7% at S, 1-2, eir128; a magenta run is outside malariasimulation’s replicate band in 61% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target)                     |
| pass     | pass     | [age-structure](#age-structure)             | share of the population in each age band equivalent within 1% at every EIR                                                                             | equivalent within 1% in 62 of 64 cells, different in 0; median difference 0.1%, largest +0.5% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 26% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                           |
| **FAIL** | **FAIL** | [immunity-ib](#immunity-ib)                 | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 60 of 64 cells, different in 1; median difference 2.3%, largest -5.3% at 20-40, eir128; a magenta run is outside malariasimulation’s replicate band in 73% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                         |
| **FAIL** | **FAIL** | [immunity-ica](#immunity-ica)               | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 55 of 64 cells, different in 2; median difference 1.3%, largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 58% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                             |
| pass     | pass     | [immunity-icm](#immunity-icm)               | equivalent within 5% in the 0-1 and 1-2 bands at every EIR                                                                                             | equivalent within 5% in 16 of 16 cells, different in 0; median difference 0.5%, largest +2.3% at 0-1, eir128; a magenta run is outside malariasimulation’s replicate band in 50% of cells, a malariasimulation run in 31% (eir0.5 left out, EIR off target)                           |
| **FAIL** | **FAIL** | [immunity-id](#immunity-id)                 | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 53 of 64 cells, different in 6; median difference 1.5%, largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target)                             |
| **FAIL** | **FAIL** | [immunity-iva](#immunity-iva)               | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 53 of 64 cells, different in 6; median difference 1.4%, largest -6.9% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                             |
| pass     | pass     | [immunity-ivm](#immunity-ivm)               | equivalent within 5% in the 0-1 and 1-2 bands at every EIR                                                                                             | equivalent within 5% in 16 of 16 cells, different in 0; median difference 0.4%, largest +0.8% at 0-1, eir128; a magenta run is outside malariasimulation’s replicate band in 35% of cells, a malariasimulation run in 32% (eir0.5 left out, EIR off target)                           |
| pass     | pass     | [prob-infection](#prob-infection)           | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 64 of 64 cells, different in 0; median difference 0.1%, largest +0.7% at 5-10, eir64; a magenta run is outside malariasimulation’s replicate band in 56% of cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target)                           |
| **FAIL** | open     | [prob-clinical](#prob-clinical)             | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 54 of 64 cells, different in 5; median difference 0.5%, largest -8.3% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 68% of cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target)                           |
| **FAIL** | **FAIL** | [prob-severe](#prob-severe)                 | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 39 of 64 cells, different in 11; median difference 1.9%, largest -12.7% at 20-40, eir64; a magenta run is outside malariasimulation’s replicate band in 67% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target)                        |
| pass     | pass     | [prob-detect](#prob-detect)                 | equivalent within 5% in every age band at every EIR                                                                                                    | equivalent within 5% in 64 of 64 cells, different in 0; median difference 0.0%, largest -0.5% at 20-40, eir32; a magenta run is outside malariasimulation’s replicate band in 66% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target)                          |
| **FAIL** | **FAIL** | [treatment-coverage](#treatment-coverage)   | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with ft = 0 and 0.8                                                            | equivalent within 3% in 7 of 8 cells, different in 1; median difference 1.6%, largest -3.6% at pfpr\_2\_10, eir64\_ft80; a magenta run is outside malariasimulation’s replicate band in 79% of cells, a malariasimulation run in 24% (eir1\_ft0, eir1\_ft80 left out, EIR off target) |
| **FAIL** | **FAIL** | [seasonal](#seasonal)                       | PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with fleetcheck’s seasonal profile and a Sahelian one                          | equivalent within 3% in 2 of 12 cells, different in 4; median difference 3.1%, largest -7.5% at pfpr\_2\_10, eir64\_sahel; a magenta run is outside malariasimulation’s replicate band in 85% of cells, a malariasimulation run in 32%                                                |
| **FAIL** | **FAIL** | [treatment-change](#treatment-change)       | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64, treatment rising from 40% to 80% at year 5                                       | equivalent within 3% in 3 of 4 cells, different in 0; median difference 1.3%, largest -2.7% at pfpr\_2\_10, eir64\_ftstep; a magenta run is outside malariasimulation’s replicate band in 82% of cells, a malariasimulation run in 25%                                                |
| **FAIL** | pass     | [population-size](#population-size)         | PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64 with 10,000 people                                                                | equivalent within 3% in 1 of 2 cells, different in 0; median difference 1.2%, largest +1.6% at clin\_all, eir8\_n1e4; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 30% (eir64\_n1e4 left out, EIR off target)              |
| reported | reported | [intervention-impact](#intervention-impact) | none, the reductions are reported, not tested                                                                                                          | reductions in magenta are -58 to -6 percentage points from malariasimulation’s over 24 cells; furthest for sev\_all at eir64\_itn\_irs, 27% against 85%                                                                                                                               |
| pass     | pass     | [replicate-spread](#replicate-spread)       | ratio of between-replicate SDs inside its 95% F interval in at least 90% of cells (realised EIR, PfPR2-10, clinical and severe incidence at every EIR) | SD ratio 0.51 to 1.98; outside the 95% interval in 0 of 32 cells (eir0.5 left out, EIR off target)                                                                                                                                                                                    |
| **FAIL** | **FAIL** | [burn-in](#burn-in)                         | slope over years 4-10 no more than 0.5% per year (plus noise) for realised EIR, PfPR2-10, clinical and severe incidence at every EIR                   | magenta flat in 31 of 32 cells, largest +1.09%/yr (sev\_all, eir4); malariasimulation flat in 32, largest +1.33%/yr (sev\_all, eir1) (eir0.5 left out, EIR off target)                                                                                                                |
| untested | untested | [seed-reproducible](#seed-reproducible)     | identical outputs from two runs with the same seed                                                                                                     | needs a repeat run of one scenario with the same seed                                                                                                                                                                                                                                 |
| pass     | pass     | [speed](#speed)                             | mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation’s with individual mosquitoes at every EIR             | magenta takes 0.27x to 0.91x the time of malariasimulation with individual mosquitoes; 4 to 94 min against 16 to 104                                                                                                                                                                  |

## Requested EIR

### eir-on-target

magenta delivers the EIR it is asked for, as malariasimulation does.

*Criterion:* realised EIR within 2% of the requested EIR in every
perennial scenario without interventions.  
*magenta:* **FAIL**. within 2% of the requested EIR in 15 of 17
scenarios in magenta and 15 in malariasimulation; not shown to be in
eir0.5 (magenta -1.0%), eir1\_ft0 (malariasimulation +1.5%), eir1\_ft80
(magenta -3.3%), eir64\_n1e4 (malariasimulation +1.5%), left out of the
comparisons.  
*magenta aligned:* **FAIL**. within 2% of the requested EIR in 14 of 17
scenarios in magenta and 15 in malariasimulation; not shown to be in
eir0.5 (magenta -1.3%), eir1\_ft0 (malariasimulation +1.5%), eir1\_ft80
(magenta -1.2%), eir8\_ft80 (magenta -1.9%), eir64\_n1e4
(malariasimulation +1.5%), left out of the comparisons.

Both models are started at the equilibrium for the requested EIR.
Scenarios where either model is not shown to be within 2% of it are left
out of the comparisons that follow, since the two models are then not
given the same transmission. In the seasonal, intervention and dynamics
scenarios the EIR moves away from the request by design (seasonality
lowers the annual mean in both models), so these are not tested here and
are compared as run.

![](evidence_files/figure-html/target-eir-on-target-1.png)

## Transmission

### realised-eir

Realised EIR (adult equivalent) matches malariasimulation across
transmission intensity.

*Criterion:* equivalent within 2% at every EIR.  
*magenta:* pass. equivalent within 2% in 8 of 8 cells, different in 0;
median difference 0.8%, largest -0.8% at eir16; a magenta run is outside
malariasimulation’s replicate band in 44% of cells, a malariasimulation
run in 22% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 2% in 6 of 8 cells,
different in 0; median difference 0.9%, largest -1.6% at eir4; a magenta
run is outside malariasimulation’s replicate band in 47% of cells, a
malariasimulation run in 22% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-realised-eir-1.png)![](evidence_files/figure-html/fig-realised-eir-1.png)

### kappa

Human-to-mosquito infectivity (kappa) matches malariasimulation.

*Criterion:* equivalent within 2% at every EIR.  
*magenta:* pass. equivalent within 2% in 8 of 8 cells, different in 0;
median difference 0.7%, largest -0.9% at eir1; a magenta run is outside
malariasimulation’s replicate band in 40% of cells, a malariasimulation
run in 24% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 2% in 6 of 8 cells,
different in 0; median difference 0.9%, largest -1.5% at eir4; a magenta
run is outside malariasimulation’s replicate band in 46% of cells, a
malariasimulation run in 24% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-kappa-1.png)![](evidence_files/figure-html/fig-kappa-1.png)

### mosquito-density

Mosquito density per adult-equivalent human (m) at equilibrium matches
malariasimulation.

*Criterion:* equivalent within 1% at every EIR.  
*magenta:* pass. equivalent within 1% in 8 of 8 cells, different in 0;
median difference 0.3%, largest -0.4% at eir64; a magenta run is outside
malariasimulation’s replicate band in 88% of cells, a malariasimulation
run in 24% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 1% in 8 of 8 cells, different
in 0; median difference 0.3%, largest -0.4% at eir64; a magenta run is
outside malariasimulation’s replicate band in 88% of cells, a
malariasimulation run in 24% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-mosquito-density-1.png)![](evidence_files/figure-html/fig-mosquito-density-1.png)

### sporozoite-rate

The sporozoite rate in biting mosquitoes matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* pass. equivalent within 3% in 8 of 8 cells, different in 0;
median difference 0.4%, largest -0.7% at eir1; a magenta run is outside
malariasimulation’s replicate band in 27% of cells, a malariasimulation
run in 24% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 3% in 8 of 8 cells, different
in 0; median difference 0.5%, largest -1.3% at eir4; a magenta run is
outside malariasimulation’s replicate band in 26% of cells, a
malariasimulation run in 24% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-sporozoite-rate-1.png)![](evidence_files/figure-html/fig-sporozoite-rate-1.png)

## Burden

### pfpr-eir

Microscopy PfPR in 2-10 year olds matches malariasimulation across
transmission intensity.

*Criterion:* equivalent within 2% at every EIR.  
*magenta:* pass. equivalent within 2% in 8 of 8 cells, different in 0;
median difference 1.0%, largest -1.1% at eir32; a magenta run is outside
malariasimulation’s replicate band in 63% of cells, a malariasimulation
run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 2% in 5 of 8 cells,
different in 0; median difference 1.3%, largest -1.6% at eir4; a magenta
run is outside malariasimulation’s replicate band in 78% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-pfpr-eir-1.png)![](evidence_files/figure-html/fig-pfpr-eir-1.png)

### clinical-all

Clinical incidence, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. equivalent within 3% in 6 of 8 cells, different in
1; median difference 1.6%, largest +4.1% at eir128; a magenta run is
outside malariasimulation’s replicate band in 74% of cells, a
malariasimulation run in 31% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 3% in 8 of 8 cells, different
in 0; median difference 0.8%, largest +2.6% at eir128; a magenta run is
outside malariasimulation’s replicate band in 55% of cells, a
malariasimulation run in 31% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-clinical-all-1.png)![](evidence_files/figure-html/fig-clinical-all-1.png)

### clinical-u5

Clinical incidence in under-fives matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. equivalent within 3% in 7 of 8 cells, different in
1; median difference 1.2%, largest +3.9% at eir128; a magenta run is
outside malariasimulation’s replicate band in 59% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 3% in 8 of 8 cells, different
in 0; median difference 1.6%, largest +2.4% at eir128; a magenta run is
outside malariasimulation’s replicate band in 54% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-clinical-u5-1.png)![](evidence_files/figure-html/fig-clinical-u5-1.png)

### severe-all

Severe incidence, all ages, matches malariasimulation.

*Criterion:* equivalent within 5% at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 6 of 8 cells, different in
0; median difference 1.8%, largest +5.3% at eir128; a magenta run is
outside malariasimulation’s replicate band in 57% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 7 of 8 cells,
different in 0; median difference 0.9%, largest +4.6% at eir128; a
magenta run is outside malariasimulation’s replicate band in 50% of
cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-severe-all-1.png)![](evidence_files/figure-html/fig-severe-all-1.png)

### infections-all

The incidence of new infections, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. equivalent within 3% in 4 of 8 cells, different in
4; median difference 3.2%, largest +24.6% at eir128; a magenta run is
outside malariasimulation’s replicate band in 81% of cells, a
malariasimulation run in 29% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 3% in 8 of 8 cells, different
in 0; median difference 0.4%, largest -1.0% at eir1; a magenta run is
outside malariasimulation’s replicate band in 24% of cells, a
malariasimulation run in 29% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-infections-all-1.png)![](evidence_files/figure-html/fig-infections-all-1.png)

### treated-all

The rate of treatment, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. equivalent within 3% in 6 of 8 cells, different in
1; median difference 1.5%, largest +4.1% at eir128; a magenta run is
outside malariasimulation’s replicate band in 77% of cells, a
malariasimulation run in 30% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 3% in 8 of 8 cells, different
in 0; median difference 0.8%, largest +2.4% at eir128; a magenta run is
outside malariasimulation’s replicate band in 56% of cells, a
malariasimulation run in 30% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-treated-all-1.png)![](evidence_files/figure-html/fig-treated-all-1.png)

### severe-u5

Severe incidence in under-fives matches malariasimulation.

*Criterion:* equivalent within 5% at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 6 of 8 cells, different in
0; median difference 2.0%, largest +4.7% at eir128; a magenta run is
outside malariasimulation’s replicate band in 58% of cells, a
malariasimulation run in 21% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 7 of 8 cells,
different in 0; median difference 1.7%, largest +4.9% at eir128; a
magenta run is outside malariasimulation’s replicate band in 53% of
cells, a malariasimulation run in 21% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-severe-u5-1.png)![](evidence_files/figure-html/fig-severe-u5-1.png)

## Age profiles

### prevalence-age

Microscopy prevalence by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 59 of 64 cells, different
in 1; median difference 0.6%, largest -6.5% at 1-2, eir128; a magenta
run is outside malariasimulation’s replicate band in 55% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 58 of 64 cells,
different in 1; median difference 0.8%, largest -6.5% at 1-2, eir128; a
magenta run is outside malariasimulation’s replicate band in 61% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-prevalence-age-1.png)![](evidence_files/figure-html/fig-prevalence-age-1.png)

### infections-age

The incidence of new infections by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 41 of 64 cells, different
in 18; median difference 2.9%, largest +29.6% at 40+, eir128; a magenta
run is outside malariasimulation’s replicate band in 68% of cells, a
malariasimulation run in 27% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 5% in 60 of 64 cells,
different in 0; median difference 0.7%, largest -5.2% at 0-1, eir4; a
magenta run is outside malariasimulation’s replicate band in 41% of
cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-infections-age-1.png)![](evidence_files/figure-html/fig-infections-age-1.png)

### clinical-age

Clinical incidence by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 48 of 64 cells, different
in 7; median difference 2.4%, largest +15.2% at 40+, eir128; a magenta
run is outside malariasimulation’s replicate band in 69% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 55 of 64 cells,
different in 0; median difference 1.3%, largest -5.9% at 0-1, eir4; a
magenta run is outside malariasimulation’s replicate band in 58% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-clinical-age-1.png)![](evidence_files/figure-html/fig-clinical-age-1.png)

### severe-age

Severe incidence by age band matches malariasimulation.

*Criterion:* equivalent within 10% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 10% in 36 of 64 cells, different
in 3; median difference 3.6%, largest +38.7% at 40+, eir128; a magenta
run is outside malariasimulation’s replicate band in 33% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 10% in 39 of 64 cells,
different in 1; median difference 2.4%, largest -23.8% at 40+, eir8; a
magenta run is outside malariasimulation’s replicate band in 32% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

Severe cases are rare outside young children, so the counts in older
bands are small and their intervals wide; the wider tolerance reflects
that.

![](evidence_files/figure-html/val-severe-age-1.png)![](evidence_files/figure-html/fig-severe-age-1.png)

### states-age

The share of each age band in S, D, A, U and T matches
malariasimulation.

*Criterion:* equivalent within 5% in every band and state holding at
least 1% of the band, at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 184 of 210 cells, different
in 9; median difference 1.1%, largest +11.7% at S, 1-2, eir128; a
magenta run is outside malariasimulation’s replicate band in 61% of
cells, a malariasimulation run in 27% (eir0.5 left out, EIR off
target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 183 of 210 cells,
different in 10; median difference 1.0%, largest +12.0% at S, 1-2,
eir128; a magenta run is outside malariasimulation’s replicate band in
61% of cells, a malariasimulation run in 27% (eir0.5 left out, EIR off
target).

malariasimulation has no prophylaxis state: a treated person returns to
S and is protected there. magenta holds them in P, so magenta’s S here
is S + P.

![](evidence_files/figure-html/val-states-age-1.png)![](evidence_files/figure-html/fig-states-age-1.png)

### age-structure

The population age structure matches malariasimulation.

*Criterion:* share of the population in each age band equivalent within
1% at every EIR.  
*magenta:* pass. equivalent within 1% in 62 of 64 cells, different in 0;
median difference 0.1%, largest +0.5% at 40+, eir128; a magenta run is
outside malariasimulation’s replicate band in 26% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 1% in 59 of 64 cells,
different in 0; median difference 0.2%, largest +0.7% at 40+, eir1; a
magenta run is outside malariasimulation’s replicate band in 28% of
cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target).

Both models have exponential lifetimes with a mean of 21 years. magenta
removes people at 100 years, so its ages are an exponential cut off at
100. malariasimulation starts from ages cut off at 100 but has no limit
afterwards, so its 40+ share rises through a run (1.1% above magenta’s
at year 4, 2.4% at year 10). The parity configuration caps
malariasimulation at 100 years too.

![](evidence_files/figure-html/val-age-structure-1.png)![](evidence_files/figure-html/fig-age-structure-1.png)

## Immunity

### immunity-ib

Pre-erythrocytic immunity (IB) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 60 of 64 cells, different
in 1; median difference 2.3%, largest -5.3% at 20-40, eir128; a magenta
run is outside malariasimulation’s replicate band in 73% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 60 of 64 cells,
different in 1; median difference 2.6%, largest -5.2% at 20-40, eir128;
a magenta run is outside malariasimulation’s replicate band in 74% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-ib-1.png)![](evidence_files/figure-html/fig-immunity-ib-1.png)

### immunity-ica

Acquired clinical immunity (ICA) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 55 of 64 cells, different
in 2; median difference 1.3%, largest -7.0% at 0-1, eir8; a magenta run
is outside malariasimulation’s replicate band in 58% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 53 of 64 cells,
different in 4; median difference 2.1%, largest -6.9% at 0-1, eir4; a
magenta run is outside malariasimulation’s replicate band in 79% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-ica-1.png)![](evidence_files/figure-html/fig-immunity-ica-1.png)

### immunity-icm

Maternal clinical immunity (ICM) in infants matches malariasimulation.

*Criterion:* equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
*magenta:* pass. equivalent within 5% in 16 of 16 cells, different in 0;
median difference 0.5%, largest +2.3% at 0-1, eir128; a magenta run is
outside malariasimulation’s replicate band in 50% of cells, a
malariasimulation run in 31% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 5% in 16 of 16 cells,
different in 0; median difference 1.0%, largest -1.3% at 1-2, eir8; a
magenta run is outside malariasimulation’s replicate band in 47% of
cells, a malariasimulation run in 31% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-icm-1.png)![](evidence_files/figure-html/fig-immunity-icm-1.png)

### immunity-id

Detection immunity (ID) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 53 of 64 cells, different
in 6; median difference 1.5%, largest -7.0% at 0-1, eir8; a magenta run
is outside malariasimulation’s replicate band in 60% of cells, a
malariasimulation run in 27% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 50 of 64 cells,
different in 8; median difference 2.9%, largest -7.3% at 0-1, eir128; a
magenta run is outside malariasimulation’s replicate band in 90% of
cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-id-1.png)![](evidence_files/figure-html/fig-immunity-id-1.png)

### immunity-iva

Acquired severe-disease immunity (IVA) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 53 of 64 cells, different
in 6; median difference 1.4%, largest -6.9% at 0-1, eir8; a magenta run
is outside malariasimulation’s replicate band in 60% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 51 of 64 cells,
different in 7; median difference 2.5%, largest -7.1% at 0-1, eir128; a
magenta run is outside malariasimulation’s replicate band in 85% of
cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-iva-1.png)![](evidence_files/figure-html/fig-immunity-iva-1.png)

### immunity-ivm

Maternal severe-disease immunity (IVM) in infants matches
malariasimulation.

*Criterion:* equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
*magenta:* pass. equivalent within 5% in 16 of 16 cells, different in 0;
median difference 0.4%, largest +0.8% at 0-1, eir128; a magenta run is
outside malariasimulation’s replicate band in 35% of cells, a
malariasimulation run in 32% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 5% in 16 of 16 cells,
different in 0; median difference 1.2%, largest -1.5% at 0-1, eir64; a
magenta run is outside malariasimulation’s replicate band in 60% of
cells, a malariasimulation run in 32% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-immunity-ivm-1.png)![](evidence_files/figure-html/fig-immunity-ivm-1.png)

## Per-infection probabilities

### prob-infection

The probability an infectious bite infects (b) by age matches
malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* pass. equivalent within 5% in 64 of 64 cells, different in 0;
median difference 0.1%, largest +0.7% at 5-10, eir64; a magenta run is
outside malariasimulation’s replicate band in 56% of cells, a
malariasimulation run in 26% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 5% in 64 of 64 cells,
different in 0; median difference 0.2%, largest +0.5% at 5-10, eir128; a
magenta run is outside malariasimulation’s replicate band in 67% of
cells, a malariasimulation run in 26% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-prob-infection-1.png)![](evidence_files/figure-html/fig-prob-infection-1.png)

### prob-clinical

The probability an infection is clinical (phi) by age matches
malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 54 of 64 cells, different
in 5; median difference 0.5%, largest -8.3% at 40+, eir128; a magenta
run is outside malariasimulation’s replicate band in 68% of cells, a
malariasimulation run in 28% (eir0.5 left out, EIR off target).  
*magenta aligned:* open. equivalent within 5% in 64 of 64 cells,
different in 0; median difference 0.5%, largest +2.2% at 40+, eir32; a
magenta run is outside malariasimulation’s replicate band in 60% of
cells, a malariasimulation run in 28% (eir0.5 left out, EIR off target).

Open because phi is 6 to 7% lower in magenta in 15 to 40 year olds at
EIR 32 and 64, outside the band. malariasimulation puts people in five
biting groups and magenta draws each person’s relative biting rate from
the lognormal itself. A magenta run with the five groups removes the
gap. It is the same gap as in prob-severe.

![](evidence_files/figure-html/val-prob-clinical-1.png)![](evidence_files/figure-html/fig-prob-clinical-1.png)

### prob-severe

The probability an infection is severe (theta) by age matches
malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. equivalent within 5% in 39 of 64 cells, different
in 11; median difference 1.9%, largest -12.7% at 20-40, eir64; a magenta
run is outside malariasimulation’s replicate band in 67% of cells, a
malariasimulation run in 27% (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 5% in 56 of 64 cells,
different in 0; median difference 1.5%, largest +5.7% at 15-20, eir64; a
magenta run is outside malariasimulation’s replicate band in 58% of
cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target).

Open because theta is 12 to 17% lower in magenta in 15 to 40 year olds
at EIR 32 and 64, outside the band. This is the biting heterogeneity:
five groups in malariasimulation, a continuous lognormal in magenta, and
a magenta run with the five groups removes the gap. Severe incidence in
adults is small, so whole-population severe incidence still agrees
(severe-all).

![](evidence_files/figure-html/val-prob-severe-1.png)![](evidence_files/figure-html/fig-prob-severe-1.png)

### prob-detect

The probability an asymptomatic infection is detected by microscopy (q)
by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* pass. equivalent within 5% in 64 of 64 cells, different in 0;
median difference 0.0%, largest -0.5% at 20-40, eir32; a magenta run is
outside malariasimulation’s replicate band in 66% of cells, a
malariasimulation run in 27% (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. equivalent within 5% in 64 of 64 cells,
different in 0; median difference 0.1%, largest +0.5% at 20-40, eir128;
a magenta run is outside malariasimulation’s replicate band in 83% of
cells, a malariasimulation run in 27% (eir0.5 left out, EIR off target).

![](evidence_files/figure-html/val-prob-detect-1.png)![](evidence_files/figure-html/fig-prob-detect-1.png)

## Treatment and seasonality

### treatment-coverage

PfPR and clinical incidence match malariasimulation with no treatment
and with 80% treatment.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
1, 8 and 64 with ft = 0 and 0.8.  
*magenta:* **FAIL**. equivalent within 3% in 7 of 8 cells, different in
1; median difference 1.6%, largest -3.6% at pfpr\_2\_10, eir64\_ft80; a
magenta run is outside malariasimulation’s replicate band in 79% of
cells, a malariasimulation run in 24% (eir1\_ft0, eir1\_ft80 left out,
EIR off target).  
*magenta aligned:* **FAIL**. equivalent within 3% in 5 of 6 cells,
different in 1; median difference 0.8%, largest -3.8% at pfpr\_2\_10,
eir64\_ft80; a magenta run is outside malariasimulation’s replicate band
in 54% of cells, a malariasimulation run in 23% (eir1\_ft0, eir1\_ft80,
eir8\_ft80 left out, EIR off target).

![](evidence_files/figure-html/val-treatment-coverage-1.png)![](evidence_files/figure-html/fig-treatment-coverage-1.png)

### seasonal

PfPR and clinical incidence match malariasimulation under seasonal
transmission.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
1, 8 and 64 with fleetcheck’s seasonal profile and a Sahelian one.  
*magenta:* **FAIL**. equivalent within 3% in 2 of 12 cells, different in
4; median difference 3.1%, largest -7.5% at pfpr\_2\_10, eir64\_sahel; a
magenta run is outside malariasimulation’s replicate band in 85% of
cells, a malariasimulation run in 32%.  
*magenta aligned:* **FAIL**. equivalent within 3% in 3 of 12 cells,
different in 3; median difference 3.4%, largest -7.4% at pfpr\_2\_10,
eir64\_sahel; a magenta run is outside malariasimulation’s replicate
band in 87% of cells, a malariasimulation run in 32%.

The claim is on means over whole years. Within the year the two differ:
malariasimulation’s rainfall sets the larval carrying capacity, so adult
mosquitoes and the EIR follow the rain by a month or two. magenta scales
the adult mosquito population by the rainfall curve directly, so its EIR
rises and falls earlier.

![](evidence_files/figure-html/series-seasonal-1.png)

![](evidence_files/figure-html/val-seasonal-1.png)![](evidence_files/figure-html/fig-seasonal-1.png)

### treatment-change

PfPR and clinical incidence follow malariasimulation when treatment
coverage rises mid-run.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
8 and 64, treatment rising from 40% to 80% at year 5.  
*magenta:* **FAIL**. equivalent within 3% in 3 of 4 cells, different in
0; median difference 1.3%, largest -2.7% at pfpr\_2\_10, eir64\_ftstep;
a magenta run is outside malariasimulation’s replicate band in 82% of
cells, a malariasimulation run in 25%.  
*magenta aligned:* **FAIL**. equivalent within 3% in 3 of 4 cells,
different in 0; median difference 1.3%, largest -2.8% at pfpr\_2\_10,
eir64\_ftstep; a magenta run is outside malariasimulation’s replicate
band in 79% of cells, a malariasimulation run in 25%.

The comparison window (years 4 to 10) spans the change, so this tests
the response as well as the new level. The evidence page shows both
models through time.

![](evidence_files/figure-html/series-treatment-change-1.png)

![](evidence_files/figure-html/val-treatment-change-1.png)![](evidence_files/figure-html/fig-treatment-change-1.png)

### population-size

Results hold at 10,000 people as at 100,000.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
8 and 64 with 10,000 people.  
*magenta:* **FAIL**. equivalent within 3% in 1 of 2 cells, different in
0; median difference 1.2%, largest +1.6% at clin\_all, eir8\_n1e4; a
magenta run is outside malariasimulation’s replicate band in 60% of
cells, a malariasimulation run in 30% (eir64\_n1e4 left out, EIR off
target).  
*magenta aligned:* pass. equivalent within 3% in 2 of 2 cells, different
in 0; median difference 0.8%, largest +1.0% at clin\_all, eir8\_n1e4; a
magenta run is outside malariasimulation’s replicate band in 31% of
cells, a malariasimulation run in 30% (eir64\_n1e4 left out, EIR off
target).

![](evidence_files/figure-html/val-population-size-1.png)![](evidence_files/figure-html/fig-population-size-1.png)

## Interventions

### intervention-impact

ITNs and IRS lower PfPR, clinical and severe incidence by a similar
amount in both models.

*Criterion:* none, the reductions are reported, not tested.  
*magenta:* reported. reductions in magenta are -58 to -6 percentage
points from malariasimulation’s over 24 cells; furthest for sev\_all at
eir64\_itn\_irs, 27% against 85%.  
*magenta aligned:* reported. reductions in magenta are -59 to -7
percentage points from malariasimulation’s over 24 cells; furthest for
sev\_all at eir64\_itn\_irs, 26% against 85%.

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

| Scenario        | Metric      | magenta | magenta aligned | malariasimulation | fleet |
| :-------------- | :---------- | ------: | --------------: | ----------------: | ----: |
| eir64\_irs      | clin\_all   |     40% |             38% |               87% |   87% |
| eir64\_irs      | clin\_u5    |     41% |             40% |               87% |   87% |
| eir64\_irs      | pfpr\_2\_10 |     28% |             28% |               75% |   75% |
| eir64\_irs      | sev\_all    |     15% |             15% |               64% |   65% |
| eir64\_itn      | clin\_all   |     24% |             23% |               45% |   43% |
| eir64\_itn      | clin\_u5    |     25% |             25% |               47% |   45% |
| eir64\_itn      | pfpr\_2\_10 |     16% |             16% |               37% |   34% |
| eir64\_itn      | sev\_all    |      7% |              6% |               14% |   11% |
| eir64\_itn\_irs | clin\_all   |     56% |             55% |               95% |   95% |
| eir64\_itn\_irs | clin\_u5    |     56% |             56% |               96% |   95% |
| eir64\_itn\_irs | pfpr\_2\_10 |     40% |             40% |               89% |   89% |
| eir64\_itn\_irs | sev\_all    |     27% |             26% |               85% |   84% |
| eir8\_irs       | clin\_all   |     69% |             68% |               99% |   99% |
| eir8\_irs       | clin\_u5    |     70% |             70% |               99% |   99% |
| eir8\_irs       | pfpr\_2\_10 |     57% |             57% |               97% |   97% |
| eir8\_irs       | sev\_all    |     53% |             52% |               98% |   99% |
| eir8\_itn       | clin\_all   |     47% |             46% |               78% |   77% |
| eir8\_itn       | clin\_u5    |     48% |             48% |               80% |   79% |
| eir8\_itn       | pfpr\_2\_10 |     36% |             36% |               70% |   68% |
| eir8\_itn       | sev\_all    |     31% |             32% |               64% |   62% |
| eir8\_itn\_irs  | clin\_all   |     85% |             84% |              100% |  100% |
| eir8\_itn\_irs  | clin\_u5    |     86% |             85% |              100% |  100% |
| eir8\_itn\_irs  | pfpr\_2\_10 |     75% |             75% |               99% |   99% |
| eir8\_itn\_irs  | sev\_all    |     74% |             73% |              100% |  100% |

![](evidence_files/figure-html/series-intervention-impact-1.png)

## Stochastic behaviour

### replicate-spread

magenta’s run-to-run spread is the same as malariasimulation’s.

*Criterion:* ratio of between-replicate SDs inside its 95% F interval in
at least 90% of cells (realised EIR, PfPR2-10, clinical and severe
incidence at every EIR).  
*magenta:* pass. SD ratio 0.51 to 1.98; outside the 95% interval in 0 of
32 cells (eir0.5 left out, EIR off target).  
*magenta aligned:* pass. SD ratio 0.43 to 2.02; outside the 95% interval
in 3 of 32 cells (eir0.5 left out, EIR off target).

magenta’s adult mosquitoes are individuals, so its spread includes the
noise of the mosquito population, which the mosquito ODE does not have.
At 100,000 people this adds little to the spread of the human outcomes.

### burn-in

magenta is settled by year 4, so the comparison window holds steady
state, wherever malariasimulation is.

*Criterion:* slope over years 4-10 no more than 0.5% per year (plus
noise) for realised EIR, PfPR2-10, clinical and severe incidence at
every EIR.  
*magenta:* **FAIL**. magenta flat in 31 of 32 cells, largest +1.09%/yr
(sev\_all, eir4); malariasimulation flat in 32, largest +1.33%/yr
(sev\_all, eir1) (eir0.5 left out, EIR off target).  
*magenta aligned:* **FAIL**. magenta flat in 31 of 32 cells, largest
+1.64%/yr (sev\_all, eir1); malariasimulation flat in 32, largest
+1.33%/yr (sev\_all, eir1) (eir0.5 left out, EIR off target).

### seed-reproducible

A magenta run is reproduced exactly by rerunning it with the same seed.

*Criterion:* identical outputs from two runs with the same seed.  
*magenta:* untested. needs a repeat run of one scenario with the same
seed.  
*magenta aligned:* untested. needs a repeat run of one scenario with the
same seed.

## Speed

### speed

magenta takes no longer than malariasimulation for the same run.

*Criterion:* mean minutes per run (100,000 people, 10 years, one cluster
core) no more than malariasimulation’s with individual mosquitoes at
every EIR.  
*magenta:* pass. magenta takes 0.27x to 0.91x the time of
malariasimulation with individual mosquitoes; 4 to 94 min against 16 to
104.  
*magenta aligned:* pass. magenta takes 0.30x to 0.58x the time of
malariasimulation with individual mosquitoes; 5 to 60 min against 16 to
104.

Against malariasimulation with individual mosquitoes, since magenta’s
mosquitoes are individuals too. Runs share cluster nodes of different
speeds, so single-run times are noisy. The magenta runs also pull the
full state at every 73-day period to compute kappa, which adds to its
time.
