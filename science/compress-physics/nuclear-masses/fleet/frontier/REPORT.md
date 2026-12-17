# Frontier: predictions outside the table, and whether the error bars are honest

Models: `fleet/macro/model.py` (local least-squares refit) and `fleet/local/model.py` (difference stencils). The tool `predict_unmeasured.py` imports the checker's loader and parser, replays
the 2,549 measured masses in the model's own order (it reproduces the checker's data bits: 18,533.8 and 18,244.7), then asks `predict()` for each of the 1,008 ground states NUBASE2020 marks
`#` (`estimated.csv`), each query in its own forked process with the full table known.

## Definitions
- **prediction**: mean of the returned mixture. **spread**: half the width of its central 68.27% interval. The standard deviation is recorded (`detail_*.csv`) but is not used as the error
  bar: macro keeps a 0.3% component 30 MeV wide, so its standard deviation is 1.2 to 45 times the spread (median 8.3; local: always 1.87).
- **PIT**: probability, under the mixture blurred by the measurement sigma (the density the score uses), of a value below the measured one. Honest error bars give a flat histogram, and
  central intervals that hold their nominal shares.
- **steps**: smallest |dZ| + |dN| to a measured nuclide. **z** = (prediction - estimate) / sqrt(spread^2 + sigma_est^2); positive means the model predicts a less bound nuclide than the
  evaluators.
- **normal context**: take the neighbours within |dZ| <= 2 and |dN| <= 2 that the model usually has when it predicts (cells already decoded in at least half of its replay predictions; for
  table order the 12 with lower A, or equal A and lower Z). At least 7 of them are measured; 7 is the 10th percentile of the replay. 107 of the 1,008 qualify: 51 holes inside the measured
  region, 46 on the proton-rich edge, 10 on the neutron-rich edge. **populated**: the same test on all 24 neighbours whatever their direction (369 nuclides). **thin context**: the 212
  measured nuclides that had fewer than 7 usual cells when they were predicted.

## 1. Calibration on the measured table
Share of measured values inside the central 68.27 / 95.45 / 99.73% intervals, rms of the normal scores of the PIT (honest: 1.00), chi-square of the decile histogram (9 degrees of freedom; 5%
point 16.9, 1% point 21.7). Sampling error of the shares: 0.9 / 0.4 / 0.1 points for 2,549 nuclides, 3.2 / 1.4 / 0.4 for 212.

| group | n | macro: shares | rms | chi2 | local: shares | rms | chi2 |
|---|---|---|---|---|---|---|---|
| all | 2,549 | 71.8 / 97.3 / 99.9 | 0.93 | 27.0 | 66.4 / 98.4 / 99.8 | 0.96 | 19.7 |
| light, A < 40 | 248 | 73.4 / 96.8 / 100 | 0.90 | 8.1 | 68.1 / 99.2 / 100 | 0.94 | 16.0 |
| medium, 40 <= A < 150 | 1,221 | 71.4 / 97.3 / 99.9 | 0.94 | 5.2 | 65.8 / 98.1 / 99.8 | 0.97 | 16.2 |
| heavy, A >= 150 | 1,080 | 71.9 / 97.5 / 99.9 | 0.93 | 29.7 | 66.8 / 98.4 / 99.7 | 0.96 | 11.5 |
| normal context | 2,337 | 72.1 / 97.9 / 100 | 0.91 | 32.8 | 67.4 / 98.9 / 100 | 0.93 | 18.3 |
| thin context | 212 | 69.3 / 91.5 / 99.1 | 1.09 | 11.5 | 55.2 / 92.5 / 97.2 | 1.28 | 22.1 |

Deciles of the PIT, all nuclides (flat: 255 each): macro 208 228 231 266 254 276 293 272 283 238; local 244 255 211 233 260 262 239 283 283 279. Within 1 / 2 / 3 standard deviations of the
mixture: macro 99.5 / 99.8 / 99.8% (its own mixture expects 98.7 / 99.6 / 99.7), local 87.8 / 98.2 / 99.5% (expects 86.2 / 95.2 / 97.3).

