# Frontier: predictions outside the table, and whether the error bars are honest

Headline model: the leader, `fleet/fuse/model.py` (20,197 bits; a local least-squares refit). Comparison models: `fleet/macro/model.py` (the same method, other constants) and
`fleet/local/model.py` (difference stencils).
The tool `predict_unmeasured.py` imports the checker's loader and parser, replays the 2,549 measured masses in the model's own order (it reproduces the checker's data bits: 18,309.3,
18,533.8, 18,244.7), then asks `predict()` for each of the 1,008 ground states NUBASE2020 marks `#` (`estimated.csv`), each query in its own forked process with the full table known.

## Definitions
- **prediction**: mean of the returned mixture. **spread**: half the width of its central 68.27% interval. The standard deviation is recorded (`detail_*.csv`) but is not the error bar: fuse
  and macro keep a 0.3% component 30 MeV wide, so their standard deviation is 1.2 to 45 times the spread (median 7.7 and 8.3; local: 1.87).
- **PIT**: probability, under the mixture blurred by the measurement sigma (the density the score uses), of a value below the measured one. **Coverage**: share of measured values inside the
  central 68.27 / 95.45 / 99.73% intervals. **rms score**: rms of the normal scores of the PIT (honest: 1.00; below 1 means bars too wide).
- **steps**: smallest |dZ| + |dN| to a measured nuclide. **z** = (prediction - estimate) / sqrt(spread^2 + sigma_est^2); positive means the model predicts a less bound nuclide than the
  evaluators.
- **normal context**: take the neighbours within |dZ| <= 2 and |dN| <= 2 that the model usually has when it predicts (cells already decoded in at least half of its replay predictions; for
  table order the 12 with lower A, or equal A and lower Z). At least 7 of them are measured; 7 is the 10th percentile of the replay. 107 of the 1,008 qualify (51 holes inside the measured
  region, 46 on the proton-rich edge, 10 on the neutron-rich edge). **populated**: the same test on all 24 neighbours (369). **thin context**: the 212 measured nuclides that had fewer than 7
  usual cells when predicted.

## 1. The leader: calibration on the 2,549 measured masses
Sampling error of the coverage: 0.9 / 0.4 / 0.1 points for 2,549 nuclides, 3.2 / 1.4 / 0.4 for 212. Chi-square of the PIT deciles has 9 degrees of freedom (1% point 21.7).

| group | n | inside 68.27% | inside 95.45% | inside 99.73% | rms score | chi2 |
|---|---|---|---|---|---|---|
| all | 2,549 | 73.7 | 97.7 | 100.0 | 0.90 | 55.9 |
| light, A < 40 | 248 | 75.4 | 96.8 | 100.0 | 0.85 | 16.0 |
| medium, 40 <= A < 150 | 1,221 | 73.1 | 97.7 | 100.0 | 0.91 | 18.4 |
| heavy, A >= 150 | 1,080 | 73.9 | 97.9 | 99.9 | 0.91 | 49.2 |
| normal context | 2,337 | 74.0 | 98.2 | 100.0 | 0.88 | 58.9 |
| thin context | 212 | 69.8 | 92.5 | 99.5 | 1.07 | 6.7 |

PIT deciles, all nuclides (flat: 255 each): 194 195 247 265 289 281 305 272 283 218.
**Verdict.** One step ahead the leader's error bars are honest and on the safe side: 10 to 13% too wide in every mass region (74% inside the 68% interval, 98% inside the 95% interval, the
outer deciles underfilled). It predicts slightly too bound: 53.3% of measured values lie above its median (55.1% for A >= 150), 3.4 standard errors from one half. With thin context the core
is exact (69.8%) and the 95% interval is a little short (92.5%, 2.1 standard errors low).

## 2. The leader against the evaluators' estimates, by distance
The estimates are extrapolations of trends, not measurements, and they rest on the same neighbouring masses as the model. A z spread below 1 is therefore expected, and a large |z| is a
prediction to be tested, not an error of either side. Shares are of |z| <= 1 / 2 / 3 in percent; medians in keV.

| subset | n | rms z | shares | median abs difference | median spread | median sigma_est |
|---|---|---|---|---|---|---|
| normal context | 107 | 0.67 | 87 / 99 / 100 | 95 | 147 | 200 |
| populated | 369 | 0.61 | 91 / 99 / 100 | 112 | 179 | 200 |
| **1 step** | 388 | **0.86** | 90 / 99 / 99 | 114 | 178 | 200 |
| **2 steps** | 241 | **1.70** | 80 / 91 / 96 | 224 | 218 | 400 |
| **3 steps** | 163 | **1.46** | 67 / 90 / 94 | 414 | 244 | 400 |
| 4 steps | 73 | 1.66 | 47 / 88 / 96 | 573 | 236 | 500 |
| 5 or more | 143 | 0.99 | 72 / 94 / 100 | 295 | 232 | 530 |

