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
interval (Welch t). Each cell’s tolerance is the claim’s (the dashed
lines), widened to one malariasimulation replicate SD where that is
larger (the short grey ticks): a difference smaller than that is within
malariasimulation’s own run-to-run variation. A point is filled when the
interval is inside the cell’s tolerance, a cross when it is wholly
outside and open when the runs cannot tell. A claim pools its cells into
one difference with its interval and τ, the spread of the difference
between cells beyond noise. It fails when the pooled interval is wholly
outside the tolerance or a cell is a cross even with a Bonferroni
interval over the claim’s cells. It passes when the pooled interval is
inside the tolerance, τ is at most half of it and no cell is a cross.
Otherwise it is inconclusive, and underpowered when the cells’ intervals
are typically wider than their tolerances. ms v ms scores
malariasimulation’s odd replicates against its even ones by the same
rule, to show what noise alone gives; with 5 replicates against 5 it is
a conservative yardstick. Scenarios where malariasimulation misses its
requested EIR are left out of the comparisons for every run.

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
<td><a href="#eir-on-target">eir-on-target</a></td>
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
<td><a href="#realised-eir">realised-eir</a></td>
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
<td><a href="#kappa">kappa</a></td>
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
<td><a href="#mosquito-density">mosquito-density</a></td>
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
<td><a href="#sporozoite-rate">sporozoite-rate</a></td>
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
<td><a href="#pfpr-eir">pfpr-eir</a></td>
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
<td><a href="#clinical-all">clinical-all</a></td>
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
<td><a href="#clinical-u5">clinical-u5</a></td>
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
<td><a href="#severe-all">severe-all</a></td>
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
<td><a href="#infections-all">infections-all</a></td>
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
<td><a href="#treated-all">treated-all</a></td>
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
<td><a href="#severe-u5">severe-u5</a></td>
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
<td><a href="#prevalence-age">prevalence-age</a></td>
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
<td><a href="#infections-age">infections-age</a></td>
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
<td><a href="#clinical-age">clinical-age</a></td>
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
<td><a href="#severe-age">severe-age</a></td>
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
<td><a href="#states-age">states-age</a></td>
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
<td><a href="#age-structure">age-structure</a></td>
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
<td><a href="#immunity-ib">immunity-ib</a></td>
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
<td><a href="#immunity-ica">immunity-ica</a></td>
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
<td><a href="#immunity-icm">immunity-icm</a></td>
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
<td><a href="#immunity-id">immunity-id</a></td>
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
<td><a href="#immunity-iva">immunity-iva</a></td>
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
<td><a href="#immunity-ivm">immunity-ivm</a></td>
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
<td><a href="#prob-infection">prob-infection</a></td>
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
<td><a href="#prob-clinical">prob-clinical</a></td>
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
<td><a href="#prob-severe">prob-severe</a></td>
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
<td><a href="#prob-detect">prob-detect</a></td>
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
<td><a href="#treatment-coverage">treatment-coverage</a></td>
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
<td><a href="#seasonal">seasonal</a></td>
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
<td><a href="#treatment-change">treatment-change</a></td>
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
<td><a href="#population-size">population-size</a></td>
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
<td><a href="#replicate-spread">replicate-spread</a></td>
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
<td><a href="#burn-in">burn-in</a></td>
<td>difference from malariasimulation the same within 2% in years 4-7 and 7-10, for realised EIR, PfPR2-10, clinical and severe incidence at every EIR</td>
<td>pooled -0.3% (-0.4% to -0.1%), tau 0.4%; the difference the same in both halves of the window in 27 of 36 cells, changed in 0 (0 with Bonferroni intervals); largest change -3.9% (sev_all, eir1: +3.6% then -0.4%)</td>
</tr>
<tr class="odd">
<td>untested</td>
<td>untested</td>
<td>untested</td>
<td><a href="#seed-reproducible">seed-reproducible</a></td>
<td>identical outputs from two runs with the same seed</td>
<td>needs a repeat run of one scenario with the same seed</td>
</tr>
<tr class="even">
<td>pass</td>
<td>pass</td>
<td><strong>FAIL</strong></td>
<td><a href="#speed">speed</a></td>
<td>mean minutes per run (100,000 people, 10 years, one cluster core) no more than malariasimulation’s with individual mosquitoes at every EIR</td>
<td>magenta takes 0.27x to 0.91x the time of malariasimulation with individual mosquitoes; 4 to 94 min against 16 to 104</td>
</tr>
</tbody>
</table>

## Requested EIR

### eir-on-target

magenta delivers the EIR it is asked for, as malariasimulation does.