**Verdict.** In normal context both models state honest error bars, a little on the safe side. Macro's are 7 to 10% too wide (72% of values inside its 68% interval). Local's core is right
(67%). Both carry more tail than the data need: 97 to 99% inside the 95% interval, and local budgets 2.7% beyond three standard deviations where 0.5% occur. The widths do not depend on the
mass region. Two defects remain. (a) Both predict slightly too bound: 53.4% of measured values lie above macro's median (55.7% for A >= 150) and 52.8% above local's, 3.5 and 2.8 standard
errors from one half. (b) With thin context, which is the situation of 901 of the 1,008 nuclides outside the table, macro stays close to honest (69 / 92 / 99) and local is overconfident: 55%
inside its 68% interval, rms score 1.28.

## 2. Predictions against the evaluators' estimates
The estimates are extrapolations of trends, not measurements, and they rest on the same neighbouring masses as the models. A z spread below 1 is therefore expected, and a large |z| is a
prediction to be tested, not an error of either side. Shares are of |z| <= 1 / 2 / 3, in percent; differences in keV.

| subset | n | macro rms z | shares | median abs diff | local rms z | shares | median abs diff |
|---|---|---|---|---|---|---|---|
| **normal context** | 107 | **0.72** | 85 / 98 / 100 | 109 | **1.53** | 74 / 92 / 95 | 132 |
| normal, holes | 51 | 0.74 | 84 / 98 / 100 | 98 | 0.71 | 88 / 98 / 100 | 100 |
| normal, proton-rich edge | 46 | 0.48 | 96 / 100 / 100 | 126 | 2.19 | 54 / 83 / 89 | 271 |
| normal, neutron-rich edge | 10 | 1.32 | 40 / 90 / 100 | 122 | 0.53 | 90 / 100 / 100 | 72 |
| populated | 369 | 0.66 | 89 / 98 / 100 | 109 | 2.32 | 62 / 82 / 86 | 231 |
| 1 step, any context | 388 | 1.37 | 88 / 98 / 99 | 110 | 2.48 | 59 / 81 / 85 | 257 |
| 2 steps | 241 | 2.64 | 78 / 89 / 94 | 217 | 4.31 | 27 / 46 / 61 | 6,241 |
| 3 steps | 163 | 2.22 | 61 / 85 / 90 | 461 | 6.95 | 6 / 17 / 26 | 23,494 |
| 4 steps | 73 | 1.97 | 51 / 78 / 86 | 560 | 7.02 | 7 / 16 / 23 | 31,540 |
| 5 or more | 143 | 4.16 | 18 / 35 / 49 | 1,617 | 16.18 | 1 / 1 / 2 | 148,410 |

- **macro** agrees with the evaluators inside the combined error bars wherever the neighbourhood is populated (rms z 0.66 to 0.72, median difference 109 keV, largest |z| 2.4 in normal
  context). Its spread does not grow with distance (median 199, 232, 256, 230, 171 keV at 1, 2, 3, 4, 5+ steps) while the difference does: the error bar is usable one step out and is not an
  error bar from three steps on. On the neutron-rich side it holds for two steps (rms z 0.70, 0.92, 1.35 at 1, 2, 3 steps; n = 188, 147, 115). On the proton-rich side the formula changes
  character for the 13 targets with N < Z between A = 86 and 99, where no measured nuclide has N < Z: its |N - Z| / A term has been fitted on one side of the cusp only. There macro predicts
  93Ag 8.4 MeV, 99Sn 7.4 MeV, 91Pd 5.5 MeV (one step out) and 92Ag 11.3 MeV (two steps) less bound than the evaluators, with spreads of 0.2 to 0.9 MeV. These follow from the form of the
  formula, not from nearby data.
- **local** agrees as well as macro in the holes (rms z 0.71) and not beyond them. Its stencils reach backward only, so outside the table most have no data: 78Ni, one step from 79Cu, is
  predicted at the mass of 77Cu, 14.0 MeV below the estimate, with a spread of 2.1 MeV. Two steps out the median difference is 6 MeV. The spreads quoted there (2,111 or 8,870 keV for 442 of
  the 1,008 nuclides) are the errors its low-order stencils recorded at the end of the table, not a statement about the target. Local should not be used outside the table except in holes.