- The difference doubles from one step to two and again to three, while the spread rises by a third in all. On the neutron-rich side rms z is 0.65 / 0.88 / 1.21 / 1.45 at 1 / 2 / 3 / 4 steps
  (n = 188, 147, 115, 50); on the proton-rich side 1.13 / 2.50 / 1.96 / 2.08 (n = 141, 93, 47, 22).
- The proton-rich excess has one cause. No measured nuclide with N < Z has A above 75, so for the 28 targets with N < Z and A from 76 to 99 the |N - Z| term has been fitted on one side of
  its cusp only. There the leader predicts a median 1.5 MeV, and up to 7.5 MeV (92Ag), less bound than the evaluators (rms z 5.5), with spreads near 0.3 MeV. This follows from the form of
  the formula, not from data near the target. Without these 28, rms z over both sides is 0.61 / 0.89 / 1.24 / 1.38 at 1 / 2 / 3 / 4 steps.
- Five or more steps out (123 of the 143 have Z >= 100) the agreement is between two smooth extrapolations where there are almost no data. It is not a test: macro, the same method with other
  constants, differs from the leader there by a median 1.4 MeV.

## 3. The leader against real masses, one to three steps out (hold-out)
`make_holdout.py` peels three layers off the measured table (a layer: every nuclide with a neighbour one step in Z or N that is not in the table). The core of 1,399 nuclides is replayed and
the model is asked for the 1,150 removed ones, whose masses are known, so here z is a real standardised error.

| steps from the core | n | rms z | inside 1 / 2 / 3 spreads, % | median abs error, keV | median spread, keV |
|---|---|---|---|---|---|
| 1 | 308 | 1.19 | 78 / 93 / 97 | 111 | 212 |
| 2 | 312 | 1.97 | 59 / 83 / 93 | 207 | 241 |
| 3 | 316 | 5.08 | 40 / 66 / 76 | 419 | 265 |
| 4 | 84 | 4.42 | 35 / 58 / 68 | 575 | 247 |

The median errors (111, 207, 419, 575 keV) are the same as the median differences from the evaluators at the true frontier (114, 224, 414, 573 keV): most of the disagreement in section 2 is
the size of the model's own extrapolation error.

## 4. One-step league, multi-step use
The league scores each mass predicted one step beyond what is already decoded, and that is the only place where the winner's error bar has been tuned and checked. Its mean degrades
gracefully: the median error doubles with each further step (0.11, 0.21, 0.42 MeV against real masses). Its error bar does not follow: the spread grows 12% per step, so the 68% interval
holds 78% one step out, 59% at two and 40% at three, and the 95% interval holds 93%, 83% and 66%. To be honest the spread would have to be multiplied by 1.3 to 2 at two steps and by 2.3 to 5
at three (the lower figure from the median error, the higher from the rms). Used two or more steps out as it stands, the winner gives a usable central value on the neutron-rich side and an
error bar that claims too much; for N < Z above A = 75 it should not be used at all. Nothing in the score rewards or penalises any of this.

## 5. The leader's 15 largest disagreements with the evaluators, one step out (keV)
| # | nuclide | Z | N | prediction ± spread | estimate ± sigma | difference | z | context | macro z | local z |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 93Ag | 47 | 46 | -41412 ± 284 | -46400 ± 400 | +4988 | +10.17 | thin, proton-rich | +19.18 | -1.62 |
| 2 | 91Pd | 46 | 45 | -42918 ± 317 | -46170 ± 420 | +3252 | +6.18 | thin, proton-rich | +11.86 | -1.85 |
| 3 | 51Ar | 18 | 33 | -8848 ± 616 | -6490 ± 400 | -2358 | -3.21 | populated, neutron-rich | -3.58 | -8.96 |
| 4 | 52Ar | 18 | 34 | -3695 ± 633 | -1380 ± 600 | -2315 | -2.65 | populated, neutron-rich | -2.63 | -9.63 |
| 5 | 104Y | 39 | 65 | -53549 ± 131 | -54080 ± 200 | +531 | +2.22 | normal, neutron-rich | +2.40 | +0.15 |
| 6 | 246Am | 95 | 151 | 64832 ± 84 | 64994 ± 18 | -162 | -1.87 | normal, neutron-rich | -1.79 | -1.07 |
| 7 | 39Al | 13 | 26 | 20641 ± 348 | 21490 ± 300 | -849 | -1.85 | populated, neutron-rich | -2.05 | +0.79 |
| 8 | 217U | 92 | 125 | 23156 ± 75 | 22970 ± 80 | +186 | +1.69 | normal, hole | +2.44 | -0.15 |
| 9 | 253Md | 101 | 152 | 81327 ± 90 | 81170 ± 30 | +157 | +1.66 | normal, hole | +1.84 | +0.64 |
| 10 | 70Fe | 26 | 44 | -37446 ± 191 | -36890 ± 300 | -556 | -1.56 | populated, neutron-rich | -1.90 | -6.33 |
| 11 | 260Lr | 103 | 157 | 98059 ± 58 | 98280 ± 130 | -221 | -1.55 | thin, neutron-rich | -1.56 | -1.42 |
| 12 | 257Lr | 103 | 154 | 92548 ± 70 | 92670 ± 40 | -122 | -1.50 | normal, neutron-rich | -1.55 | -0.29 |
| 13 | 54Cu | 29 | 25 | -21912 ± 226 | -21240 ± 400 | -672 | -1.46 | normal, proton-rich | -1.51 | -1.41 |
| 14 | 170Ir | 77 | 93 | -23368 ± 81 | -23180 ± 100 | -188 | -1.46 | normal, hole | -1.48 | -1.40 |
| 15 | 190Ta | 73 | 117 | -28340 ± 170 | -28720 ± 200 | +380 | +1.45 | thin, neutron-rich | +1.11 | +3.24 |

