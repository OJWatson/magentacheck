# Evidence

Each claim compares magenta with malariasimulation, the reference, over
a grid of scenarios run 10 times each with 100,000 people. Every figure
shows four runs: **magenta** as it is, **magenta aligned** with
malariasimulation’s biting groups and infection draw,
**malariasimulation**, and **fleet**, its deterministic twin. A claim
passes when magenta’s pooled difference from malariasimulation is inside
the tolerance and fails when it is clearly outside;
[Methods](https://ojwatson.github.io/magentacheck/articles/methods.md)
has the rule.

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
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
</colgroup>
<thead>
<tr class="header">
<th style="text-align: left;">Claim</th>
<th style="text-align: left;">Criterion</th>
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
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#eir-on-target">eir-on-target</a></td>
<td style="text-align: left;">within 2% of the request, 17 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#realised-eir">realised-eir</a></td>
<td style="text-align: left;">within 2%, 9 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#kappa">kappa</a></td>
<td style="text-align: left;">within 2%, 9 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#mosquito-density">mosquito-density</a></td>
<td style="text-align: left;">within 1%, 9 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#sporozoite-rate">sporozoite-rate</a></td>
<td style="text-align: left;">within 3%, 9 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#pfpr-eir">pfpr-eir</a></td>
<td style="text-align: left;">within 2%, 9 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#clinical-all">clinical-all</a></td>
<td style="text-align: left;">within 3%, 9 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#clinical-u5">clinical-u5</a></td>
<td style="text-align: left;">within 3%, 9 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+0.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#severe-all">severe-all</a></td>
<td style="text-align: left;">within 5%, 9 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+1.8%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+1.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#infections-all">infections-all</a></td>
<td style="text-align: left;">within 3%, 9 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+6.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#treated-all">treated-all</a></td>
<td style="text-align: left;">within 3%, 9 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#severe-u5">severe-u5</a></td>
<td style="text-align: left;">within 5%, 9 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#prevalence-age">prevalence-age</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−1.2%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#infections-age">infections-age</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+4.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#clinical-age">clinical-age</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">+1.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#severe-age">severe-age</a></td>
<td style="text-align: left;">within 10%, 72 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">+1.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.8%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.3%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#states-age">states-age</a></td>
<td style="text-align: left;">within 5%, 233 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#age-structure">age-structure</a></td>
<td style="text-align: left;">within 1%, 72 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#immunity-ib">immunity-ib</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.2%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#immunity-ica">immunity-ica</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−1.4%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.6%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#immunity-icm">immunity-icm</a></td>
<td style="text-align: left;">within 5%, 18 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.4%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−1.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#immunity-id">immunity-id</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.1%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−3.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#immunity-iva">immunity-iva</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−2.0%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#immunity-ivm">immunity-ivm</a></td>
<td style="text-align: left;">within 5%, 18 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#prob-infection">prob-infection</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.1%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.2%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#prob-clinical">prob-clinical</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict open">open</span><br />
<span class="pooled">+0.5%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#prob-severe">prob-severe</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.1%</span></td>
<td style="text-align: left;"><span class="verdict open">open</span><br />
<span class="pooled">+1.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.1%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#prob-detect">prob-detect</a></td>
<td style="text-align: left;">within 5%, 72 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#treatment-coverage">treatment-coverage</a></td>
<td style="text-align: left;">within 3%, 12 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.2%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.7%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.2%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#seasonal">seasonal</a></td>
<td style="text-align: left;">within 3%, 12 cells</td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">−2.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">+0.0%</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#treatment-change">treatment-change</a></td>
<td style="text-align: left;">within 3%, 4 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.3%</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">−0.9%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#population-size">population-size</a></td>
<td style="text-align: left;">within 3%, 4 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#intervention-reduction">intervention-reduction</a></td>
<td style="text-align: left;">reduction within 3 points, 18 cells</td>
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
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#replicate-spread">replicate-spread</a></td>
<td style="text-align: left;">SD ratio 0.8 to 1.25, 36 cells</td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">SD ×1.10</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">SD ×0.98</span></td>
<td style="text-align: left;"><span class="verdict inconclusive">inconclusive</span><br />
<span class="pooled">SD ×0.90 underpowered</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><a href="#burn-in">burn-in</a></td>
<td style="text-align: left;">change within 2%, 36 cells</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.3%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.0%</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">−0.1%</span></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#seed-reproducible">seed-reproducible</a></td>
<td style="text-align: left;">not yet testable</td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
<td style="text-align: left;"><span class="verdict untested">untested</span></td>
</tr>
<tr class="even">
<td style="text-align: left;"><strong>Speed</strong></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
<td style="text-align: left;"></td>
</tr>
<tr class="odd">
<td style="text-align: left;"><a href="#speed">speed</a></td>
<td style="text-align: left;">at most 1× malariasimulation’s time</td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">0.27–0.91×</span></td>
<td style="text-align: left;"><span class="verdict pass">pass</span><br />
<span class="pooled">0.30–0.58×</span></td>
<td style="text-align: left;"><span class="verdict fail">fail</span><br />
<span class="pooled">0.98–1.02×</span></td>
</tr>
</tbody>
</table>

## Requested EIR

### `eir-on-target`

magenta inconclusive aligned pass ms v ms pass

magenta delivers the EIR it is asked for, as malariasimulation does.

**Criterion:** realised EIR within 2% of the requested EIR in every
perennial scenario without interventions.  
**Measured:** magenta −0.0% (−0.5% to +0.4%), τ 1.1%, largest −3.3% at
EIR 1, 80% treated; aligned −0.1% (−0.4% to +0.2%), τ 0.8%, largest
−1.9% at EIR 8, 80% treated.

target · within 2% of the request, 17 cells · ms v ms +0.8%

[![magenta delivers the EIR it is asked for, as malariasimulation
does.](evidence_files/figure-html/eir-on-target.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//eir-on-target.png)

**Note.** Both models are started at the equilibrium for the requested
EIR. Scenarios where either model is not shown to be within 2% of it are
left out of the comparisons that follow, since the two models are then
not given the same transmission. In the seasonal, intervention and
dynamics scenarios the EIR moves away from the request by design
(seasonality lowers the annual mean in both models), so these are not
tested here and are compared as run.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 17    | 14         | 2         | 1 (0)                  | 0                 |                                     |
| aligned | 17    | 14         | 3         | 0 (0)                  | 0                 |                                     |
| ms v ms | 17    | 12         | 5         | 0 (0)                  | 2                 |                                     |

## Transmission

### `realised-eir`

magenta pass aligned pass ms v ms pass

Realised EIR (adult equivalent) matches malariasimulation across
transmission intensity.

**Criterion:** equivalent within 2% at every EIR.  
**Measured:** magenta −0.7% (−0.9% to −0.5%), τ 0.0%, largest −2.0% at
EIR 0.5; aligned −1.0% (−1.2% to −0.7%), τ 0.3%, largest −2.3% at EIR
0.5.

equivalence · within 2%, 9 cells · ms v ms −0.3%

[![Realised EIR (adult equivalent) matches malariasimulation across
transmission
intensity.](evidence_files/figure-html/realised-eir.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//realised-eir.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 8          | 1         | 0 (0)                  | 0                 | 47% (22%)                           |
| aligned | 9     | 5          | 4         | 0 (0)                  | 0                 | 48% (22%)                           |
| ms v ms | 9     | 7          | 2         | 0 (0)                  | 0                 | 37% (31%)                           |

### `kappa`

magenta pass aligned pass ms v ms pass

Human-to-mosquito infectivity (kappa) matches malariasimulation.

**Criterion:** equivalent within 2% at every EIR.  
**Measured:** magenta −0.7% (−0.8% to −0.5%), τ 0.0%, largest −1.7% at
EIR 0.5; aligned −0.9% (−1.2% to −0.7%), τ 0.3%, largest −2.3% at EIR
0.5.

equivalence · within 2%, 9 cells · ms v ms −0.3%

[![Human-to-mosquito infectivity (kappa) matches
malariasimulation.](evidence_files/figure-html/kappa.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//kappa.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 8          | 1         | 0 (0)                  | 0                 | 41% (23%)                           |
| aligned | 9     | 6          | 3         | 0 (0)                  | 0                 | 47% (23%)                           |
| ms v ms | 9     | 6          | 3         | 0 (0)                  | 0                 | 37% (31%)                           |

### `mosquito-density`

magenta pass aligned pass ms v ms pass

Mosquito density per adult-equivalent human (m) at equilibrium matches
malariasimulation.

**Criterion:** equivalent within 1% at every EIR.  
**Measured:** magenta −0.2% (−0.3% to −0.1%), τ 0.1%, largest −0.4% at
EIR 64; aligned −0.2% (−0.3% to −0.1%), τ 0.1%, largest −0.4% at EIR 64.

equivalence · within 1%, 9 cells · ms v ms +0.0%

[![Mosquito density per adult-equivalent human (m) at equilibrium
matches
malariasimulation.](evidence_files/figure-html/mosquito-density.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//mosquito-density.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 9          | 0         | 0 (0)                  | 0                 | 78% (23%)                           |
| aligned | 9     | 9          | 0         | 0 (0)                  | 0                 | 78% (23%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 28% (31%)                           |

### `sporozoite-rate`

magenta pass aligned pass ms v ms pass

The sporozoite rate in biting mosquitoes matches malariasimulation.

**Criterion:** equivalent within 3% at every EIR.  
**Measured:** magenta −0.3% (−0.5% to −0.1%), τ 0.0%, largest −1.8% at
EIR 0.5; aligned −0.6% (−0.9% to −0.3%), τ 0.4%, largest −2.1% at EIR
0.5.

equivalence · within 3%, 9 cells · ms v ms −0.3%

[![The sporozoite rate in biting mosquitoes matches
malariasimulation.](evidence_files/figure-html/sporozoite-rate.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//sporozoite-rate.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 8          | 1         | 0 (0)                  | 0                 | 30% (23%)                           |
| aligned | 9     | 8          | 1         | 0 (0)                  | 0                 | 29% (23%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 37% (31%)                           |

## Burden

### `pfpr-eir`

magenta pass aligned pass ms v ms pass

Microscopy PfPR in 2-10 year olds matches malariasimulation across
transmission intensity.

**Criterion:** equivalent within 2% at every EIR.  
**Measured:** magenta −1.0% (−1.1% to −0.9%), τ 0.0%, largest −1.6% at
EIR 0.5; aligned −1.3% (−1.4% to −1.2%), τ 0.0%, largest −1.6% at EIR 4.

equivalence · within 2%, 9 cells · ms v ms −0.1%

[![Microscopy PfPR in 2-10 year olds matches malariasimulation across
transmission
intensity.](evidence_files/figure-html/pfpr-eir.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//pfpr-eir.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 8          | 1         | 0 (0)                  | 0                 | 63% (26%)                           |
| aligned | 9     | 5          | 4         | 0 (0)                  | 0                 | 74% (26%)                           |
| ms v ms | 9     | 6          | 3         | 0 (0)                  | 0                 | 30% (38%)                           |

### `clinical-all`

magenta fail aligned pass ms v ms pass

Clinical incidence, all ages, matches malariasimulation.

**Criterion:** equivalent within 3% at every EIR.  
**Measured:** magenta +1.6% (+1.0% to +2.3%), τ 1.1%, largest +4.1% at
EIR 128; aligned +0.5% (−0.2% to +1.2%), τ 1.2%, largest +2.6% at EIR
128.

equivalence · within 3%, 9 cells · ms v ms −0.3%

[![Clinical incidence, all ages, matches
malariasimulation.](evidence_files/figure-html/clinical-all.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//clinical-all.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 7          | 1         | 1 (1)                  | 0                 | 70% (30%)                           |
| aligned | 9     | 9          | 0         | 0 (0)                  | 0                 | 54% (30%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 36% (40%)                           |

### `clinical-u5`

magenta fail aligned pass ms v ms pass

Clinical incidence in under-fives matches malariasimulation.

**Criterion:** equivalent within 3% at every EIR.  
**Measured:** magenta +0.3% (−0.8% to +1.3%), τ 1.8%, largest +3.9% at
EIR 128; aligned −0.5% (−1.3% to +0.4%), τ 1.5%, largest +2.4% at EIR
128.

equivalence · within 3%, 9 cells · ms v ms −0.1%

[![Clinical incidence in under-fives matches
malariasimulation.](evidence_files/figure-html/clinical-u5.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//clinical-u5.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 7          | 1         | 1 (1)                  | 0                 | 60% (27%)                           |
| aligned | 9     | 9          | 0         | 0 (0)                  | 0                 | 53% (27%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 27% (40%)                           |

### `severe-all`

magenta pass aligned pass ms v ms pass

Severe incidence, all ages, matches malariasimulation.

**Criterion:** equivalent within 5% at every EIR.  
**Measured:** magenta +1.8% (+0.7% to +3.0%), τ 2.0%, largest +5.3% at
EIR 128; aligned +1.1% (+0.1% to +2.1%), τ 1.7%, largest +4.6% at EIR
128.

equivalence · within 5%, 9 cells · ms v ms −0.3%

[![Severe incidence, all ages, matches
malariasimulation.](evidence_files/figure-html/severe-all.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//severe-all.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 7          | 2         | 0 (0)                  | 0                 | 54% (29%)                           |
| aligned | 9     | 8          | 1         | 0 (0)                  | 0                 | 44% (29%)                           |
| ms v ms | 9     | 8          | 1         | 0 (0)                  | 0                 | 29% (31%)                           |

### `infections-all`

magenta fail aligned pass ms v ms pass

The incidence of new infections, all ages, matches malariasimulation.

**Criterion:** equivalent within 3% at every EIR.  
**Measured:** magenta +6.2% (+1.4% to +11.0%), τ 8.7%, largest +24.6% at
EIR 128; aligned −0.5% (−0.8% to −0.2%), τ 0.4%, largest −1.9% at EIR
0.5.

equivalence · within 3%, 9 cells · ms v ms −0.2%

[![The incidence of new infections, all ages, matches
malariasimulation.](evidence_files/figure-html/infections-all.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//infections-all.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 5          | 0         | 4 (4)                  | 0                 | 77% (28%)                           |
| aligned | 9     | 8          | 1         | 0 (0)                  | 0                 | 28% (28%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 34% (33%)                           |

### `treated-all`

magenta fail aligned pass ms v ms pass

The rate of treatment, all ages, matches malariasimulation.

**Criterion:** equivalent within 3% at every EIR.  
**Measured:** magenta +1.6% (+1.0% to +2.3%), τ 1.1%, largest +4.1% at
EIR 128; aligned +0.5% (−0.2% to +1.2%), τ 1.2%, largest +2.4% at EIR
128.

equivalence · within 3%, 9 cells · ms v ms −0.3%

[![The rate of treatment, all ages, matches
malariasimulation.](evidence_files/figure-html/treated-all.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//treated-all.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 7          | 1         | 1 (1)                  | 0                 | 73% (29%)                           |
| aligned | 9     | 9          | 0         | 0 (0)                  | 0                 | 53% (29%)                           |
| ms v ms | 9     | 9          | 0         | 0 (0)                  | 0                 | 37% (36%)                           |

### `severe-u5`

magenta pass aligned pass ms v ms pass

Severe incidence in under-fives matches malariasimulation.

**Criterion:** equivalent within 5% at every EIR.  
**Measured:** magenta +1.4% (+0.1% to +2.7%), τ 2.2%, largest +4.7% at
EIR 128; aligned +0.7% (−0.7% to +2.0%), τ 2.3%, largest +4.9% at EIR
128.

equivalence · within 5%, 9 cells · ms v ms −0.5%

[![Severe incidence in under-fives matches
malariasimulation.](evidence_files/figure-html/severe-u5.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//severe-u5.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 9     | 6          | 3         | 0 (0)                  | 0                 | 57% (22%)                           |
| aligned | 9     | 8          | 1         | 0 (0)                  | 0                 | 51% (22%)                           |
| ms v ms | 9     | 8          | 1         | 0 (0)                  | 0                 | 28% (33%)                           |

## Age profiles

### `prevalence-age`

magenta fail aligned fail ms v ms pass

Microscopy prevalence by age band matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −1.2% (−1.6% to −0.9%), τ 1.7%, largest −6.5% at
age 1-2, EIR 128; aligned −1.3% (−1.7% to −1.0%), τ 1.6%, largest −6.5%
at age 1-2, EIR 128.

equivalence · within 5%, 72 cells · ms v ms −0.1%

[![Microscopy prevalence by age band matches
malariasimulation.](evidence_files/figure-html/prevalence-age.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//prevalence-age.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 65         | 6         | 1 (1)                  | 0                 | 54% (27%)                           |
| aligned | 72    | 65         | 6         | 1 (1)                  | 0                 | 59% (27%)                           |
| ms v ms | 72    | 70         | 2         | 0 (0)                  | 1                 | 31% (36%)                           |

### `infections-age`

magenta fail aligned pass ms v ms pass

The incidence of new infections by age band matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta +4.2% (+2.5% to +5.8%), τ 8.3%, largest +29.6% at
age 40+, EIR 128; aligned −1.1% (−1.4% to −0.9%), τ 1.3%, largest −5.2%
at age 0-1, EIR 4.

equivalence · within 5%, 72 cells · ms v ms −0.3%

[![The incidence of new infections by age band matches
malariasimulation.](evidence_files/figure-html/infections-age.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//infections-age.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 47         | 7         | 18 (17)                | 0                 | 66% (27%)                           |
| aligned | 72    | 67         | 5         | 0 (0)                  | 0                 | 41% (27%)                           |
| ms v ms | 72    | 71         | 1         | 0 (0)                  | 0                 | 31% (35%)                           |

### `clinical-age`

magenta fail aligned pass ms v ms pass

Clinical incidence by age band matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta +1.5% (+0.9% to +2.2%), τ 3.3%, largest +15.2% at
age 40+, EIR 128; aligned −0.0% (−0.5% to +0.4%), τ 2.4%, largest −5.9%
at age 0-1, EIR 4.

equivalence · within 5%, 72 cells · ms v ms −0.2%

[![Clinical incidence by age band matches
malariasimulation.](evidence_files/figure-html/clinical-age.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//clinical-age.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 55         | 11        | 6 (3)                  | 0                 | 66% (28%)                           |
| aligned | 72    | 62         | 10        | 0 (0)                  | 0                 | 56% (28%)                           |
| ms v ms | 72    | 69         | 3         | 0 (0)                  | 0                 | 31% (36%)                           |

### `severe-age`

magenta inconclusive aligned pass ms v ms inconclusive

Severe incidence by age band matches malariasimulation.

**Criterion:** equivalent within 10% in every age band at every EIR.  
**Measured:** magenta +1.9% (+0.9% to +3.0%), τ 4.1%, largest +38.7% at
age 40+, EIR 128; aligned +0.8% (+0.2% to +1.5%), τ 2.2%, largest −23.8%
at age 40+, EIR 8.

equivalence · within 10%, 72 cells · ms v ms −0.3%

[![Severe incidence by age band matches
malariasimulation.](evidence_files/figure-html/severe-age.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//severe-age.png)

**Note.** Severe cases are rare outside young children, so the counts in
older bands are small and their intervals wide; the wider tolerance
reflects that.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 43         | 28        | 1 (0)                  | 23                | 33% (28%)                           |
| aligned | 72    | 56         | 16        | 0 (0)                  | 23                | 30% (28%)                           |
| ms v ms | 72    | 33         | 38        | 1 (0)                  | 20                | 35% (33%)                           |

### `states-age`

magenta fail aligned fail ms v ms pass

The share of each age band in S, D, A, U and T matches
malariasimulation.

**Criterion:** equivalent within 5% in every band and state holding at
least 1% of the band, at every EIR.  
**Measured:** magenta −0.7% (−1.0% to −0.4%), τ 2.5%, largest +11.7% at
S, age 1-2, EIR 128; aligned −0.6% (−0.9% to −0.3%), τ 2.4%, largest
+12.0% at S, age 1-2, EIR 128.

equivalence · within 5%, 233 cells · ms v ms +0.0%

[![The share of each age band in S, D, A, U and T matches
malariasimulation.](evidence_files/figure-html/states-age.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//states-age.png)

**Note.** malariasimulation has no prophylaxis state: a treated person
returns to S and is protected there. magenta holds them in P, so
magenta’s S here is S + P.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 233   | 202        | 22        | 9 (7)                  | 1                 | 60% (26%)                           |
| aligned | 233   | 204        | 19        | 10 (6)                 | 1                 | 59% (26%)                           |
| ms v ms | 233   | 228        | 5         | 0 (0)                  | 1                 | 31% (36%)                           |

### `age-structure`

magenta pass aligned pass ms v ms pass

The population age structure matches malariasimulation.

**Criterion:** share of the population in each age band equivalent
within 1% at every EIR.  
**Measured:** magenta +0.0% (−0.0% to +0.0%), τ 0.0%, largest +0.8% at
age 40+, EIR 0.5; aligned −0.0% (−0.1% to +0.0%), τ 0.2%, largest +0.7%
at age 40+, EIR 1.

equivalence · within 1%, 72 cells · ms v ms −0.0%

[![The population age structure matches
malariasimulation.](evidence_files/figure-html/age-structure.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//age-structure.png)

**Note.** Both models have exponential lifetimes with a mean of 21
years. magenta removes people at 100 years, so its ages are an
exponential cut off at 100. malariasimulation starts from ages cut off
at 100 but has no limit afterwards, so its 40+ share rises through a run
(1.1% above magenta’s at year 4, 2.4% at year 10). The parity
configuration caps malariasimulation at 100 years too.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 66         | 6         | 0 (0)                  | 0                 | 26% (27%)                           |
| aligned | 72    | 64         | 8         | 0 (0)                  | 0                 | 28% (27%)                           |
| ms v ms | 72    | 40         | 32        | 0 (0)                  | 4                 | 32% (37%)                           |

## Immunity

### `immunity-ib`

magenta fail aligned inconclusive ms v ms pass

Pre-erythrocytic immunity (IB) by age matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −2.2% (−2.6% to −1.9%), τ 1.6%, largest −5.3% at
age 20-40, EIR 128; aligned −2.4% (−2.8% to −2.1%), τ 1.5%, largest
−5.2% at age 20-40, EIR 128.

equivalence · within 5%, 72 cells · ms v ms −0.0%

[![Pre-erythrocytic immunity (IB) by age matches
malariasimulation.](evidence_files/figure-html/immunity-ib.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-ib.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 66         | 5         | 1 (1)                  | 0                 | 72% (28%)                           |
| aligned | 72    | 64         | 7         | 1 (0)                  | 0                 | 73% (28%)                           |
| ms v ms | 72    | 72         | 0         | 0 (0)                  | 0                 | 33% (34%)                           |

### `immunity-ica`

magenta inconclusive aligned inconclusive ms v ms pass

Acquired clinical immunity (ICA) by age matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −1.4% (−1.8% to −1.0%), τ 2.1%, largest −7.0% at
age 0-1, EIR 8; aligned −2.6% (−2.9% to −2.3%), τ 1.5%, largest −6.9% at
age 0-1, EIR 4.

equivalence · within 5%, 72 cells · ms v ms −0.0%

[![Acquired clinical immunity (ICA) by age matches
malariasimulation.](evidence_files/figure-html/immunity-ica.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-ica.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 60         | 11        | 1 (0)                  | 0                 | 58% (28%)                           |
| aligned | 72    | 58         | 10        | 4 (0)                  | 0                 | 77% (28%)                           |
| ms v ms | 72    | 70         | 2         | 0 (0)                  | 0                 | 32% (34%)                           |

### `immunity-icm`

magenta pass aligned pass ms v ms pass

Maternal clinical immunity (ICM) in infants matches malariasimulation.

**Criterion:** equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
**Measured:** magenta +0.4% (−0.1% to +0.9%), τ 1.1%, largest −2.3% at
age 0-1, EIR 0.5; aligned −1.0% (−1.1% to −0.8%), τ 0.3%, largest −2.4%
at age 0-1, EIR 0.5.

equivalence · within 5%, 18 cells · ms v ms −0.2%

[![Maternal clinical immunity (ICM) in infants matches
malariasimulation.](evidence_files/figure-html/immunity-icm.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-icm.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 18    | 18         | 0         | 0 (0)                  | 0                 | 53% (31%)                           |
| aligned | 18    | 18         | 0         | 0 (0)                  | 0                 | 49% (31%)                           |
| ms v ms | 18    | 18         | 0         | 0 (0)                  | 0                 | 40% (29%)                           |

### `immunity-id`

magenta inconclusive aligned fail ms v ms pass

Detection immunity (ID) by age matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −2.1% (−2.5% to −1.7%), τ 1.8%, largest −7.0% at
age 0-1, EIR 8; aligned −3.3% (−3.6% to −3.0%), τ 1.4%, largest −7.3% at
age 0-1, EIR 128.

equivalence · within 5%, 72 cells · ms v ms −0.0%

[![Detection immunity (ID) by age matches
malariasimulation.](evidence_files/figure-html/immunity-id.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-id.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 58         | 8         | 6 (0)                  | 0                 | 60% (27%)                           |
| aligned | 72    | 55         | 10        | 7 (4)                  | 0                 | 87% (27%)                           |
| ms v ms | 72    | 70         | 2         | 0 (0)                  | 0                 | 31% (35%)                           |

### `immunity-iva`

magenta inconclusive aligned fail ms v ms pass

Acquired severe-disease immunity (IVA) by age matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −2.0% (−2.4% to −1.6%), τ 1.9%, largest −6.9% at
age 0-1, EIR 8; aligned −2.9% (−3.2% to −2.6%), τ 1.6%, largest −7.1% at
age 0-1, EIR 128.

equivalence · within 5%, 72 cells · ms v ms +0.0%

[![Acquired severe-disease immunity (IVA) by age matches
malariasimulation.](evidence_files/figure-html/immunity-iva.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-iva.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 58         | 9         | 5 (0)                  | 0                 | 60% (27%)                           |
| aligned | 72    | 56         | 10        | 6 (4)                  | 0                 | 83% (27%)                           |
| ms v ms | 72    | 71         | 1         | 0 (0)                  | 0                 | 31% (35%)                           |

### `immunity-ivm`

magenta pass aligned pass ms v ms pass

Maternal severe-disease immunity (IVM) in infants matches
malariasimulation.

**Criterion:** equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
**Measured:** magenta −0.1% (−0.4% to +0.2%), τ 0.7%, largest −2.4% at
age 0-1, EIR 0.5; aligned −1.2% (−1.3% to −1.0%), τ 0.3%, largest −2.5%
at age 0-1, EIR 0.5.

equivalence · within 5%, 18 cells · ms v ms −0.1%

[![Maternal severe-disease immunity (IVM) in infants matches
malariasimulation.](evidence_files/figure-html/immunity-ivm.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//immunity-ivm.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 18    | 18         | 0         | 0 (0)                  | 0                 | 40% (31%)                           |
| aligned | 18    | 18         | 0         | 0 (0)                  | 0                 | 61% (31%)                           |
| ms v ms | 18    | 18         | 0         | 0 (0)                  | 0                 | 37% (31%)                           |

## Per-infection probabilities

### `prob-infection`

magenta pass aligned pass ms v ms pass

The probability an infectious bite infects (b) by age matches
malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta +0.1% (+0.0% to +0.1%), τ 0.2%, largest +0.7% at
age 5-10, EIR 64; aligned +0.2% (+0.1% to +0.2%), τ 0.2%, largest +0.5%
at age 5-10, EIR 128.

equivalence · within 5%, 72 cells · ms v ms +0.0%

[![The probability an infectious bite infects (b) by age matches
malariasimulation.](evidence_files/figure-html/prob-infection.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//prob-infection.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 72         | 0         | 0 (0)                  | 0                 | 56% (26%)                           |
| aligned | 72    | 72         | 0         | 0 (0)                  | 0                 | 65% (26%)                           |
| ms v ms | 72    | 72         | 0         | 0 (0)                  | 0                 | 32% (33%)                           |

### `prob-clinical`

magenta inconclusive aligned open ms v ms pass

The probability an infection is clinical (phi) by age matches
malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −0.9% (−1.3% to −0.4%), τ 2.2%, largest −8.3% at
age 40+, EIR 128; aligned +0.5% (+0.4% to +0.6%), τ 0.5%, largest +2.2%
at age 40+, EIR 32.

equivalence · within 5%, 72 cells · ms v ms +0.0%

[![The probability an infection is clinical (phi) by age matches
malariasimulation.](evidence_files/figure-html/prob-clinical.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//prob-clinical.png)

**Note.** Open because phi is 6 to 7% lower in magenta in 15 to 40 year
olds at EIR 32 and 64, outside the band. malariasimulation puts people
in five biting groups and magenta draws each person’s relative biting
rate from the lognormal itself. A magenta run with the five groups
removes the gap. It is the same gap as in prob-severe.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 62         | 6         | 4 (0)                  | 0                 | 67% (28%)                           |
| aligned | 72    | 72         | 0         | 0 (0)                  | 0                 | 60% (28%)                           |
| ms v ms | 72    | 72         | 0         | 0 (0)                  | 0                 | 31% (35%)                           |

### `prob-severe`

magenta fail aligned open ms v ms pass

The probability an infection is severe (theta) by age matches
malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −2.1% (−2.8% to −1.3%), τ 3.9%, largest −12.7% at
age 20-40, EIR 64; aligned +1.3% (+1.1% to +1.5%), τ 0.8%, largest +5.7%
at age 15-20, EIR 64.

equivalence · within 5%, 72 cells · ms v ms +0.1%

[![The probability an infection is severe (theta) by age matches
malariasimulation.](evidence_files/figure-html/prob-severe.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//prob-severe.png)

**Note.** Open because theta is 12 to 17% lower in magenta in 15 to 40
year olds at EIR 32 and 64, outside the band. This is the biting
heterogeneity: five groups in malariasimulation, a continuous lognormal
in magenta, and a magenta run with the five groups removes the gap.
Severe incidence in adults is small, so whole-population severe
incidence still agrees (severe-all).

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 47         | 14        | 11 (3)                 | 2                 | 66% (27%)                           |
| aligned | 72    | 63         | 9         | 0 (0)                  | 2                 | 60% (27%)                           |
| ms v ms | 72    | 58         | 14        | 0 (0)                  | 1                 | 32% (36%)                           |

### `prob-detect`

magenta pass aligned pass ms v ms pass

The probability an asymptomatic infection is detected by microscopy (q)
by age matches malariasimulation.

**Criterion:** equivalent within 5% in every age band at every EIR.  
**Measured:** magenta −0.1% (−0.1% to −0.0%), τ 0.1%, largest −0.5% at
age 20-40, EIR 32; aligned +0.1% (+0.1% to +0.1%), τ 0.1%, largest +0.5%
at age 20-40, EIR 128.

equivalence · within 5%, 72 cells · ms v ms +0.0%

[![The probability an asymptomatic infection is detected by microscopy
(q) by age matches
malariasimulation.](evidence_files/figure-html/prob-detect.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//prob-detect.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 72    | 72         | 0         | 0 (0)                  | 0                 | 64% (27%)                           |
| aligned | 72    | 72         | 0         | 0 (0)                  | 0                 | 82% (27%)                           |
| ms v ms | 72    | 72         | 0         | 0 (0)                  | 0                 | 32% (37%)                           |

## Treatment and seasonality

### `treatment-coverage`

magenta fail aligned fail ms v ms pass

PfPR and clinical incidence match malariasimulation with no treatment
and with 80% treatment.

**Criterion:** PfPR2-10 and clinical incidence equivalent within 3% at
EIR 1, 8 and 64 with ft = 0 and 0.8.  
**Measured:** magenta −0.2% (−1.2% to +0.8%), τ 2.1%, largest −4.5% at
PfPR 2–10, EIR 1, 80% treated; aligned −0.7% (−1.5% to +0.1%), τ 1.6%,
largest −3.8% at PfPR 2–10, EIR 64, 80% treated.

equivalence · within 3%, 12 cells · ms v ms −0.2%

[![PfPR and clinical incidence match malariasimulation with no treatment
and with 80%
treatment.](evidence_files/figure-html/treatment-coverage.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//treatment-coverage.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 12    | 10         | 0         | 2 (1)                  | 0                 | 68% (26%)                           |
| aligned | 12    | 9          | 2         | 1 (1)                  | 0                 | 50% (26%)                           |
| ms v ms | 12    | 12         | 0         | 0 (0)                  | 0                 | 22% (37%)                           |

### `seasonal`

magenta fail aligned fail ms v ms pass

PfPR and clinical incidence match malariasimulation under seasonal
transmission.

**Criterion:** PfPR2-10 and clinical incidence equivalent within 3% at
EIR 1, 8 and 64 with fleetcheck’s seasonal profile and a Sahelian one.  
**Measured:** magenta −0.9% (−2.9% to +1.1%), τ 4.0%, largest −7.5% at
PfPR 2–10, EIR 64, Sahelian season; aligned −2.3% (−3.9% to −0.7%), τ
3.1%, largest −7.4% at PfPR 2–10, EIR 64, Sahelian season.

equivalence · within 3%, 12 cells · ms v ms +0.0%

[![PfPR and clinical incidence match malariasimulation under seasonal
transmission.](evidence_files/figure-html/seasonal.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//seasonal.png)

**Note.** The claim is on means over whole years. Within the year the
two differ: malariasimulation’s rainfall sets the larval carrying
capacity, so adult mosquitoes and the EIR follow the rain by a month or
two. magenta scales the adult mosquito population by the rainfall curve
directly, so its EIR rises and falls earlier.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 12    | 2          | 6         | 4 (4)                  | 0                 | 85% (32%)                           |
| aligned | 12    | 3          | 6         | 3 (2)                  | 0                 | 87% (32%)                           |
| ms v ms | 12    | 11         | 1         | 0 (0)                  | 0                 | 37% (33%)                           |

### `treatment-change`

magenta inconclusive aligned inconclusive ms v ms pass

PfPR and clinical incidence follow malariasimulation when treatment
coverage rises mid-run.

**Criterion:** PfPR2-10 and clinical incidence equivalent within 3% at
EIR 8 and 64, treatment rising from 40% to 80% at year 5.  
**Measured:** magenta −0.3% (−1.9% to +1.3%), τ 2.0%, largest −2.7% at
PfPR 2–10, EIR 64, treatment 40% to 80%; aligned −0.9% (−2.3% to +0.5%),
τ 1.6%, largest −2.8% at PfPR 2–10, EIR 64, treatment 40% to 80%.

equivalence · within 3%, 4 cells · ms v ms −0.0%

[![PfPR and clinical incidence follow malariasimulation when treatment
coverage rises
mid-run.](evidence_files/figure-html/treatment-change.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//treatment-change.png)

**Note.** The comparison window (years 4 to 10) spans the change, so
this tests the response as well as the new level. The evidence page
shows both models through time.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 4     | 3          | 1         | 0 (0)                  | 0                 | 82% (25%)                           |
| aligned | 4     | 3          | 1         | 0 (0)                  | 0                 | 79% (25%)                           |
| ms v ms | 4     | 4          | 0         | 0 (0)                  | 0                 | 15% (30%)                           |

### `population-size`

magenta inconclusive aligned pass ms v ms pass

Results hold at 10,000 people as at 100,000.

**Criterion:** PfPR2-10 and clinical incidence equivalent within 3% at
EIR 8 and 64 with 10,000 people.  
**Measured:** magenta +0.6% (−1.0% to +2.2%), τ 1.7%, largest +3.0% at
clinical incidence, EIR 64, 10,000 people; aligned +0.4% (−0.9% to
+1.7%), τ 1.4%, largest +2.7% at clinical incidence, EIR 64, 10,000
people.

equivalence · within 3%, 4 cells · ms v ms −0.4%

[![Results hold at 10,000 people as
at 100,000.](evidence_files/figure-html/population-size.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//population-size.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 4     | 2          | 2         | 0 (0)                  | 0                 | 58% (42%)                           |
| aligned | 4     | 3          | 1         | 0 (0)                  | 0                 | 33% (42%)                           |
| ms v ms | 4     | 3          | 1         | 0 (0)                  | 1                 | 21% (45%)                           |

## Interventions

### `intervention-reduction`

magenta pass aligned pass ms v ms pass

Nets, spraying and both lower the EIR, PfPR and clinical incidence by as
much as in malariasimulation.

**Criterion:** the reduction in realised EIR, PfPR2-10 and clinical
incidence from years 2-5 to years 7-10 within 3 percentage points of
malariasimulation’s at EIR 8 and 64 with 60% nets, 60% spraying and both
from year 5.  
**Measured:** magenta −0.2 pts (−0.6 pts to +0.2 pts), τ 1.0 pts,
largest −2.2 pts at PfPR 2–10, EIR 64, nets; aligned −0.4 pts (−0.8 pts
to −0.1 pts), τ 0.8 pts, largest −2.1 pts at PfPR 2–10, EIR 64, nets.

reduction · reduction within 3 points, 18 cells · ms v ms −0.1 pts ·
runs: magenta e182b77, aligned e182b77, malariasimulation
ms-3.0.0-interventions

[![Nets, spraying and both lower the EIR, PfPR and clinical incidence by
as much as in
malariasimulation.](evidence_files/figure-html/intervention-reduction.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//intervention-reduction.png)

**Note.** Nets and spraying are set up in malariasimulation as magenta
models them (DESIGN.md): nets given once at year 5 and kept at the
efficacy magenta holds them at, spraying fitted to magenta’s own curves
and given to the same people each year. What is left is how the models
work: malariasimulation protects each covered person, and magenta’s
individual model takes the mosquito numbers, death and feeding rates
from its deterministic model, with no personal protection. The reduction
is 1 - (mean of years 7 to 10) / (mean of years 2 to 5) in each run, so
a difference of 3 points is a difference in the level after the
intervention of 3% of the level before it. These scenarios were rerun
after the set-up changed, so their runs come from their own labels,
named above the figure.

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 18    | 18         | 0         | 0 (0)                  | 0                 |                                     |
| aligned | 18    | 18         | 0         | 0 (0)                  | 0                 |                                     |
| ms v ms | 18    | 18         | 0         | 0 (0)                  | 0                 |                                     |

## Stochastic behaviour

### `replicate-spread`

magenta inconclusive aligned pass ms v ms inconclusive

magenta’s run-to-run spread is the same as malariasimulation’s.

**Criterion:** ratio of between-replicate SDs, pooled over realised EIR,
PfPR2-10, clinical and severe incidence at every EIR, between 0.8 and
1.25.  
**Measured:** magenta SD ratio 1.10 (0.91 to 1.32), cells 0.51 to 1.98,
0 of 36 outside their 95% interval; aligned SD ratio 0.98 (0.81 to
1.18), cells 0.43 to 2.02, 3 of 36 outside their 95% interval.

spread · SD ratio 0.8 to 1.25, 36 cells · ms v ms SD ×0.90

[![magenta's run-to-run spread is the same as
malariasimulation's.](evidence_files/figure-html/replicate-spread.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//replicate-spread.png)

**Note.** magenta’s adult mosquitoes are individuals, so its spread
includes the noise of the mosquito population, which the mosquito ODE
does not have. At 100,000 people this adds little to the spread of the
human outcomes.

### `burn-in`

magenta pass aligned pass ms v ms pass

magenta is settled by year 4, so the comparison window holds steady
state, wherever malariasimulation is.

**Criterion:** difference from malariasimulation the same within 2% in
years 4-7 and 7-10, for realised EIR, PfPR2-10, clinical and severe
incidence at every EIR.  
**Measured:** magenta −0.3% (−0.4% to −0.1%), τ 0.4%, largest −3.9% at
severe incidence, EIR 1; aligned −0.0% (−0.1% to +0.0%), τ 0.0%, largest
−2.0% at severe incidence, EIR 4.

drift · change within 2%, 36 cells · ms v ms −0.1%

[![magenta is settled by year 4, so the comparison window holds steady
state, wherever malariasimulation
is.](evidence_files/figure-html/burn-in.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//burn-in.png)

Cell counts

|         | cells | equivalent | undecided | different (Bonferroni) | tolerance widened | a run outside ms’s band (an ms run) |
| ------- | ----- | ---------- | --------- | ---------------------- | ----------------- | ----------------------------------- |
| magenta | 36    | 27         | 9         | 0 (0)                  | 7                 |                                     |
| aligned | 36    | 26         | 10        | 0 (0)                  | 7                 |                                     |
| ms v ms | 36    | 25         | 11        | 0 (0)                  | 9                 |                                     |

### `seed-reproducible`

magenta untested aligned untested ms v ms untested

A magenta run is reproduced exactly by rerunning it with the same seed.

**Criterion:** identical outputs from two runs with the same seed.  
**Measured:** needs a repeat run of one scenario with the same seed.

pending · not yet testable

## Speed

### `speed`

magenta pass aligned pass ms v ms fail

magenta takes no longer than malariasimulation for the same run.

**Criterion:** mean minutes per run (100,000 people, 10 years, one
cluster core) no more than malariasimulation’s with individual
mosquitoes at every EIR.  
**Measured:** magenta 0.27× to 0.91× malariasimulation’s time (4 to 94
min a run); aligned 0.30× to 0.58× malariasimulation’s time (5 to 60 min
a run).

runtime · at most 1× malariasimulation’s time · ms v ms 0.98–1.02×

[![magenta takes no longer than malariasimulation for the same
run.](evidence_files/figure-html/speed.png)](https://ojwatson.github.io/tmp/RtmpCoDr5I/file2d3c484d45449a/articles/evidence_files/figure-html//speed.png)

**Note.** Against malariasimulation with individual mosquitoes, since
magenta’s mosquitoes are individuals too. Runs share cluster nodes of
different speeds, so single-run times are noisy. The magenta runs also
pull the full state at every 73-day period to compute kappa, which adds
to its time.