- **Sign.** Both models sit below the estimates (median z -0.03 to -0.16, median difference -8 to -47 keV), the same sign as their bias on measured masses. **State.** Asking each nuclide
  during the replay, right after its window was decoded, instead of at the end, changes little in normal context: rms z 0.67 for macro and 1.19 for local.

## 3. The 25 largest disagreements in normal context (prediction ± spread, estimate ± sigma, keV)
| # | macro | prediction | estimate | z | local | prediction | estimate | z |
|---|---|---|---|---|---|---|---|---|
| 1 | 217U | 23209 ± 57 | 22970 ± 80 | +2.44 | 104Sb | -60945 ± 142 | -59300 ± 100 | -9.47 |
| 2 | 104Y | -53504 ± 133 | -54080 ± 200 | +2.40 | 108I | -51447 ± 232 | -52770 ± 100 | +5.24 |
| 3 | 253Md | 81342 ± 88 | 81170 ± 30 | +1.84 | 103Sb | -58470 ± 182 | -56670 ± 300 | -5.13 |
| 4 | 246Am | 64838 ± 85 | 64994 ± 18 | -1.79 | 185Bi | -3484 ± 260 | -2240 ± 80 | -4.57 |
| 5 | 38Al | 15854 ± 331 | 16470 ± 150 | -1.70 | 42V | -5858 ± 537 | -7620 ± 200 | +3.08 |
| 6 | 257Lr | 92537 ± 76 | 92670 ± 40 | -1.55 | 184Bi | 498 ± 224 | 1250 ± 120 | -2.96 |
| 7 | 54Cu | -21956 ± 253 | -21240 ± 400 | -1.51 | 57Zn | -33571 ± 426 | -32550 ± 200 | -2.17 |
| 8 | 170Ir | -23373 ± 84 | -23180 ± 100 | -1.48 | 26P | 13077 ± 953 | 10970 ± 200 | +2.16 |
| 9 | 174Au | -14223 ± 73 | -14060 ± 100 | -1.32 | 118Ba | -62677 ± 119 | -62200 ± 200 | -2.05 |
| 10 | 38Sc | -4710 ± 298 | -4250 ± 200 | -1.28 | 56Zn | -26337 ± 418 | -25390 ± 400 | -1.64 |
| 11 | 258Lr | 94629 ± 71 | 94780 ± 100 | -1.23 | 227Pu | 37012 ± 124 | 36770 ± 100 | +1.52 |
| 12 | 259Lr | 95743 ± 60 | 95850 ± 70 | -1.16 | 54Cu | -21950 ± 304 | -21240 ± 400 | -1.41 |
| 13 | 21C | 46714 ± 716 | 45640 ± 600 | +1.15 | 170Ir | -23370 ± 92 | -23180 ± 100 | -1.40 |
| 14 | 259Rf | 98261 ± 70 | 98370 ± 70 | -1.10 | 251No | 82146 ± 484 | 82850 ± 180 | -1.36 |
| 15 | 248Es | 70180 ± 97 | 70300 ± 50 | -1.10 | 62Ge | -40940 ± 870 | -42140 ± 140 | +1.36 |
| 16 | 237Am | 46670 ± 73 | 46570 ± 60 | +1.05 | 235Cm | 47828 ± 90 | 48010 ± 100 | -1.35 |
| 17 | 56Zn | -26012 ± 496 | -25390 ± 400 | -0.98 | 240Bk | 55384 ± 139 | 55660 ± 150 | -1.35 |
| 18 | 209Th | 16276 ± 83 | 16400 ± 100 | -0.96 | 242Bk | 57518 ± 112 | 57750 ± 140 | -1.30 |
| 19 | 228Np | 33693 ± 107 | 33830 ± 100 | -0.94 | 178Ta | -50404 ± 143 | -50600 ± 50 | +1.29 |
| 20 | 80Zr | -54300 ± 414 | -54760 ± 300 | +0.90 | 21C | 46590 ± 472 | 45640 ± 600 | +1.25 |
| 21 | 59Ti | -26452 ± 619 | -25880 ± 300 | -0.83 | 78Y | -52817 ± 431 | -52170 ± 300 | -1.23 |
| 22 | 258No | 91382 ± 62 | 91480 ± 100 | -0.83 | 112Cs | -46166 ± 172 | -46420 ± 120 | +1.21 |
| 23 | 116Ba | -54759 ± 438 | -54380 ± 200 | -0.79 | 209Th | 16261 ± 68 | 16400 ± 100 | -1.15 |
| 24 | 254Md | 83548 ± 84 | 83450 ± 100 | +0.75 | 59Ga | -33155 ± 502 | -33760 ± 170 | +1.14 |
| 25 | 233Am | 43148 ± 154 | 43290 ± 110 | -0.75 | 60Ga | -38956 ± 537 | -39590 ± 200 | +1.11 |