Only 5 of the 388 one-step nuclides exceed |z| = 2. 93Ag and 91Pd are the N < Z case of section 2. For 51Ar and 52Ar the leader predicts 2.4 and 2.3 MeV more bound than the evaluators; macro
agrees with it. For 104Y it predicts 0.53 MeV less bound, in normal context, where local sides with the evaluators. For 246Am it sits 162 keV below an estimate quoted to 18 keV.

## 6. Comparison: macro and local
Coverage is inside 68.27 / 95.45 / 99.73%; rms z against the evaluators; hold-out rms z against real masses.

| model | data bits | coverage, all | coverage, thin context | rms z, normal context | rms z at 1 / 2 / 3 steps | hold-out rms z at 1 / 2 / 3 steps |
|---|---|---|---|---|---|---|
| fuse | 18,309 | 73.7 / 97.7 / 100.0 | 69.8 / 92.5 / 99.5 | 0.67 | 0.86 / 1.70 / 1.46 | 1.19 / 1.97 / 5.08 |
| macro | 18,534 | 71.8 / 97.3 / 99.9 | 69.3 / 91.5 / 99.1 | 0.72 | 1.37 / 2.64 / 2.22 | 1.27 / 1.81 / 3.24 |
| local | 18,245 | 66.4 / 98.4 / 99.8 | 55.2 / 92.5 / 97.2 | 1.53 | 2.48 / 4.31 / 6.95 | 11.3 / 31.5 / 55.7 |

- **macro** behaves like the leader: bars 7 to 10% too wide, same sign of bias, same failure for N < Z but larger (93Ag 8.4 MeV, 92Ag 11.3 MeV less bound than the evaluators). In normal
  context the two differ by a median 26 keV (rms 0.19 of their combined spread); at 1 / 2 / 3 / 4 / 5+ steps by 35 / 119 / 240 / 412 / 1,433 keV.
- **local** has an honest core in normal context (67% inside 68%) and too much tail (98.4% inside 95%), but with thin context it is overconfident (55% inside 68%). Its stencils reach
  backward only, so outside the table most have no data: 78Ni, one step from 79Cu, is predicted at the mass of 77Cu, 14.0 MeV below the estimate, with a spread of 2.1 MeV. It agrees with the
  evaluators in the 51 holes (rms z 0.71; the leader 0.68) and should not be used anywhere else outside the table. In normal context its largest disagreements are 104Sb (1.6 MeV more bound
  than the evaluators, z = -9.5), 108I (1.3 MeV less bound, +5.2), 103Sb (1.8 MeV more bound, -5.1) and 185Bi (1.2 MeV more bound, -4.6); the leader and macro side with the evaluators on all
  four. Leader against local: rms 0.99 of the combined spread in normal context, 2.30 one step out, 4.35 two steps out.

## 7. Rerunning, limits
    python3 fleet/frontier/predict_unmeasured.py fleet/NAME/model.py --out pred.csv --detail detail.csv
    python3 fleet/frontier/make_holdout.py core.csv targets.csv
    python3 fleet/frontier/predict_unmeasured.py fleet/NAME/model.py --data core.csv --estimated targets.csv
    python3 fleet/frontier/compare_models.py detail_A.csv detail_B.csv

Run from `nuclear-masses/`. The tool needs nothing from a model beyond the rules (it honours `order()`, the three return forms and module state), prints the data bits, which must equal the
checker's, and skips with a warning any nuclide on which `predict()` fails. Time: 20 s for fuse, 23 s for macro, 13 s for local (one core, about 2,000 forked queries). The sigma handed to
`predict()` for a nuclide outside the table is the median sigma of its nearest measured nuclides; none of the three models reads it. `make_estimated.py` rebuilds `estimated.csv` from
`nubase_4.mas20.txt`. Files: `predictions_{fuse,macro,local}.csv` and, with context flags and all z values, `detail_*.csv`.
Limits: the estimates share their inputs with the models, so sections 2 and 5 measure agreement, not truth. The hold-out is a test on real masses, but its targets lie nearer to stability
than the true frontier, so it is likely to flatter every model.
