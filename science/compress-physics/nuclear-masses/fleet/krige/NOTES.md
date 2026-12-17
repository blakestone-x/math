# krige: the mass surface as a Gaussian process

Scores (rules v2, `checker/check.py`, table order). Round-one leader `macro`: 21,032.8.

| File | Total | Program | Data | What |
|---|---|---|---|---|
| `model.py` | **21,567.9** | 2,831 | 18,736.9 | kriging mean, spread from nearby errors |
| `model_onekernel.py` | 21,647.1 | 3,330 | 18,317.1 | kriging mean and kriging variance, plus magic-number kinks |

Neither beats `macro` in total. `model_onekernel.py` has the lowest data bits of any
local-fit model so far (217 below `macro`, median error 88 against 94 keV) but pays 831
more program bits.

## The model
For each target: the 60 nearest decoded nuclides in the metric d2 = a^2 + b^2 - ab/2
(a = dZ, b = dN). Covariance = cubic generalised covariance (d2^1.5, no length scale)
+ vague prior (variance 1e5) on the mean function (constant, quadratic in Z and N,
|N-Z|/A, three parity offsets) + a nugget on each neighbour equal to (d2 + 0.5)^3 / 10,
d2 measured from the target. One `solve` gives the weights; the same solve gives the raw
variance q = k(0) - w.k. The amplitude is learned online: s^2 = q times the
kernel-weighted mean of error^2 / q on nearby decoded nuclides (weights (d2 + .5)^-2).
The vague prior is written as a kernel term, 1e5 * (F F' + 1), so no block matrix and
no special case for the first nuclides (a 0 x 0 solve works). Parity classes are three
offset columns in F; all four classes share one smooth kernel.

## What each step bought (data bits; offline replay of the checker formula unless marked)

| Step | Data before | after | Program |
|---|---|---|---|
| Plain universal kriging, r^3, 40 neighbours, linear + parity mean | - | 19,747 | about 2,900 |
| 40 -> 20 neighbours (10: 19,614; 14: 19,316; 28: 19,604; 80: 20,172) | 19,747 | 19,338 | 0 |
| Quadratic terms in the mean function | 19,338 | 19,222 | about +60 |
| Wigner column and constant nugget 0.3 | 19,222 | 18,993 | about +60 |
| Nugget growing as d2^3 from the target, 60 neighbours (d2^2: 18,778; d2^4: 19,418) | 18,993 | 18,692 | about +40 |
| Same without the r^3 kernel (pure weighted regression, kriging variance kept) | 18,692 | 18,811 | - |
| Calibration weights d2^-2.5 -> d2^-2 (d2^-3: 18,745) | 18,692 | 18,655 | -10 |
| Name reuse, `(a == 0) *` for the diagonal: 33 -> 28 identifiers (checker) | 3,224 | 3,061 | -163 |
| Kinks abs(N - 50, 82, 126), abs(Z - 50, 82) with kriging variance (checker) | 18,647.8 | 18,317.1 | +269 |
| Same kinks with the ad-hoc spread (checker) | 18,736.9 | 19,251.0 | +269 |

## Can one kernel do both jobs?
Same mean, two error bars (checker):
- without kinks: kriging variance 18,647.8, ad-hoc spread 18,736.9. The kernel's own
  variance saves 89 data bits and costs 230 program bits. It loses by 141.
- with kinks: kriging variance 18,317.1, ad-hoc 19,251.0. It saves 934 data bits for
  the same 230 program bits. The kink columns are often undetermined by the neighbours
  (rms error rises from 1,019 to 1,769 keV); the kriging variance widens exactly there,
  and the error history of nearby nuclides cannot know. Of the 934 bits, 697 are at
  A = 50 to 149, 215 at A >= 150, 271 on magic and magic + 1 lines, 124 at the edges.
So: the kernel variance is not worth its code on a well-conditioned mean, and is
essential once the mean function has terms that the neighbourhood may fail to pin
down. Both jobs from one kernel cost 3,330 program bits against 2,499 for `macro`.

`model_onekernel.py` against `macro`, data bits by class (negative: kernel better):
all -217; A < 16 +11 (median error 1,300 against 1,260 keV: worse); A 16 to 49 -25;
A 50 to 149 -60; A >= 150 -143 (60 against 70 keV); edge of the table (no (Z, N-1) or
no (Z-1, N) neighbour) -4 although its errors are smaller (148 against 156 keV), so the
bar is slightly worse calibrated there; magic or magic + 1 lines -64; N just past a
magic number -35; N = Z -17; parity classes ee -62, eo -70, oe -47, oo -37.

## Dead ends
- More neighbours with a constant nugget: 20 beat 40 and 80. The surface is not a
  stationary r^3 process; far points mislead unless their nugget grows with distance.
- White line kernels [same Z] + [same N] + [same A] (the Garvey-Kelson freedom as a
  kernel): +300 to +2,000 data bits at amplitudes 1 to 100. Dropped.
- Other kernel powers: d2^1.25 +33, d2^1.4 +28, d2^1.75 about +100; d2^2.5 with a
  quadratic mean +900.
- Isotropic metric +200; stronger anisotropy (-ab) +130.
- Vague prior 1e3 instead of 1e5: +310; 1e7: no change.
- Kinks without the kriging variance: +514 data bits, see above.

## Not done (time)
Kernel length-scale selection by recent predictive likelihood, a parity factor in the
kernel (instead of offsets), neighbour measurement errors on the diagonal, the Z-then-N
sweep, and tuning the three-component mixture were not tested.

## Best next question
The kriging variance earns its bits only where the mean is ill-determined. Can it be
had more cheaply: for example the leverage x'(X'WX)^-1 x of `macro`'s own weighted fit,
used as a multiplier of its ad-hoc spread? That would give `macro` the kinks' full
331-bit gain and protect further risky columns (mirror partner, more magic numbers)
for roughly 100 program bits.

## Checker and rules
- Nothing exploitable found; nothing outside the rules was used.
- Both files solve systems with condition numbers near 1e12 (vague prior). The score
  is reproducible here in fresh processes, but the rules pin Python and numpy, not the
  linear-algebra library behind `solve`; a different build could move the total by a
  few tenths of a bit. The same applies to any model built on `lstsq` or `solve`.
