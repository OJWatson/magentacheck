# Individual mosquitoes

The malariasimulation bank is also run with adult mosquitoes as
individuals (`individual_mosquitoes = TRUE`, configuration
`parity_imos`), as magenta’s are. It is not the reference for the
claims, because malariasimulation’s individual mosquitoes do not hold
its own equilibrium. An infected mosquito becomes infectious after an
exponential delay with mean `dem` (`log_uniform(n, dem)`), while the
equilibrium and the mosquito ODE use a fixed delay of `dem` days. More
mosquitoes live through an exponential delay, 1 / (1 + mu dem) against
exp(-mu dem), about 0.43 against 0.27 here, so more of them become
infectious. The mosquito density is the same but the sporozoite rate and
the realised EIR are well above the target from the first year.
magenta’s individual mosquitoes match the ODE.

The runs are used here for that comparison and for speed: magenta’s
mosquitoes are individuals, so the like-for-like time is
malariasimulation’s with individual mosquitoes. The speed claim on the
scoreboard is against these runs.

## Transmission and burden

magenta in pink, malariasimulation with the mosquito ODE in dark blue
and with individual mosquitoes in light blue, at each EIR in the
transmission group.

![](mosquitoes_files/figure-html/values-1.png)

## Through time

![](mosquitoes_files/figure-html/series-1.png)

## Speed

Mean minutes per run, 100,000 people for 10 years on one cluster core,
against malariasimulation with individual mosquitoes only, since both
then simulate each mosquito. The magenta runs also pull the full state
at every 73-day period to compute kappa.

![](mosquitoes_files/figure-html/speed-1.png)

|   EIR | magenta | malariasimulation, individual mosquitoes | magenta / malariasimulation |
| ----: | ------: | ---------------------------------------: | --------------------------: |
|   0.5 |    4.33 |                                    15.92 |                        0.27 |
|   1.0 |    4.89 |                                    16.58 |                        0.30 |
|   2.0 |    5.91 |                                    17.33 |                        0.34 |
|   4.0 |    8.17 |                                    18.92 |                        0.43 |
|   8.0 |   11.71 |                                    22.50 |                        0.52 |
|  16.0 |   16.79 |                                    27.42 |                        0.61 |
|  32.0 |   27.49 |                                    38.83 |                        0.71 |
|  64.0 |   52.06 |                                    61.93 |                        0.84 |
| 128.0 |   94.27 |                                   104.08 |                        0.91 |