*Criterion:* realised EIR within 2% of the requested EIR in every
perennial scenario without interventions.  
*magenta:* inconclusive. pooled -0.0% (-0.5% to +0.4%), tau 1.1%; on
target in 14 of 17 scenarios in magenta and 15 in malariasimulation; not
shown to be in eir0.5 (magenta -1.0%), eir1\_ft0 (magenta +1.6%),
eir1\_ft0 (malariasimulation +1.5%), eir1\_ft80 (magenta -3.3%),
eir64\_n1e4 (malariasimulation +1.5%).  
*magenta aligned:* pass. pooled -0.1% (-0.4% to +0.2%), tau 0.8%; on
target in 14 of 17 scenarios in magenta and 15 in malariasimulation; not
shown to be in eir0.5 (magenta -1.3%), eir1\_ft0 (malariasimulation
+1.5%), eir1\_ft80 (magenta -1.2%), eir8\_ft80 (magenta -1.9%),
eir64\_n1e4 (malariasimulation +1.5%).  
*ms v ms:* pass. pooled +0.8% (+0.6% to +1.0%), tau 0.5%; on target in
12 of 17 scenarios in malariasimulation (odd runs) and 10 in
malariasimulation; not shown to be in eir0.5 (malariasimulation (odd
runs) +0.9%), eir1 (malariasimulation (odd runs) +1.6%), eir1
(malariasimulation +0.9%), eir2 (malariasimulation +1.2%), eir8
(malariasimulation +1.1%), eir1\_ft0 (malariasimulation (odd runs)
+1.3%), eir1\_ft0 (malariasimulation +1.7%), eir1\_ft80
(malariasimulation +1.5%), eir8\_ft0 (malariasimulation (odd runs)
+1.5%), eir8\_n1e4 (malariasimulation +1.1%), eir64\_n1e4
(malariasimulation (odd runs) +1.6%), eir64\_n1e4 (malariasimulation
+1.4%).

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
*magenta:* pass. pooled -0.7% (-0.9% to -0.5%), tau 0.0%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.0% at eir0.5; a magenta run is outside malariasimulation’s replicate
band in 47% of cells, a malariasimulation run in 22%.  
*magenta aligned:* pass. pooled -1.0% (-1.2% to -0.7%), tau 0.3%;
equivalent in 5 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.3% at eir0.5; a magenta run is outside
malariasimulation’s replicate band in 48% of cells, a malariasimulation
run in 22%.  
*ms v ms:* pass. pooled -0.3% (-0.6% to +0.0%), tau 0.3%; equivalent in
7 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.1% at eir16; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 37% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-realised-eir-1.png)![](evidence_files/figure-html/fig-realised-eir-1.png)

### kappa

Human-to-mosquito infectivity (kappa) matches malariasimulation.

*Criterion:* equivalent within 2% at every EIR.  
*magenta:* pass. pooled -0.7% (-0.8% to -0.5%), tau 0.0%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.7% at eir0.5; a magenta run is outside malariasimulation’s replicate
band in 41% of cells, a malariasimulation run in 23%.  
*magenta aligned:* pass. pooled -0.9% (-1.2% to -0.7%), tau 0.3%;
equivalent in 6 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.3% at eir0.5; a magenta run is outside
malariasimulation’s replicate band in 47% of cells, a malariasimulation
run in 23%.  
*ms v ms:* pass. pooled -0.3% (-0.6% to +0.0%), tau 0.4%; equivalent in
6 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.2% at eir16; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 37% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-kappa-1.png)![](evidence_files/figure-html/fig-kappa-1.png)

### mosquito-density

Mosquito density per adult-equivalent human (m) at equilibrium matches
malariasimulation.

*Criterion:* equivalent within 1% at every EIR.  
*magenta:* pass. pooled -0.2% (-0.3% to -0.1%), tau 0.1%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.4% at eir64; a magenta run is outside malariasimulation’s replicate
band in 78% of cells, a malariasimulation run in 23%.  
*magenta aligned:* pass. pooled -0.2% (-0.3% to -0.1%), tau 0.1%;
equivalent in 9 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -0.4% at eir64; a magenta run is outside
malariasimulation’s replicate band in 78% of cells, a malariasimulation
run in 23%.  
*ms v ms:* pass. pooled +0.0% (-0.0% to +0.1%), tau 0.0%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+0.1% at eir4; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 28% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-mosquito-density-1.png)![](evidence_files/figure-html/fig-mosquito-density-1.png)

### sporozoite-rate

The sporozoite rate in biting mosquitoes matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* pass. pooled -0.3% (-0.5% to -0.1%), tau 0.0%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.8% at eir0.5; a magenta run is outside malariasimulation’s replicate
band in 30% of cells, a malariasimulation run in 23%.  
*magenta aligned:* pass. pooled -0.6% (-0.9% to -0.3%), tau 0.4%;
equivalent in 8 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.1% at eir0.5; a magenta run is outside
malariasimulation’s replicate band in 29% of cells, a malariasimulation
run in 23%.  
*ms v ms:* pass. pooled -0.3% (-0.6% to +0.0%), tau 0.3%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.1% at eir16; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 37% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-sporozoite-rate-1.png)![](evidence_files/figure-html/fig-sporozoite-rate-1.png)

## Burden

### pfpr-eir

Microscopy PfPR in 2-10 year olds matches malariasimulation across
transmission intensity.

