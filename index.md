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

Each claim links to its figures on the [evidence
page](https://ojwatson.github.io/magentacheck/articles/evidence.html).

magenta **1466b16** against malariasimulation **3.0.0** (parity
configuration, mosquito ODE), 36 claims: 14 pass, 12 fail, 9
inconclusive. Aligned with malariasimulation (magenta **feaf9f6** with
five biting groups and one infection draw per bitten person-day): 26
pass, 6 fail, 3 inconclusive. malariasimulation against itself (ms v ms,
its odd replicates against its even ones): 32 pass, 1 fail, 2
inconclusive.

Each verdict has the pooled difference from malariasimulation over the
claim’s cells with its CI, and τ, the SD of the difference between cells
beyond noise (for replicate-spread, the SD ratio less one). ms v ms is 5
replicates against 5, so it is a conservative yardstick of what noise
alone gives.

<table style="width:96%;">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead>
<tr class="header">
<th>magenta</th>
<th>aligned</th>
<th>ms v ms</th>
<th>Claim</th>
<th>Criterion</th>
<th>Measured (magenta)</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>inconclusive<br />
-0.0% [-0.5, +0.4] τ 1.1%</td>
<td>pass<br />
-0.1% [-0.4, +0.2] τ 0.8%</td>
<td>pass<br />
+0.8% [+0.6, +1.0] τ 0.5%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#eir-on-target">eir-on-target</a></td>
<td>realised EIR within 2% of the requested EIR in every perennial scenario without interventions</td>
<td>pooled -0.0% (-0.5% to +0.4%), tau 1.1%; on target in 14 of 17 scenarios in magenta and 15 in malariasimulation; not shown to be in eir0.5 (magenta -1.0%), eir1_ft0 (magenta +1.6%), eir1_ft0 (malariasimulation +1.5%), eir1_ft80 (magenta -3.3%), eir64_n1e4 (malariasimulation +1.5%)</td>
</tr>
<tr class="even">
<td>pass<br />
-0.7% [-0.9, -0.5] τ 0.0%</td>
<td>pass<br />
-1.0% [-1.2, -0.7] τ 0.3%</td>
<td>pass<br />
-0.3% [-0.6, +0.0] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#realised-eir">realised-eir</a></td>
<td>equivalent within 2% at every EIR</td>
<td>pooled -0.7% (-0.9% to -0.5%), tau 0.0%; equivalent in 8 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -2.0% at eir0.5; a magenta run is outside malariasimulation’s replicate band in 47% of cells, a malariasimulation run in 22%</td>
</tr>
<tr class="odd">
<td>pass<br />
-0.7% [-0.8, -0.5] τ 0.0%</td>
<td>pass<br />
-0.9% [-1.2, -0.7] τ 0.3%</td>
<td>pass<br />
-0.3% [-0.6, +0.0] τ 0.4%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#kappa">kappa</a></td>
<td>equivalent within 2% at every EIR</td>
<td>pooled -0.7% (-0.8% to -0.5%), tau 0.0%; equivalent in 8 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -1.7% at eir0.5; a magenta run is outside malariasimulation’s replicate band in 41% of cells, a malariasimulation run in 23%</td>
</tr>
<tr class="even">
<td>pass<br />
-0.2% [-0.3, -0.1] τ 0.1%</td>
<td>pass<br />
-0.2% [-0.3, -0.1] τ 0.1%</td>
<td>pass<br />
+0.0% [-0.0, +0.1] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#mosquito-density">mosquito-density</a></td>
<td>equivalent within 1% at every EIR</td>
<td>pooled -0.2% (-0.3% to -0.1%), tau 0.1%; equivalent in 9 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -0.4% at eir64; a magenta run is outside malariasimulation’s replicate band in 78% of cells, a malariasimulation run in 23%</td>
</tr>
<tr class="odd">
<td>pass<br />
-0.3% [-0.5, -0.1] τ 0.0%</td>
<td>pass<br />
-0.6% [-0.9, -0.3] τ 0.4%</td>
<td>pass<br />
-0.3% [-0.6, +0.0] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#sporozoite-rate">sporozoite-rate</a></td>
<td>equivalent within 3% at every EIR</td>
<td>pooled -0.3% (-0.5% to -0.1%), tau 0.0%; equivalent in 8 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -1.8% at eir0.5; a magenta run is outside malariasimulation’s replicate band in 30% of cells, a malariasimulation run in 23%</td>
</tr>
<tr class="even">
<td>pass<br />
-1.0% [-1.1, -0.9] τ 0.0%</td>
<td>pass<br />
-1.3% [-1.4, -1.2] τ 0.0%</td>
<td>pass<br />
-0.1% [-0.4, +0.1] τ 0.2%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#pfpr-eir">pfpr-eir</a></td>
<td>equivalent within 2% at every EIR</td>
<td>pooled -1.0% (-1.1% to -0.9%), tau 0.0%; equivalent in 8 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -1.6% at eir0.5; a magenta run is outside malariasimulation’s replicate band in 63% of cells, a malariasimulation run in 26%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
+1.6% [+1.0, +2.3] τ 1.1%</td>
<td>pass<br />
+0.5% [-0.2, +1.2] τ 1.2%</td>
<td>pass<br />
-0.3% [-0.5, -0.1] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-all">clinical-all</a></td>
<td>equivalent within 3% at every EIR</td>
<td>pooled +1.6% (+1.0% to +2.3%), tau 1.1%; equivalent in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (1 with Bonferroni intervals); largest +4.1% at eir128; a magenta run is outside malariasimulation’s replicate band in 70% of cells, a malariasimulation run in 30%</td>
</tr>
<tr class="even">
<td><strong>FAIL</strong><br />
+0.3% [-0.8, +1.3] τ 1.8%</td>
<td>pass<br />
-0.5% [-1.3, +0.4] τ 1.5%</td>
<td>pass<br />
-0.1% [-0.3, +0.2] τ 0.2%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-u5">clinical-u5</a></td>
<td>equivalent within 3% at every EIR</td>
<td>pooled +0.3% (-0.8% to +1.3%), tau 1.8%; equivalent in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (1 with Bonferroni intervals); largest +3.9% at eir128; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="odd">
<td>pass<br />
+1.8% [+0.7, +3.0] τ 2.0%</td>
<td>pass<br />
+1.1% [+0.1, +2.1] τ 1.7%</td>
<td>pass<br />
-0.3% [-0.7, +0.1] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-all">severe-all</a></td>
<td>equivalent within 5% at every EIR</td>
<td>pooled +1.8% (+0.7% to +3.0%), tau 2.0%; equivalent in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest +5.3% at eir128; a magenta run is outside malariasimulation’s replicate band in 54% of cells, a malariasimulation run in 29%</td>
</tr>
<tr class="even">
<td><strong>FAIL</strong><br />
+6.2% [+1.4, +11.0] τ 8.7%</td>
<td>pass<br />
-0.5% [-0.8, -0.2] τ 0.4%</td>
<td>pass<br />
-0.2% [-0.5, +0.1] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-all">infections-all</a></td>
<td>equivalent within 3% at every EIR</td>
<td>pooled +6.2% (+1.4% to +11.0%), tau 8.7%; equivalent in 5 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 4 (4 with Bonferroni intervals); largest +24.6% at eir128; a magenta run is outside malariasimulation’s replicate band in 77% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
+1.6% [+1.0, +2.3] τ 1.1%</td>
<td>pass<br />
+0.5% [-0.2, +1.2] τ 1.2%</td>
<td>pass<br />
-0.3% [-0.5, -0.1] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treated-all">treated-all</a></td>
<td>equivalent within 3% at every EIR</td>
<td>pooled +1.6% (+1.0% to +2.3%), tau 1.1%; equivalent in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (1 with Bonferroni intervals); largest +4.1% at eir128; a magenta run is outside malariasimulation’s replicate band in 73% of cells, a malariasimulation run in 29%</td>
</tr>
<tr class="even">
<td>pass<br />
+1.4% [+0.1, +2.7] τ 2.2%</td>
<td>pass<br />
+0.7% [-0.7, +2.0] τ 2.3%</td>
<td>pass<br />
-0.5% [-1.0, -0.1] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-u5">severe-u5</a></td>
<td>equivalent within 5% at every EIR</td>
<td>pooled +1.4% (+0.1% to +2.7%), tau 2.2%; equivalent in 6 of 9 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest +4.7% at eir128; a magenta run is outside malariasimulation’s replicate band in 57% of cells, a malariasimulation run in 22%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
-1.2% [-1.6, -0.9] τ 1.7%</td>
<td><strong>FAIL</strong><br />
-1.3% [-1.7, -1.0] τ 1.6%</td>
<td>pass<br />
-0.1% [-0.1, +0.0] τ 0.1%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prevalence-age">prevalence-age</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -1.2% (-1.6% to -0.9%), tau 1.7%; equivalent in 65 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (1 with Bonferroni intervals); largest -6.5% at 1-2, eir128; a magenta run is outside malariasimulation’s replicate band in 54% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="even">
<td><strong>FAIL</strong><br />
+4.2% [+2.5, +5.8] τ 8.3%</td>
<td>pass<br />
-1.1% [-1.4, -0.9] τ 1.3%</td>
<td>pass<br />
-0.3% [-0.4, -0.1] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#infections-age">infections-age</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled +4.2% (+2.5% to +5.8%), tau 8.3%; equivalent in 47 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 18 (17 with Bonferroni intervals); largest +29.6% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 66% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
+1.5% [+0.9, +2.2] τ 3.3%</td>
<td>pass<br />
-0.0% [-0.5, +0.4] τ 2.4%</td>
<td>pass<br />
-0.2% [-0.3, -0.1] τ 0.1%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#clinical-age">clinical-age</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled +1.5% (+0.9% to +2.2%), tau 3.3%; equivalent in 55 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 6 (3 with Bonferroni intervals); largest +15.2% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 66% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="even">
<td>inconclusive<br />
+1.9% [+0.9, +3.0] τ 4.1%</td>
<td>pass<br />
+0.8% [+0.2, +1.5] τ 2.2%</td>
<td>inconclusive<br />
-0.3% [-1.1, +0.5] τ 2.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#severe-age">severe-age</a></td>
<td>equivalent within 10% in every age band at every EIR</td>
<td>pooled +1.9% (+0.9% to +3.0%), tau 4.1%; equivalent in 43 of 72 cells (23 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (0 with Bonferroni intervals); largest +38.7% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 33% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
-0.7% [-1.0, -0.4] τ 2.5%</td>
<td><strong>FAIL</strong><br />
-0.6% [-0.9, -0.3] τ 2.4%</td>
<td>pass<br />
+0.0% [-0.0, +0.0] τ 0.1%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#states-age">states-age</a></td>
<td>equivalent within 5% in every band and state holding at least 1% of the band, at every EIR</td>
<td>pooled -0.7% (-1.0% to -0.4%), tau 2.5%; equivalent in 202 of 233 cells (1 with the tolerance widened to malariasimulation’s replicate SD), different in 9 (7 with Bonferroni intervals); largest +11.7% at S, 1-2, eir128; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 26%</td>
</tr>
<tr class="even">
<td>pass<br />
+0.0% [-0.0, +0.0] τ 0.0%</td>
<td>pass<br />
-0.0% [-0.1, +0.0] τ 0.2%</td>
<td>pass<br />
-0.0% [-0.1, +0.1] τ 0.1%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#age-structure">age-structure</a></td>
<td>share of the population in each age band equivalent within 1% at every EIR</td>
<td>pooled +0.0% (-0.0% to +0.0%), tau 0.0%; equivalent in 66 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest +0.8% at 40+, eir0.5; a magenta run is outside malariasimulation’s replicate band in 26% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
-2.2% [-2.6, -1.9] τ 1.6%</td>
<td>inconclusive<br />
-2.4% [-2.8, -2.1] τ 1.5%</td>
<td>pass<br />
-0.0% [-0.1, +0.1] τ 0.2%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ib">immunity-ib</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -2.2% (-2.6% to -1.9%), tau 1.6%; equivalent in 66 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (1 with Bonferroni intervals); largest -5.3% at 20-40, eir128; a magenta run is outside malariasimulation’s replicate band in 72% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="even">
<td>inconclusive<br />
-1.4% [-1.8, -1.0] τ 2.1%</td>
<td>inconclusive<br />
-2.6% [-2.9, -2.3] τ 1.5%</td>
<td>pass<br />
-0.0% [-0.1, +0.1] τ 0.2%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ica">immunity-ica</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -1.4% (-1.8% to -1.0%), tau 2.1%; equivalent in 60 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 1 (0 with Bonferroni intervals); largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 58% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="odd">
<td>pass<br />
+0.4% [-0.1, +0.9] τ 1.1%</td>
<td>pass<br />
-1.0% [-1.1, -0.8] τ 0.3%</td>
<td>pass<br />
-0.2% [-0.4, +0.1] τ 0.4%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-icm">immunity-icm</a></td>
<td>equivalent within 5% in the 0-1 and 1-2 bands at every EIR</td>
<td>pooled +0.4% (-0.1% to +0.9%), tau 1.1%; equivalent in 18 of 18 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -2.3% at 0-1, eir0.5; a magenta run is outside malariasimulation’s replicate band in 53% of cells, a malariasimulation run in 31%</td>
</tr>
<tr class="even">
<td>inconclusive<br />
-2.1% [-2.5, -1.7] τ 1.8%</td>
<td><strong>FAIL</strong><br />
-3.3% [-3.6, -3.0] τ 1.4%</td>
<td>pass<br />
-0.0% [-0.1, +0.1] τ 0.2%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-id">immunity-id</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -2.1% (-2.5% to -1.7%), tau 1.8%; equivalent in 58 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 6 (0 with Bonferroni intervals); largest -7.0% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="odd">
<td>inconclusive<br />
-2.0% [-2.4, -1.6] τ 1.9%</td>
<td><strong>FAIL</strong><br />
-2.9% [-3.2, -2.6] τ 1.6%</td>
<td>pass<br />
+0.0% [-0.1, +0.1] τ 0.1%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-iva">immunity-iva</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -2.0% (-2.4% to -1.6%), tau 1.9%; equivalent in 58 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 5 (0 with Bonferroni intervals); largest -6.9% at 0-1, eir8; a magenta run is outside malariasimulation’s replicate band in 60% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="even">
<td>pass<br />
-0.1% [-0.4, +0.2] τ 0.7%</td>
<td>pass<br />
-1.2% [-1.3, -1.0] τ 0.3%</td>
<td>pass<br />
-0.1% [-0.3, +0.1] τ 0.3%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#immunity-ivm">immunity-ivm</a></td>
<td>equivalent within 5% in the 0-1 and 1-2 bands at every EIR</td>
<td>pooled -0.1% (-0.4% to +0.2%), tau 0.7%; equivalent in 18 of 18 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -2.4% at 0-1, eir0.5; a magenta run is outside malariasimulation’s replicate band in 40% of cells, a malariasimulation run in 31%</td>
</tr>
<tr class="odd">
<td>pass<br />
+0.1% [+0.0, +0.1] τ 0.2%</td>
<td>pass<br />
+0.2% [+0.1, +0.2] τ 0.2%</td>
<td>pass<br />
+0.0% [-0.0, +0.0] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-infection">prob-infection</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled +0.1% (+0.0% to +0.1%), tau 0.2%; equivalent in 72 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest +0.7% at 5-10, eir64; a magenta run is outside malariasimulation’s replicate band in 56% of cells, a malariasimulation run in 26%</td>
</tr>
<tr class="even">
<td>inconclusive<br />
-0.9% [-1.3, -0.4] τ 2.2%</td>
<td>open<br />
+0.5% [+0.4, +0.6] τ 0.5%</td>
<td>pass<br />
+0.0% [-0.0, +0.0] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-clinical">prob-clinical</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -0.9% (-1.3% to -0.4%), tau 2.2%; equivalent in 62 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 4 (0 with Bonferroni intervals); largest -8.3% at 40+, eir128; a magenta run is outside malariasimulation’s replicate band in 67% of cells, a malariasimulation run in 28%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
-2.1% [-2.8, -1.3] τ 3.9%</td>
<td>open<br />
+1.3% [+1.1, +1.5] τ 0.8%</td>
<td>pass<br />
+0.1% [-0.1, +0.2] τ 0.4%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-severe">prob-severe</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -2.1% (-2.8% to -1.3%), tau 3.9%; equivalent in 47 of 72 cells (2 with the tolerance widened to malariasimulation’s replicate SD), different in 11 (3 with Bonferroni intervals); largest -12.7% at 20-40, eir64; a magenta run is outside malariasimulation’s replicate band in 66% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="even">
<td>pass<br />
-0.1% [-0.1, -0.0] τ 0.1%</td>
<td>pass<br />
+0.1% [+0.1, +0.1] τ 0.1%</td>
<td>pass<br />
+0.0% [+0.0, +0.0] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#prob-detect">prob-detect</a></td>
<td>equivalent within 5% in every age band at every EIR</td>
<td>pooled -0.1% (-0.1% to -0.0%), tau 0.1%; equivalent in 72 of 72 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -0.5% at 20-40, eir32; a magenta run is outside malariasimulation’s replicate band in 64% of cells, a malariasimulation run in 27%</td>
</tr>
<tr class="odd">
<td><strong>FAIL</strong><br />
-0.2% [-1.2, +0.8] τ 2.1%</td>
<td><strong>FAIL</strong><br />
-0.7% [-1.5, +0.1] τ 1.6%</td>
<td>pass<br />
-0.2% [-0.3, -0.0] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-coverage">treatment-coverage</a></td>
<td>PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with ft = 0 and 0.8</td>
<td>pooled -0.2% (-1.2% to +0.8%), tau 2.1%; equivalent in 10 of 12 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 2 (1 with Bonferroni intervals); largest -4.5% at pfpr_2_10, eir1_ft80; a magenta run is outside malariasimulation’s replicate band in 68% of cells, a malariasimulation run in 26%</td>
</tr>
<tr class="even">
<td><strong>FAIL</strong><br />
-0.9% [-2.9, +1.1] τ 4.0%</td>
<td><strong>FAIL</strong><br />
-2.3% [-3.9, -0.7] τ 3.1%</td>
<td>pass<br />
+0.0% [-0.1, +0.1] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#seasonal">seasonal</a></td>
<td>PfPR2-10 and clinical incidence equivalent within 3% at EIR 1, 8 and 64 with fleetcheck’s seasonal profile and a Sahelian one</td>
<td>pooled -0.9% (-2.9% to +1.1%), tau 4.0%; equivalent in 2 of 12 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 4 (4 with Bonferroni intervals); largest -7.5% at pfpr_2_10, eir64_sahel; a magenta run is outside malariasimulation’s replicate band in 85% of cells, a malariasimulation run in 32%</td>
</tr>
<tr class="odd">
<td>inconclusive<br />
-0.3% [-1.9, +1.3] τ 2.0%</td>
<td>inconclusive<br />
-0.9% [-2.3, +0.5] τ 1.6%</td>
<td>pass<br />
-0.0% [-0.3, +0.2] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#treatment-change">treatment-change</a></td>
<td>PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64, treatment rising from 40% to 80% at year 5</td>
<td>pooled -0.3% (-1.9% to +1.3%), tau 2.0%; equivalent in 3 of 4 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest -2.7% at pfpr_2_10, eir64_ftstep; a magenta run is outside malariasimulation’s replicate band in 82% of cells, a malariasimulation run in 25%</td>
</tr>
<tr class="even">
<td>inconclusive<br />
+0.6% [-1.0, +2.2] τ 1.7%</td>
<td>pass<br />
+0.4% [-0.9, +1.7] τ 1.4%</td>
<td>pass<br />
-0.4% [-1.1, +0.2] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#population-size">population-size</a></td>
<td>PfPR2-10 and clinical incidence equivalent within 3% at EIR 8 and 64 with 10,000 people</td>
<td>pooled +0.6% (-1.0% to +2.2%), tau 1.7%; equivalent in 2 of 4 cells (0 with the tolerance widened to malariasimulation’s replicate SD), different in 0 (0 with Bonferroni intervals); largest +3.0% at clin_all, eir64_n1e4; a magenta run is outside malariasimulation’s replicate band in 58% of cells, a malariasimulation run in 42%</td>
</tr>
<tr class="odd">
<td>inconclusive<br />
+9.9% [-8.5, +32.1]</td>
<td>pass<br />
-2.1% [-18.5, +17.7]</td>
<td>inconclusive (underpowered)<br />
-10.4% [-32.2, +18.2]</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#replicate-spread">replicate-spread</a></td>
<td>ratio of between-replicate SDs, pooled over realised EIR, PfPR2-10, clinical and severe incidence at every EIR, between 0.8 and 1.25</td>
<td>SD ratio 1.10 (90% CI 0.91 to 1.32), bounds 0.80 to 1.25; single cells 0.51 to 1.98, outside their 95% interval in 0 of 36</td>
</tr>
<tr class="even">
<td>pass<br />
-0.3% [-0.4, -0.1] τ 0.4%</td>
<td>pass<br />
-0.0% [-0.1, +0.0] τ 0.0%</td>
<td>pass<br />
-0.1% [-0.1, +0.0] τ 0.0%</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#burn-in">burn-in</a></td>
<td>difference from malariasimulation the same within 2% in years 4-7 and 7-10, for realised EIR, PfPR2-10, clinical and severe incidence at every EIR</td>
<td>pooled -0.3% (-0.4% to -0.1%), tau 0.4%; the difference the same in both halves of the window in 27 of 36 cells, changed in 0 (0 with Bonferroni intervals); largest change -3.9% (sev_all, eir1: +3.6% then -0.4%)</td>
</tr>
<tr class="odd">
<td>untested</td>
<td>untested</td>
<td>untested</td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#seed-reproducible">seed-reproducible</a></td>
<td>identical outputs from two runs with the same seed</td>
<td>needs a repeat run of one scenario with the same seed</td>
</tr>
<tr class="even">
<td>pass</td>
<td>pass</td>
<td><strong>FAIL</strong></td>
<td><a href="https://ojwatson.github.io/magentacheck/articles/evidence.html#speed">speed</a></td>
<td>mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation’s with individual mosquitoes at every EIR</td>
<td>magenta takes 0.27x to 0.91x the time of malariasimulation with individual mosquitoes; 4 to 94 min against 16 to 104</td>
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

| Folder       | What                                                             |
| ------------ | ---------------------------------------------------------------- |
| `analysis/`  | the run code for both models and the three scripts               |
| `R/`         | collecting runs, comparison statistics, claims evaluation, plots |
| `data/`      | summaries per label: `ms-<version>` (bank), `magenta-<sha7>`     |
| `report/`    | the scoreboard as a table                                        |
| `vignettes/` | the evidence page, one section and figures per claim             |
