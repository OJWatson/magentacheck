# Infections per bite

malariasimulation draws one infection chance for each person bitten in a
day, with probability b, however many infectious bites they received.
magenta draws for each infectious bite, so a person bitten k times in a
day is infected with probability 1 - (1 - b)^k. This is the Griffin et
al. force of infection, b times the EIR. The two agree when bites are
rare and part at high EIR, where people are bitten more than once a day.
Both count at most one new infection per person per day.

[fleet](https://github.com/pwinskill/fleet) is a deterministic
mean-field twin of malariasimulation. Its parameter `bite_dedup` is 1 by
default, one draw per bitten person-day as malariasimulation, and 0 lets
every bite infect, as magenta. Running it both ways on the same
malariasimulation parameters (the parity configuration, transmission
group, mean over years 4 to 10, `analysis/04_fleet.R`) isolates the
effect of the draw from everything else in the two models. The stored
fleet values are in fleet-0.0.0.9006; the vignette reads only those and
the stored runs.

## What it explains

The per-bite draw reproduces magenta’s extra infections: at EIR 128
fleet gives +24.4% infections against +24.6% in magenta over
malariasimulation, and the age bands follow, with the larger excess in
older people who are bitten more. It does not reproduce the clinical
gap. In fleet the switch moves clinical incidence by +0.2% to +0.9% and
PfPR 2-10 by +0.2% to +0.3%, while magenta is +2.5% and +4.1% in
clinical incidence at EIR 64 and 128. Extra infections do not become
many more cases or more prevalent infections. magenta’s PfPR 2-10 is
about 1% below malariasimulation, not above. magenta’s clinical excess
has another cause. Biting heterogeneity is the candidate and is being
tested.

fleet itself sits about 1 to 2% below malariasimulation (infections,
PfPR 2-10 and the realised EIR), so the comparison here is fleet against
itself, not against malariasimulation.

## All ages

![](fleet_files/figure-html/all-1.png)

| metric     | EIR | fleet, per bite vs one draw (%) | magenta vs malariasimulation (%) |
| :--------- | --: | ------------------------------: | -------------------------------: |
| infections |   8 |                             2.4 |                              2.1 |
| infections |  32 |                             8.9 |                              8.8 |
| infections |  64 |                            15.3 |                             15.7 |
| infections | 128 |                            24.4 |                             24.6 |
| clinical   |   8 |                             0.2 |                              0.5 |
| clinical   |  32 |                             0.3 |                              1.6 |
| clinical   |  64 |                             0.4 |                              2.5 |
| clinical   | 128 |                             0.9 |                              4.1 |
| PfPR 2-10  |   8 |                             0.2 |                            \-1.0 |
| PfPR 2-10  |  32 |                             0.3 |                            \-1.1 |
| PfPR 2-10  |  64 |                             0.3 |                            \-1.0 |
| PfPR 2-10  | 128 |                             0.3 |                            \-1.0 |

## Infections by age band

![](fleet_files/figure-html/inf-age-1.png)

## Clinical incidence by age band

In fleet the per-bite draw moves clinical incidence by about 1% or less
in children under 15 and more in adults (+6.0% at 20-40 and +10.6% at
40+ at EIR 128), who carry few cases. In magenta children are +5.9% at
2-5 and +4.9% at 5-10, where fleet gives +0.8% and +0.5%.

![](fleet_files/figure-html/clin-age-1.png)