*Criterion:* equivalent within 2% at every EIR.  
*magenta:* pass. pooled -1.0% (-1.1% to -0.9%), tau 0.0%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.6% at eir0.5; a magenta run is outside malariasimulation’s replicate
band in 63% of cells, a malariasimulation run in 26%.  
*magenta aligned:* pass. pooled -1.3% (-1.4% to -1.2%), tau 0.0%;
equivalent in 5 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -1.6% at eir4; a magenta run is outside
malariasimulation’s replicate band in 74% of cells, a malariasimulation
run in 26%.  
*ms v ms:* pass. pooled -0.1% (-0.4% to +0.1%), tau 0.2%; equivalent in
6 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.3% at eir0.5; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 30% of cells, a malariasimulation
run in 38%.

![](evidence_files/figure-html/val-pfpr-eir-1.png)![](evidence_files/figure-html/fig-pfpr-eir-1.png)

### clinical-all

Clinical incidence, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. pooled +1.6% (+1.0% to +2.3%), tau 1.1%; equivalent
in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 1 (1 with Bonferroni intervals); largest
+4.1% at eir128; a magenta run is outside malariasimulation’s replicate
band in 70% of cells, a malariasimulation run in 30%.  
*magenta aligned:* pass. pooled +0.5% (-0.2% to +1.2%), tau 1.2%;
equivalent in 9 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +2.6% at eir128; a magenta run is outside
malariasimulation’s replicate band in 54% of cells, a malariasimulation
run in 30%.  
*ms v ms:* pass. pooled -0.3% (-0.5% to -0.1%), tau 0.0%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.9% at eir8; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 36% of cells, a malariasimulation
run in 40%.

![](evidence_files/figure-html/val-clinical-all-1.png)![](evidence_files/figure-html/fig-clinical-all-1.png)

### clinical-u5

Clinical incidence in under-fives matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. pooled +0.3% (-0.8% to +1.3%), tau 1.8%; equivalent
in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 1 (1 with Bonferroni intervals); largest
+3.9% at eir128; a magenta run is outside malariasimulation’s replicate
band in 60% of cells, a malariasimulation run in 27%.  
*magenta aligned:* pass. pooled -0.5% (-1.3% to +0.4%), tau 1.5%;
equivalent in 9 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +2.4% at eir128; a magenta run is outside
malariasimulation’s replicate band in 53% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled -0.1% (-0.3% to +0.2%), tau 0.2%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.1% at eir8; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 27% of cells, a malariasimulation
run in 40%.

![](evidence_files/figure-html/val-clinical-u5-1.png)![](evidence_files/figure-html/fig-clinical-u5-1.png)

### severe-all

Severe incidence, all ages, matches malariasimulation.

*Criterion:* equivalent within 5% at every EIR.  
*magenta:* pass. pooled +1.8% (+0.7% to +3.0%), tau 2.0%; equivalent in
7 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+5.3% at eir128; a magenta run is outside malariasimulation’s replicate
band in 54% of cells, a malariasimulation run in 29%.  
*magenta aligned:* pass. pooled +1.1% (+0.1% to +2.1%), tau 1.7%;
equivalent in 8 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +4.6% at eir128; a magenta run is outside
malariasimulation’s replicate band in 44% of cells, a malariasimulation
run in 29%.  
*ms v ms:* pass. pooled -0.3% (-0.7% to +0.1%), tau 0.3%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+1.4% at eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 29% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-severe-all-1.png)![](evidence_files/figure-html/fig-severe-all-1.png)

### infections-all

The incidence of new infections, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. pooled +6.2% (+1.4% to +11.0%), tau 8.7%;
equivalent in 5 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 4 (4 with Bonferroni
intervals); largest +24.6% at eir128; a magenta run is outside
malariasimulation’s replicate band in 77% of cells, a malariasimulation
run in 28%.  
*magenta aligned:* pass. pooled -0.5% (-0.8% to -0.2%), tau 0.4%;
equivalent in 8 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -1.9% at eir0.5; a magenta run is outside
malariasimulation’s replicate band in 28% of cells, a malariasimulation
run in 28%.  
*ms v ms:* pass. pooled -0.2% (-0.5% to +0.1%), tau 0.3%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.0% at eir16; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 34% of cells, a malariasimulation
run in 33%.

![](evidence_files/figure-html/val-infections-all-1.png)![](evidence_files/figure-html/fig-infections-all-1.png)

### treated-all

The rate of treatment, all ages, matches malariasimulation.

*Criterion:* equivalent within 3% at every EIR.  
*magenta:* **FAIL**. pooled +1.6% (+1.0% to +2.3%), tau 1.1%; equivalent
in 7 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 1 (1 with Bonferroni intervals); largest
+4.1% at eir128; a magenta run is outside malariasimulation’s replicate
band in 73% of cells, a malariasimulation run in 29%.  
*magenta aligned:* pass. pooled +0.5% (-0.2% to +1.2%), tau 1.2%;
equivalent in 9 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +2.4% at eir128; a magenta run is outside
malariasimulation’s replicate band in 53% of cells, a malariasimulation
run in 29%.  
*ms v ms:* pass. pooled -0.3% (-0.5% to -0.1%), tau 0.0%; equivalent in
9 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.2% at eir8; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 37% of cells, a malariasimulation
run in 36%.

![](evidence_files/figure-html/val-treated-all-1.png)![](evidence_files/figure-html/fig-treated-all-1.png)

### severe-u5

