# macro: the smooth global formula

Best: `model.py`, **20,408.8 bits** = 1,875 program + 18,533.8 data (median error 94 keV).
Exploratory drivers are in `dev/` (unpolished; they write `model_TAG.py` here).

Main finding. A globally fitted smooth formula stalls near 29,700 bits. The same
formula *refitted around every target*, by least squares with weights that fall off as a
power of the distance in the (Z, N) plane, reaches 20,400 with no stored coefficient.
Once the fit is local, the classic smooth terms stop paying: only the parity terms, the
Wigner term and kinks at magic numbers earn their program bits.

## Ideas tried (total bits; table order; every number is from `checker/check.py`)

| # | Idea | Before | After | Verdict |
|---|---|---|---|---|
| 1 | Compact rewrite of `ldm_online` (rows cached, `known.values()` as target, spread from last 200 in-sample residuals, no warm-up branch) | 31,527 | 30,819 | kept |
| 2 | Spread window 200 -> 40 residuals | 30,819 | 30,660 | kept (`model_global6.py`) |
| 3 | Global fit, 12 terms: + surface asymmetry, Coulomb exchange, curvature, Wigner, pairing split into Z-parity, N-parity, odd-odd | 30,660 | 29,672 | kept (`model_global12.py`) |
| 4 | Kernel-weighted refit, 6 terms, rows scaled by distance^-1 | 30,660 | 26,868 | kept |
| 5 | Same, rows scaled by distance^-2 (Gaussian exp(-d2/8): 22,659) | 26,868 | 23,148 | kept |
| 6 | Online z-score recalibration of the spread (12 terms, rows distance^-3) | 25,462 | 22,229 | superseded by 13 |
| 7 | 6 -> 12 terms at that setting (nearly all from the pairing split, see below) | 23,985 | 22,229 | kept |
| 8 | Down-weight rows by measurement error, 1/(sigma + 10, 50, 200 keV) | 22,245 | 22,592 / 22,300 / 22,256 | dropped |
| 9 | Pairing terms without the A^-1/2 factor | 22,245 | 22,137 | kept |
| 10 | Plain quadratic in Z, N instead of surface/Coulomb/asymmetry (+ Wigner + parity) | 22,245 | 21,898 | kept |
| 11 | Indicator columns for the lines through the target (same Z, N, A; 3 or 6 lines) | 22,096 | 23,540 / 25,172 | dropped |
| 12 | z-score window 30 -> 15 | 21,940 | 21,798 | superseded by 13 |
| 13 | Spread = kernel-weighted rms of the genuine online errors on nearby nuclides (weights distance^-5) | 21,898 | 20,697 | kept |
| 14 | Mixture reshaping (narrow cores, longer tails, 3 to 6 components; 10 variants) | 20,697 | 20,716 to 21,334 | dropped |
| 15 | Parity-layered decoding orders (even-even first, etc.) | 20,697 | 22,134 to 22,214 | dropped |
| 16 | Code compaction (no alias, no `A`, `(X - x).T[:2]`, default `rcond`) | 20,697 | 20,654 | kept |
| 17 | Anisotropic kernel, d2 = a^2 + b^2 - ab/2 with a = dZ, b = dN | 20,654 | 20,546 | kept (`model_local_nokinks.py`) |
| 18 | Kinks abs(N - 50, 82, 126), abs(Z - 50, 82) as comprehensions (adding 20, 28: worse) | 20,546 | 20,491 | kept |
| 19 | Remove the fixed broad floor component (0.01, 3e4) | 20,491 | 20,714 | dropped |
| 20 | Rows distance^-3 instead of ^-3.5; tail 4s -> 3s | 20,491 | 20,437 | kept |
| 21 | `rcond` = 1e-12, 1e-9, 1e-7 | 20,437 | 20,457 / 20,484 / 20,531 | dropped |
| 22 | Floor weight 0.01 -> 0.003; kernel softening d2 + 0.5 | 20,437 | 20,409 | kept |

## Which terms pay (leave-one-out inside the local fit of row 8, data 19,799 bits)

Data bits lost when the term is removed, against the 50 to 115 program bits it costs:
surface +23, Coulomb -21, asymmetry +33, surface asymmetry +31, Coulomb exchange +27,
curvature +28, **Wigner +155** (+295 in the 9-term set), **Z-parity +7,062**,
**N-parity +7,345**, **odd-odd +1,797**. In the *global* fit the picture is the opposite:
the six extra columns of row 3 buy 1,439 data bits for 451 program bits.
Literal coefficients never beat online refitting here: a literal costs about 25 bits and
cannot follow the local trend; learning 14 coefficients online costs nothing in program.

## What failed and why

- Measurement-error weighting: the kernel uses few rows; discounting any loses more.
- Line indicators (the additive f(Z) + g(N) + h(A) freedom of Garvey-Kelson): too many
  free columns for the handful of rows that carry weight; variance rises.
- Parity-layered order: the first layer extrapolates over distance 2; never recovered.
- Mixture shapes: the spread of row 13 is already close to the best a single-scale
  Gaussian can do. In the row-18 model, scoring each nuclide at its own error scale gives
  16,204 bits; a Gaussian that knew every scale exactly would pay 0.92 bits more per
  nuclide, about 18,540; the model paid 18,633. Further gains must come from the mean.

## Checker and rules

- `ndarray.sum()` fails with "import not allowed: numpy._core._methods" (numpy 2.5.3):
  numpy imports a helper lazily through the sandboxed `__import__`. Builtin `sum(u)` and
  `u @ u` work. A rule-abiding model can therefore fail depending on the numpy version.
- `model.py` relies on the default `rcond` of `lstsq`, which changed between numpy 1.x
  and 2.x, so the score is tied to the installed version (the keyword costs 17 bits).
- Nothing exploitable found. Docstrings are free but unreachable. `sigma` is free side
  information and correlates with how exotic a nuclide is; I found no profitable use.

## Most promising next steps

1. Two-stage mean: global 12-term fit first, then the kernel fit on its residuals. The
   local basis extrapolates badly through kinks: in the row-18 model Z=80 N=127 misses by
   25.6 MeV, Z=52 N=52 by 9.7 MeV, Z=48 N=83 by 8.1 MeV. Final rms error is 750 keV
   against a median of 94 keV. Not tested.
2. A decoding order that turns extrapolation into interpolation (outward from the valley
   of stability, or by increasing sigma). Not tested beyond the parity layers.
3. Light nuclei: A < 16 costs 943 bits for 65 nuclides (14.5 each, against 6.7 above
   A = 50; row-18 model). Candidates: a mirror-nucleus feature (M(Z,N) from M(N,Z) plus
   a Coulomb shift learned online) and a wider tail below A of about 16. Not tested.
