# magentacheck

How closely does [magenta](https://github.com/OJWatson/magenta)
reproduce
[malariasimulation](https://github.com/mrc-ide/malariasimulation) for
*P. falciparum*?

This repo holds a register of claims (`claims.yml`), each with a
criterion, a measured value and a verdict. A bank of malariasimulation
runs over a grid of scenarios (`grid.csv`) is made once per
malariasimulation release. magenta is run over the same grid at any
commit and compared with the bank. Both models are stochastic, so each
criterion allows for the spread between replicates: each claim is pass,
fail or inconclusive, and malariasimulation is scored against itself (ms
v ms) by the same rule to show what noise alone gives. The approach
follows Pete Winskill’s
[fleetcheck](https://pwinskill.github.io/fleetcheck/). `DESIGN.md`
covers the grid, parity settings, storage and criteria.

magenta is checked twice: as it is, and aligned with malariasimulation,
with malariasimulation’s five fixed biting groups and one infection draw
per bitten person-day, the two things the models do differently by
design. fleet, a deterministic twin of malariasimulation, is drawn
alongside.

This checks that one model reproduces the other. It does not validate
either model against data.

## Scoreboard

Each verdict has the pooled difference from malariasimulation under it.
Each claim links to its criterion, measurement and figure on the
[evidence
page](https://ojwatson.github.io/magentacheck/articles/evidence.html);
[methods](https://ojwatson.github.io/magentacheck/articles/methods.html)
says how verdicts are decided.

37 claims against malariasimulation 3.0.0 (parity configuration,
mosquito ODE; interventions from ms-3.0.0-interventions):

  - **magenta** 1466b16, interventions e182b77: 15 pass, 12 fail, 9
    inconclusive, 1 untested
  - **magenta aligned** feaf9f6, interventions e182b77: 27 pass (2
    open), 6 fail, 3 inconclusive, 1 untested
  - **ms v ms**, malariasimulation’s odd replicates against its even
    ones: 33 pass, 1 fail, 2 inconclusive, 1 untested

<table>
<colgroup>
<col style="width: 25%" />
<col style="width: 25%" />
<col style="width: 25%" />
<col style="width: 25%" />
</colgroup>
<thead>
<tr class="header">
<th style="text-align: left;">Claim</th>
<th style="text-align: left;">magenta</th>
<th style="text-align: left;">aligned</th>
<th style="text-align: left;">ms v ms</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td style="text-align: left;"><strong>Requested EIR</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#eir-on-target">eir-on-target</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.8%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><strong>Transmission</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir">realised-eir</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa">kappa</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density">mosquito-density</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate">sporozoite-rate</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Burden</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir">pfpr-eir</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all">clinical-all</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5">clinical-u5</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+0.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all">severe-all</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+1.8%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+1.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-all">infections-all</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+6.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treated-all">treated-all</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5">severe-u5</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+1.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.5%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Age profiles</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age">prevalence-age</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−1.2%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-age">infections-age</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+4.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age">clinical-age</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-age">severe-age</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">+1.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.8%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age">states-age</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure">age-structure</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><strong>Immunity</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib">immunity-ib</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.2%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica">immunity-ica</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−1.4%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm">immunity-icm</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id">immunity-id</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.1%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−3.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva">immunity-iva</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.0%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm">immunity-ivm</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Per-infection probabilities</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection">prob-infection</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical">prob-clinical</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict open">open</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe">prob-severe</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.1%</span></td>
<td style="text-align: left;"><span class="verdict open">open</span><br />
<span class="pooled">+1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect">prob-detect</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><strong>Treatment and seasonality</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage">treatment-coverage</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal">seasonal</a></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-change">treatment-change</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.3%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#population-size">population-size</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">+0.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.4%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Interventions</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#intervention-reduction">intervention-reduction</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2 pts</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.4 pts</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1 pts</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Stochastic behaviour</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread">replicate-spread</a></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">SD ×1.10</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">SD ×0.98</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">SD ×0.90 underpowered</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in">burn-in</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible">seed-reproducible</a></td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Speed</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#speed">speed</a></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">0.27–0.91×</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">0.30–0.58×</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">0.98–1.02×</span></td>
</tr>
</tbody>
</table>

## Use

Runs go on the DIDE cluster; mount the share first. The scripts in
`analysis/` are run interactively, in order (`analysis/README.md`):

1.  `01_malariasimulation_bank.R` makes the malariasimulation bank, once
    per release.
3.  `02_magenta.R` runs magenta at a commit over the same grid.
5.  `03_compare.R` writes the scoreboard and publishes the evidence
    site.

Both simulators read the same `params.yml` and `grid.csv`.

| Folder       | What                                                                                  |
| ------------ | ------------------------------------------------------------------------------------- |
| `analysis/`  | the run code for both models and the three scripts                                    |
| `R/`         | collecting runs, comparison statistics, claims evaluation, the scoreboard and figures |
| `data/`      | summaries per label: `ms-<version>` (bank), `magenta-<sha7>`                          |
| `report/`    | the scoreboard as a table                                                             |
| `vignettes/` | the evidence page (one section and figure per claim) and the methods page             |