Severe incidence in under-fives matches malariasimulation.

*Criterion:* equivalent within 5% at every EIR.  
*magenta:* pass. pooled +1.4% (+0.1% to +2.7%), tau 2.2%; equivalent in
6 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+4.7% at eir128; a magenta run is outside malariasimulation’s replicate
band in 57% of cells, a malariasimulation run in 22%.  
*magenta aligned:* pass. pooled +0.7% (-0.7% to +2.0%), tau 2.3%;
equivalent in 8 of 9 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +4.9% at eir128; a magenta run is outside
malariasimulation’s replicate band in 51% of cells, a malariasimulation
run in 22%.  
*ms v ms:* pass. pooled -0.5% (-1.0% to -0.1%), tau 0.0%; equivalent in
8 of 9 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.7% at eir4; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 28% of cells, a malariasimulation
run in 33%.

![](evidence_files/figure-html/val-severe-u5-1.png)![](evidence_files/figure-html/fig-severe-u5-1.png)

## Age profiles

### prevalence-age

Microscopy prevalence by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. pooled -1.2% (-1.6% to -0.9%), tau 1.7%; equivalent
in 65 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 1 (1 with Bonferroni intervals); largest
-6.5% at 1-2, eir128; a magenta run is outside malariasimulation’s
replicate band in 54% of cells, a malariasimulation run in 27%.  
*magenta aligned:* **FAIL**. pooled -1.3% (-1.7% to -1.0%), tau 1.6%;
equivalent in 65 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (1 with Bonferroni
intervals); largest -6.5% at 1-2, eir128; a magenta run is outside
malariasimulation’s replicate band in 59% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled -0.1% (-0.1% to +0.0%), tau 0.1%; equivalent in
70 of 72 cells (1 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.1% at 0-1, eir0.5; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 36%.

![](evidence_files/figure-html/val-prevalence-age-1.png)![](evidence_files/figure-html/fig-prevalence-age-1.png)

### infections-age

The incidence of new infections by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. pooled +4.2% (+2.5% to +5.8%), tau 8.3%; equivalent
in 47 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 18 (17 with Bonferroni intervals); largest
+29.6% at 40+, eir128; a magenta run is outside malariasimulation’s
replicate band in 66% of cells, a malariasimulation run in 27%.  
*magenta aligned:* pass. pooled -1.1% (-1.4% to -0.9%), tau 1.3%;
equivalent in 67 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -5.2% at 0-1, eir4; a magenta run is outside
malariasimulation’s replicate band in 41% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled -0.3% (-0.4% to -0.1%), tau 0.3%; equivalent in
71 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.1% at 5-10, eir16; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 35%.

![](evidence_files/figure-html/val-infections-age-1.png)![](evidence_files/figure-html/fig-infections-age-1.png)

### clinical-age

Clinical incidence by age band matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* **FAIL**. pooled +1.5% (+0.9% to +2.2%), tau 3.3%; equivalent
in 55 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 6 (3 with Bonferroni intervals); largest
+15.2% at 40+, eir128; a magenta run is outside malariasimulation’s
replicate band in 66% of cells, a malariasimulation run in 28%.  
*magenta aligned:* pass. pooled -0.0% (-0.5% to +0.4%), tau 2.4%;
equivalent in 62 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -5.9% at 0-1, eir4; a magenta run is outside
malariasimulation’s replicate band in 56% of cells, a malariasimulation
run in 28%.  
*ms v ms:* pass. pooled -0.2% (-0.3% to -0.1%), tau 0.1%; equivalent in
69 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.4% at 1-2, eir8; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 36%.

![](evidence_files/figure-html/val-clinical-age-1.png)![](evidence_files/figure-html/fig-clinical-age-1.png)

### severe-age

Severe incidence by age band matches malariasimulation.

*Criterion:* equivalent within 10% in every age band at every EIR.  
*magenta:* inconclusive. pooled +1.9% (+0.9% to +3.0%), tau 4.1%;
equivalent in 43 of 72 cells (23 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (0 with Bonferroni
intervals); largest +38.7% at 40+, eir128; a magenta run is outside
malariasimulation’s replicate band in 33% of cells, a malariasimulation
run in 28%.  
*magenta aligned:* pass. pooled +0.8% (+0.2% to +1.5%), tau 2.2%;
equivalent in 56 of 72 cells (23 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -23.8% at 40+, eir8; a magenta run is outside
malariasimulation’s replicate band in 30% of cells, a malariasimulation
run in 28%.  
*ms v ms:* inconclusive. pooled -0.3% (-1.1% to +0.5%), tau 2.0%;
equivalent in 33 of 72 cells (20 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (0 with Bonferroni
intervals); largest -28.7% at 40+, eir64; a malariasimulation (odd runs)
run is outside malariasimulation’s replicate band in 35% of cells, a
malariasimulation run in 33%.

Severe cases are rare outside young children, so the counts in older
bands are small and their intervals wide; the wider tolerance reflects
that.

![](evidence_files/figure-html/val-severe-age-1.png)![](evidence_files/figure-html/fig-severe-age-1.png)

### states-age

The share of each age band in S, D, A, U and T matches
malariasimulation.

*Criterion:* equivalent within 5% in every band and state holding at
least 1% of the band, at every EIR.  
*magenta:* **FAIL**. pooled -0.7% (-1.0% to -0.4%), tau 2.5%; equivalent
in 202 of 233 cells (1 with the tolerance widened to malariasimulation’s
replicate SD), different in 9 (7 with Bonferroni intervals); largest
+11.7% at S, 1-2, eir128; a magenta run is outside malariasimulation’s
replicate band in 60% of cells, a malariasimulation run in 26%.  
*magenta aligned:* **FAIL**. pooled -0.6% (-0.9% to -0.3%), tau 2.4%;
equivalent in 204 of 233 cells (1 with the tolerance widened to
malariasimulation’s replicate SD), different in 10 (6 with Bonferroni
intervals); largest +12.0% at S, 1-2, eir128; a magenta run is outside
malariasimulation’s replicate band in 59% of cells, a malariasimulation
run in 26%.  
*ms v ms:* pass. pooled +0.0% (-0.0% to +0.0%), tau 0.1%; equivalent in
228 of 233 cells (1 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+3.4% at D, 1-2, eir32; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 36%.

malariasimulation has no prophylaxis state: a treated person returns to
S and is protected there. magenta holds them in P, so magenta’s S here
is S + P.

![](evidence_files/figure-html/val-states-age-1.png)![](evidence_files/figure-html/fig-states-age-1.png)

### age-structure

The population age structure matches malariasimulation.

*Criterion:* share of the population in each age band equivalent within
1% at every EIR.  
*magenta:* pass. pooled +0.0% (-0.0% to +0.0%), tau 0.0%; equivalent in
66 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+0.8% at 40+, eir0.5; a magenta run is outside malariasimulation’s
replicate band in 26% of cells, a malariasimulation run in 27%.  
*magenta aligned:* pass. pooled -0.0% (-0.1% to +0.0%), tau 0.2%;
equivalent in 64 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +0.7% at 40+, eir1; a magenta run is outside
malariasimulation’s replicate band in 28% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled -0.0% (-0.1% to +0.1%), tau 0.1%; equivalent in
40 of 72 cells (4 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.9% at 40+, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 32% of cells, a malariasimulation
run in 37%.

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
*magenta:* **FAIL**. pooled -2.2% (-2.6% to -1.9%), tau 1.6%; equivalent
in 66 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 1 (1 with Bonferroni intervals); largest
-5.3% at 20-40, eir128; a magenta run is outside malariasimulation’s
replicate band in 72% of cells, a malariasimulation run in 28%.  
*magenta aligned:* inconclusive. pooled -2.4% (-2.8% to -2.1%), tau
1.5%; equivalent in 64 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (0 with Bonferroni
intervals); largest -5.2% at 20-40, eir128; a magenta run is outside
malariasimulation’s replicate band in 73% of cells, a malariasimulation
run in 28%.  
*ms v ms:* pass. pooled -0.0% (-0.1% to +0.1%), tau 0.2%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.9% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 33% of cells, a malariasimulation
run in 34%.

![](evidence_files/figure-html/val-immunity-ib-1.png)![](evidence_files/figure-html/fig-immunity-ib-1.png)

### immunity-ica

Acquired clinical immunity (ICA) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* inconclusive. pooled -1.4% (-1.8% to -1.0%), tau 2.1%;
equivalent in 60 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (0 with Bonferroni
intervals); largest -7.0% at 0-1, eir8; a magenta run is outside
malariasimulation’s replicate band in 58% of cells, a malariasimulation
run in 28%.  
*magenta aligned:* inconclusive. pooled -2.6% (-2.9% to -2.3%), tau
1.5%; equivalent in 58 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 4 (0 with Bonferroni
intervals); largest -6.9% at 0-1, eir4; a magenta run is outside
malariasimulation’s replicate band in 77% of cells, a malariasimulation
run in 28%.  
*ms v ms:* pass. pooled -0.0% (-0.1% to +0.1%), tau 0.2%; equivalent in
70 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-3.0% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 32% of cells, a malariasimulation
run in 34%.

![](evidence_files/figure-html/val-immunity-ica-1.png)![](evidence_files/figure-html/fig-immunity-ica-1.png)

### immunity-icm

Maternal clinical immunity (ICM) in infants matches malariasimulation.

*Criterion:* equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
*magenta:* pass. pooled +0.4% (-0.1% to +0.9%), tau 1.1%; equivalent in
18 of 18 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.3% at 0-1, eir0.5; a magenta run is outside malariasimulation’s
replicate band in 53% of cells, a malariasimulation run in 31%.  
*magenta aligned:* pass. pooled -1.0% (-1.1% to -0.8%), tau 0.3%;
equivalent in 18 of 18 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.4% at 0-1, eir0.5; a magenta run is outside
malariasimulation’s replicate band in 49% of cells, a malariasimulation
run in 31%.  
*ms v ms:* pass. pooled -0.2% (-0.4% to +0.1%), tau 0.4%; equivalent in
18 of 18 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.2% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 40% of cells, a malariasimulation
run in 29%.

![](evidence_files/figure-html/val-immunity-icm-1.png)![](evidence_files/figure-html/fig-immunity-icm-1.png)

### immunity-id

Detection immunity (ID) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* inconclusive. pooled -2.1% (-2.5% to -1.7%), tau 1.8%;
equivalent in 58 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 6 (0 with Bonferroni
intervals); largest -7.0% at 0-1, eir8; a magenta run is outside
malariasimulation’s replicate band in 60% of cells, a malariasimulation
run in 27%.  
*magenta aligned:* **FAIL**. pooled -3.3% (-3.6% to -3.0%), tau 1.4%;
equivalent in 55 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 7 (4 with Bonferroni
intervals); largest -7.3% at 0-1, eir128; a magenta run is outside
malariasimulation’s replicate band in 87% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled -0.0% (-0.1% to +0.1%), tau 0.2%; equivalent in
70 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-3.0% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 35%.

![](evidence_files/figure-html/val-immunity-id-1.png)![](evidence_files/figure-html/fig-immunity-id-1.png)

### immunity-iva

Acquired severe-disease immunity (IVA) by age matches malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* inconclusive. pooled -2.0% (-2.4% to -1.6%), tau 1.9%;
equivalent in 58 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 5 (0 with Bonferroni
intervals); largest -6.9% at 0-1, eir8; a magenta run is outside
malariasimulation’s replicate band in 60% of cells, a malariasimulation
run in 27%.  
*magenta aligned:* **FAIL**. pooled -2.9% (-3.2% to -2.6%), tau 1.6%;
equivalent in 56 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 6 (4 with Bonferroni
intervals); largest -7.1% at 0-1, eir128; a magenta run is outside
malariasimulation’s replicate band in 83% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled +0.0% (-0.1% to +0.1%), tau 0.1%; equivalent in
71 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.9% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 35%.

![](evidence_files/figure-html/val-immunity-iva-1.png)![](evidence_files/figure-html/fig-immunity-iva-1.png)

### immunity-ivm

Maternal severe-disease immunity (IVM) in infants matches
malariasimulation.

*Criterion:* equivalent within 5% in the 0-1 and 1-2 bands at every
EIR.  
*magenta:* pass. pooled -0.1% (-0.4% to +0.2%), tau 0.7%; equivalent in
18 of 18 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-2.4% at 0-1, eir0.5; a magenta run is outside malariasimulation’s
replicate band in 40% of cells, a malariasimulation run in 31%.  
*magenta aligned:* pass. pooled -1.2% (-1.3% to -1.0%), tau 0.3%;
equivalent in 18 of 18 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.5% at 0-1, eir0.5; a magenta run is outside
malariasimulation’s replicate band in 61% of cells, a malariasimulation
run in 31%.  
*ms v ms:* pass. pooled -0.1% (-0.3% to +0.1%), tau 0.3%; equivalent in
18 of 18 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.2% at 0-1, eir1; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 37% of cells, a malariasimulation
run in 31%.

![](evidence_files/figure-html/val-immunity-ivm-1.png)![](evidence_files/figure-html/fig-immunity-ivm-1.png)

## Per-infection probabilities

### prob-infection

The probability an infectious bite infects (b) by age matches
malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* pass. pooled +0.1% (+0.0% to +0.1%), tau 0.2%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+0.7% at 5-10, eir64; a magenta run is outside malariasimulation’s
replicate band in 56% of cells, a malariasimulation run in 26%.  
*magenta aligned:* pass. pooled +0.2% (+0.1% to +0.2%), tau 0.2%;
equivalent in 72 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +0.5% at 5-10, eir128; a magenta run is outside
malariasimulation’s replicate band in 65% of cells, a malariasimulation
run in 26%.  
*ms v ms:* pass. pooled +0.0% (-0.0% to +0.0%), tau 0.0%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.2% at 10-15, eir128; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 32% of cells, a malariasimulation
run in 33%.

![](evidence_files/figure-html/val-prob-infection-1.png)![](evidence_files/figure-html/fig-prob-infection-1.png)

### prob-clinical

The probability an infection is clinical (phi) by age matches
malariasimulation.

*Criterion:* equivalent within 5% in every age band at every EIR.  
*magenta:* inconclusive. pooled -0.9% (-1.3% to -0.4%), tau 2.2%;
equivalent in 62 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 4 (0 with Bonferroni
intervals); largest -8.3% at 40+, eir128; a magenta run is outside
malariasimulation’s replicate band in 67% of cells, a malariasimulation
run in 28%.  
*magenta aligned:* open. pooled +0.5% (+0.4% to +0.6%), tau 0.5%;
equivalent in 72 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +2.2% at 40+, eir32; a magenta run is outside
malariasimulation’s replicate band in 60% of cells, a malariasimulation
run in 28%.  
*ms v ms:* pass. pooled +0.0% (-0.0% to +0.0%), tau 0.0%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.9% at 10-15, eir128; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 31% of cells, a malariasimulation
run in 35%.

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
*magenta:* **FAIL**. pooled -2.1% (-2.8% to -1.3%), tau 3.9%; equivalent
in 47 of 72 cells (2 with the tolerance widened to malariasimulation’s
replicate SD), different in 11 (3 with Bonferroni intervals); largest
-12.7% at 20-40, eir64; a magenta run is outside malariasimulation’s
replicate band in 66% of cells, a malariasimulation run in 27%.  
*magenta aligned:* open. pooled +1.3% (+1.1% to +1.5%), tau 0.8%;
equivalent in 63 of 72 cells (2 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +5.7% at 15-20, eir64; a magenta run is outside
malariasimulation’s replicate band in 60% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled +0.1% (-0.1% to +0.2%), tau 0.4%; equivalent in
58 of 72 cells (1 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+4.9% at 10-15, eir64; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 32% of cells, a malariasimulation
run in 36%.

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
*magenta:* pass. pooled -0.1% (-0.1% to -0.0%), tau 0.1%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.5% at 20-40, eir32; a magenta run is outside malariasimulation’s
replicate band in 64% of cells, a malariasimulation run in 27%.  
*magenta aligned:* pass. pooled +0.1% (+0.1% to +0.1%), tau 0.1%;
equivalent in 72 of 72 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +0.5% at 20-40, eir128; a magenta run is outside
malariasimulation’s replicate band in 82% of cells, a malariasimulation
run in 27%.  
*ms v ms:* pass. pooled +0.0% (+0.0% to +0.0%), tau 0.0%; equivalent in
72 of 72 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+0.3% at 40+, eir2; a malariasimulation (odd runs) run is outside
malariasimulation’s replicate band in 32% of cells, a malariasimulation
run in 37%.

![](evidence_files/figure-html/val-prob-detect-1.png)![](evidence_files/figure-html/fig-prob-detect-1.png)

## Treatment and seasonality

### treatment-coverage

PfPR and clinical incidence match malariasimulation with no treatment
and with 80% treatment.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
1, 8 and 64 with ft = 0 and 0.8.  
*magenta:* **FAIL**. pooled -0.2% (-1.2% to +0.8%), tau 2.1%; equivalent
in 10 of 12 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 2 (1 with Bonferroni intervals); largest
-4.5% at pfpr\_2\_10, eir1\_ft80; a magenta run is outside
malariasimulation’s replicate band in 68% of cells, a malariasimulation
run in 26%.  
*magenta aligned:* **FAIL**. pooled -0.7% (-1.5% to +0.1%), tau 1.6%;
equivalent in 9 of 12 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 1 (1 with Bonferroni
intervals); largest -3.8% at pfpr\_2\_10, eir64\_ft80; a magenta run is
outside malariasimulation’s replicate band in 50% of cells, a
malariasimulation run in 26%.  
*ms v ms:* pass. pooled -0.2% (-0.3% to -0.0%), tau 0.0%; equivalent in
12 of 12 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.1% at clin\_all, eir8\_ft80; a malariasimulation (odd runs) run is
outside malariasimulation’s replicate band in 22% of cells, a
malariasimulation run in 37%.

![](evidence_files/figure-html/val-treatment-coverage-1.png)![](evidence_files/figure-html/fig-treatment-coverage-1.png)

### seasonal

PfPR and clinical incidence match malariasimulation under seasonal
transmission.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
1, 8 and 64 with fleetcheck’s seasonal profile and a Sahelian one.  
*magenta:* **FAIL**. pooled -0.9% (-2.9% to +1.1%), tau 4.0%; equivalent
in 2 of 12 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 4 (4 with Bonferroni intervals); largest
-7.5% at pfpr\_2\_10, eir64\_sahel; a magenta run is outside
malariasimulation’s replicate band in 85% of cells, a malariasimulation
run in 32%.  
*magenta aligned:* **FAIL**. pooled -2.3% (-3.9% to -0.7%), tau 3.1%;
equivalent in 3 of 12 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 3 (2 with Bonferroni
intervals); largest -7.4% at pfpr\_2\_10, eir64\_sahel; a magenta run is
outside malariasimulation’s replicate band in 87% of cells, a
malariasimulation run in 32%.  
*ms v ms:* pass. pooled +0.0% (-0.1% to +0.1%), tau 0.0%; equivalent in
11 of 12 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-1.7% at pfpr\_2\_10, eir1\_sahel; a malariasimulation (odd runs) run is
outside malariasimulation’s replicate band in 37% of cells, a
malariasimulation run in 33%.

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
*magenta:* inconclusive. pooled -0.3% (-1.9% to +1.3%), tau 2.0%;
equivalent in 3 of 4 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.7% at pfpr\_2\_10, eir64\_ftstep; a magenta run
is outside malariasimulation’s replicate band in 82% of cells, a
malariasimulation run in 25%.  
*magenta aligned:* inconclusive. pooled -0.9% (-2.3% to +0.5%), tau
1.6%; equivalent in 3 of 4 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest -2.8% at pfpr\_2\_10, eir64\_ftstep; a magenta run
is outside malariasimulation’s replicate band in 79% of cells, a
malariasimulation run in 25%.  
*ms v ms:* pass. pooled -0.0% (-0.3% to +0.2%), tau 0.0%; equivalent in
4 of 4 cells (0 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
+0.2% at pfpr\_2\_10, eir8\_ftstep; a malariasimulation (odd runs) run
is outside malariasimulation’s replicate band in 15% of cells, a
malariasimulation run in 30%.

The comparison window (years 4 to 10) spans the change, so this tests
the response as well as the new level. The evidence page shows both
models through time.

![](evidence_files/figure-html/series-treatment-change-1.png)

![](evidence_files/figure-html/val-treatment-change-1.png)![](evidence_files/figure-html/fig-treatment-change-1.png)

### population-size

Results hold at 10,000 people as at 100,000.

*Criterion:* PfPR2-10 and clinical incidence equivalent within 3% at EIR
8 and 64 with 10,000 people.  
*magenta:* inconclusive. pooled +0.6% (-1.0% to +2.2%), tau 1.7%;
equivalent in 2 of 4 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +3.0% at clin\_all, eir64\_n1e4; a magenta run is
outside malariasimulation’s replicate band in 58% of cells, a
malariasimulation run in 42%.  
*magenta aligned:* pass. pooled +0.4% (-0.9% to +1.7%), tau 1.4%;
equivalent in 3 of 4 cells (0 with the tolerance widened to
malariasimulation’s replicate SD), different in 0 (0 with Bonferroni
intervals); largest +2.7% at clin\_all, eir64\_n1e4; a magenta run is
outside malariasimulation’s replicate band in 33% of cells, a
malariasimulation run in 42%.  
*ms v ms:* pass. pooled -0.4% (-1.1% to +0.2%), tau 0.0%; equivalent in
3 of 4 cells (1 with the tolerance widened to malariasimulation’s
replicate SD), different in 0 (0 with Bonferroni intervals); largest
-0.6% at pfpr\_2\_10, eir8\_n1e4; a malariasimulation (odd runs) run is
outside malariasimulation’s replicate band in 21% of cells, a
malariasimulation run in 45%.

![](evidence_files/figure-html/val-population-size-1.png)![](evidence_files/figure-html/fig-population-size-1.png)

## Stochastic behaviour

### replicate-spread

magenta’s run-to-run spread is the same as malariasimulation’s.

*Criterion:* ratio of between-replicate SDs, pooled over realised EIR,
PfPR2-10, clinical and severe incidence at every EIR, between 0.8 and
1.25.  
*magenta:* inconclusive. SD ratio 1.10 (90% CI 0.91 to 1.32), bounds
0.80 to 1.25; single cells 0.51 to 1.98, outside their 95% interval in 0
of 36.  
*magenta aligned:* pass. SD ratio 0.98 (90% CI 0.81 to 1.18), bounds
0.80 to 1.25; single cells 0.43 to 2.02, outside their 95% interval in 3
of 36.  
*ms v ms:* inconclusive (underpowered). SD ratio 0.90 (90% CI 0.68 to
1.18), bounds 0.80 to 1.25; single cells 0.18 to 4.29, outside their 95%
interval in 4 of 36.

magenta’s adult mosquitoes are individuals, so its spread includes the
noise of the mosquito population, which the mosquito ODE does not have.
At 100,000 people this adds little to the spread of the human outcomes.

### burn-in

magenta is settled by year 4, so the comparison window holds steady
state, wherever malariasimulation is.

*Criterion:* difference from malariasimulation the same within 2% in
years 4-7 and 7-10, for realised EIR, PfPR2-10, clinical and severe
incidence at every EIR.  
*magenta:* pass. pooled -0.3% (-0.4% to -0.1%), tau 0.4%; the difference
the same in both halves of the window in 27 of 36 cells, changed in 0 (0
with Bonferroni intervals); largest change -3.9% (sev\_all, eir1: +3.6%
then -0.4%).  
*magenta aligned:* pass. pooled -0.0% (-0.1% to +0.0%), tau 0.0%; the
difference the same in both halves of the window in 26 of 36 cells,
changed in 0 (0 with Bonferroni intervals); largest change -2.0%
(sev\_all, eir4: +0.3% then -1.7%).  
*ms v ms:* pass. pooled -0.1% (-0.1% to +0.0%), tau 0.0%; the difference
the same in both halves of the window in 25 of 36 cells, changed in 0 (0
with Bonferroni intervals); largest change -4.2% (sev\_all, eir0.5:
+1.4% then -2.9%).

### seed-reproducible

A magenta run is reproduced exactly by rerunning it with the same seed.

*Criterion:* identical outputs from two runs with the same seed.  
*magenta:* untested. needs a repeat run of one scenario with the same
seed.  
*magenta aligned:* untested. needs a repeat run of one scenario with the
same seed.  
*ms v ms:* untested. needs a repeat run of one scenario with the same
seed.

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
*ms v ms:* **FAIL**. malariasimulation (odd runs) takes 0.98x to 1.02x
the time of malariasimulation with individual mosquitoes; 16 to 105 min
against 16 to 103.

Against malariasimulation with individual mosquitoes, since magenta’s
mosquitoes are individuals too. Runs share cluster nodes of different
speeds, so single-run times are noisy. The magenta runs also pull the
full state at every 73-day period to compute kappa, which adds to its
time.