Local's six largest are odd-Z nuclides on the proton-rich edge, four of them one proton above a closed shell (Z = 51 and 83): it predicts 104Sb and 103Sb 1.6 and 1.8 MeV more bound, 185Bi
1.2 MeV more bound and 108I 1.3 MeV less bound than the evaluators, who quote 80 to 300 keV. Macro sides with the evaluators on all four, inside spreads of 0.6 to 5.8 MeV. Outside normal
context but in a populated neighbourhood, macro predicts 51Ar and 52Ar 2.6 MeV more bound (z = -3.6 and -2.6).

## 4. Where the two models disagree with each other
With z_ab = (macro - local) / sqrt(spread_macro^2 + spread_local^2), from `compare_models.py`: in normal context rms z_ab is 0.83, 1.9% exceed 2, none exceeds 3, and the median difference is
121 keV. Populated: 2.01, 15.2%, 9.5%, 218 keV. At 1, 2 and 3 steps: rms 2.63, 4.47, 6.91; 17%, 55%, 83% exceed 2; median difference 253, 6,164, 24,414 keV. So the models agree with each
other in normal context, where two cases exceed 2. 104Y (+2.9): macro -53,504 ± 133, local -54,045 ± 129, evaluators -54,080 ± 200. 42V (-2.0): macro -8,161 ± 991, local -5,858 ± 537,
evaluators -7,620 ± 200. Outside it they part at once. In each of the 15 largest cases among populated nuclides (97Br, 90As, 96Br, 52Ar, 100Kr, 51Ar, 145I, 130Ag, 129Ag, 78Ni, 128Ag, 77Ni,
108Zr, 70Fe, 76Ni) local lies 12 to 19 MeV below macro, and macro is within 0.8 MeV of the evaluators in 13 of them.

## 5. Rerunning, limits, next question
    python3 fleet/frontier/predict_unmeasured.py fleet/NAME/model.py --out pred.csv --detail detail.csv
    python3 fleet/frontier/compare_models.py detail_A.csv detail_B.csv

Run from `nuclear-masses/`. The tool needs nothing from a model beyond the rules (it honours `order()`, the three return forms and module state) and prints the data bits, which must equal
the checker's. Time: 26 s for macro, 13 s for local (one core each, about 2,000 forked queries). The sigma handed to `predict()` for an unmeasured nuclide is the median sigma of its nearest
measured nuclides; neither model reads it. Checked unchanged on `fleet/order/model.py` (its own `order()`; 20,938.5 data bits reproduced) and `fleet/mix/model.py`. `make_estimated.py`
rebuilds `estimated.csv` from `nubase_4.mas20.txt`. Limits: the estimates share their inputs with the models, so section 2 measures agreement, not truth; the only test of the frontier regime
on real masses is the thin-context row of section 1. Next: hold out the outermost one, two and three measured isotopes of every element and score them with the same tool, which would measure
the error bar k steps out against measurements instead of estimates.
