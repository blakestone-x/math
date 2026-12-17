# krige: the mass surface as a Gaussian process

Scores (rules v2, `checker/check.py`, table order). Round-one leader `macro`: 21,032.8
(2,499 + 18,533.8).

| File | Total | Program | Data | What |
|---|---|---|---|---|
| `model.py` | **21,135.8** | 2,663 | 18,472.8 | `macro`'s weighted fit read as a process: mean and variance from one pseudo-inverse |
| `model_local.py` | 21,567.9 | 2,831 | 18,736.9 | r^3 kriging mean on 60 neighbours, spread from nearby errors |
| `model_onekernel.py` | 21,647.1 | 3,330 | 18,317.1 | r^3 kriging mean and kriging variance, plus magic-number kinks |

None beats `macro` in total. `model_onekernel.py` has 217 fewer data bits than `macro`
(median error 88 against 94 keV) but 831 more program bits.

## The kriging model (`model_onekernel.py`)
For each target: the 60 nearest decoded nuclides in the metric d2 = a^2 + b^2 - ab/2
(a = dZ, b = dN). Covariance = cubic generalised covariance d2^1.5 (no length scale)
+ vague prior (variance 1e5) on the mean function (constant, quadratic in Z and N,
|N-Z|/A, three parity offsets, kinks) + a nugget on each neighbour of (d2 + 0.5)^3 / 10,
d2 measured from the target: the model is trusted only locally. One `solve` gives the
weights w and the raw variance q = k(0) - w.k. The amplitude is learned online:
s^2 = q times the kernel-weighted mean of error^2 / q on nearby decoded nuclides.
The vague prior is a kernel term, 1e5 * (F F' + 1): no block matrix, no special case
for the first nuclides. All four parity classes share one smooth kernel.

## What each step bought
Data bits, offline replay of the checker formula (exact on `macro`) unless marked.

| Step | Before | After |
|---|---|---|
| Universal kriging, r^3, 40 neighbours, linear + parity mean, constant nugget | - | 19,747 |
| 40 -> 20 neighbours (10: 19,614; 14: 19,316; 28: 19,604; 80: 20,172) | 19,747 | 19,338 |
| Quadratic terms in the mean function | 19,338 | 19,222 |
| Wigner column, nugget 0.01 -> 0.3 | 19,222 | 18,993 |
| Nugget growing as d2^3, 60 neighbours (d2^2: 18,778; d2^4: 19,418) | 18,993 | 18,692 |
| Same with the r^3 kernel removed (weighted regression only) | 18,692 | 18,793 |
| Calibration weights d2^-2.5 -> d2^-2 (d2^-3: 18,745) | 18,692 | 18,655 |
| Program bits: name reuse, `(a == 0) *` as the diagonal, 33 -> 28 names (checker) | 3,224 | 3,061 |
| Kinks at N = 50, 82, 126, Z = 50, 82, kriging variance (checker; +269 program) | 18,647.8 | 18,317.1 |
| The same kinks with the spread from nearby errors (checker; +269 program) | 18,736.9 | 19,251.0 |

## Can one kernel do both jobs?
Same mean, two error bars (checker):
- r^3 kriging without kinks: 18,647.8 against 18,736.9 from nearby errors. The kriging
  variance saves 89 data bits for 230 program bits: a loss of 141.
- r^3 kriging with kinks: 18,317.1 against 19,251.0. It saves 934 for the same 230.
  The kink columns are often left undetermined by 60 neighbours (rms error 1,769 keV
  against 1,019 without kinks); the kriging variance widens exactly there, which the
  errors of nearby nuclides cannot foresee. Of the 934 bits, 697 are at A = 50 to 149
  and 215 at A >= 150; 271 on magic and magic + 1 lines; 124 at the edge of the table.
- `macro`'s own mean (all nuclides, minimum-norm least squares, rms 748 keV) with the
  variance q = 0.03 + |w|^2 from its own weights w (`model.py`): 18,472.8 against
  18,533.8. It saves 61 data bits for 164 program bits: a loss of 103.

Answer: not in total bits. The kernel's variance is worth its code only when the mean
has terms that the neighbourhood may fail to pin down; on a well-conditioned mean the
error history of nearby nuclides is within 60 to 90 bits and cheaper. Neither works
alone: the kriging variance needs the locally learned amplitude.

`model_onekernel.py` against `macro`, data bits by class (negative: kriging better):
all -217; A < 16 +11 (median error 1,300 against 1,260 keV); A 16 to 49 -25; A 50 to
149 -60; A >= 150 -143 (60 against 70 keV); edge of the table (no (Z, N-1) or (Z-1, N)
neighbour) -4 despite smaller errors (148 against 156 keV), so the bar is a little
worse there; magic or magic + 1 lines -64; N one or two past a magic number -35;
N = Z -17; parity classes ee -62, eo -70, oe -47, oo -37.

## Dead ends
- More neighbours under a constant nugget: 20 beat 40 and 80. The surface is not a
  stationary r^3 process; far points mislead unless their nugget grows with distance.
- White line kernels [same Z] + [same N] + [same A] (the Garvey-Kelson freedom as a
  kernel): +300 to +2,000 data bits at amplitudes 1 to 100.
- Kernel powers d2^1.25 +33, d2^1.4 +28, d2^1.75 +125; d2^2.5 with a quadratic mean
  +918. Isotropic metric +201; stronger anisotropy (-ab) +127. Vague prior 1e3: +311.
- In `model.py`: 0.125 for 0.03 changes 0.2 bits; calibration weights d^-2: +5.
- Not tested: length scales chosen by predictive likelihood, a parity factor in the
  kernel, neighbours' measurement errors on the diagonal, the Z-then-N sweep.

## Best next question
Kriging shape times learned amplitude makes risky mean-function columns safe. Which
columns that failed in round one for lack of an honest variance (mirror partner, more
magic numbers, line indicators) pay once the variance is |w|^2 from the same fit?

## Checker and rules
Nothing exploitable found; nothing outside the rules was used. All three files rest on
ill-conditioned `solve` or `pinv` calls: the rules pin Python and numpy, not the
linear-algebra library underneath, so another build could move a total in its last
digits. Run time is 3 to 6 s per file; one replay took 87 s on an overloaded machine.
