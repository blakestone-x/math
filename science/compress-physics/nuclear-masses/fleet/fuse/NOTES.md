# fuse: one model from the two leaders
Best: `model.py`, **20,197.3 bits** = 1,888 program + 18,309.3 data (rules v2; median
error 87 keV, rms 795 keV). Start points: `macro` 21,032.8 (2,499 + 18,533.8) and `local`
21,216.7 (2,972 + 18,244.7). Every number below is a `checker/check.py` run.

Main finding. The fusion that was asked for does not pay. Stencils on the residuals of
the local fit, or the local fit as one more estimator among the stencils, need both
programs (4,300 to 4,900 bits) and do not even lower the data bits. The best single
model is the local fit alone, written more cheaply and with a retuned kernel.

## 1. Fusion (both kept as files, both dead ends)

| Variant | Program | Data | Total | Median error |
|---|---|---|---|---|
| `local` alone | 2,972 | 18,244.7 | 21,216.7 | 77 keV |
| `model_fit_as_estimator.py`: local fit as estimator in the 1/MSE^2 average | 4,346 | 18,335.4 | 22,681.4 | 76 keV |
| `model_stencils_on_fit.py`: all stencils on residuals of the local fit | 4,869 | 18,643.1 | 23,512.1 | 80 keV |

Likely reason: the stencils cancel any local quadratic and any function of Z, N or A
alone, which is nearly all the local fit contains, so its residuals carry no new signal
for them; and the fit's rare large misses enter the average while the stencil spread has
no floor component (Z=52 N=52 costs 257 bits in `model_stencils_on_fit.py`). Above 32
identifiers every use costs 6 bits instead of 5 (179 bits in that file).

## 2. What bought bits (base: `macro`; program and data separately)

| Step | Program | Data | Total |
|---|---|---|---|
| start (`macro`) | 2,499 | 18,533.8 | 21,032.8 |
| from-imports (no `numpy`, `linalg` spellings), one-letter arguments, `Z*N%2`, `P[1:]` for the length test, targets by comprehension | -310 | 0 | 20,722.8 |
| kinks as one comprehension over (Z, N) x (50, 82, 126); the new \|Z-126\| column supplies an intercept | -72 | -37.3 | 20,613.5 |
| spread from the squares of the fit's own row weights, no second kernel | -57 | +56.6 | 20,613.1 |
| numpy `abs` as the array constructor, `global` and `+=` for `append`, weighted targets computed once, distance inlined | -131 | 0 | 20,482.1 |
| kernel softening 0.5 -> 1 | -5 | -9.5 | 20,467.6 |
| cusp column \|N-Z\| without the 1/A | -40 | +28.5 | 20,456.1 |
| kernel (d2 + 1)^-1.5 -> (d2 + 5)^-2.2 (row weights; d2 = dZ^2 + dN^2 - dZ dN/2) | +4 | -262.8 | 20,197.3 |

Kernel grid (exponent, softening), total bits: (1.7, 1) 20,358.9; (1.7, 2) 20,318.0;
(2, 3) 20,218.5; (2, 4) 20,204.5; (2.2, 5) 20,197.3; (2.5, 7) 20,216.8; (2, 6) 20,283.3;
(3, 12) 20,283.3; (4, 16) 20,249.5. Sharper and softer together win.

## 3. Dead ends (change against the base of the moment: data / program)
- Sweep by Z then N through `order()`: `macro` +69.1 / +242; `local` +76.7 / +308.
- Cubic columns Z^2 N, Z N^2: +261 / +100. Indicator N = Z: +31 / +30. Odd-odd N = Z
  column: -56 / +71. Kink at 28: -6.5 to -23 / +17 (net -6 to +10, noise).
- Leverage-scaled spread, sqrt(1 + sum of squared fit weights): -18 / +200. Same-parity
  rows favoured in the kernel distance: +90 / +82. Spread weights u^3 or u^1.5 instead of
  u^2: +68, +9 / +84, +95.
- Mixtures: s/2 core with three scales +267; tail 4s +29 to +32; (.8, s), (.2, 2s) +30.
- Anisotropy dZ dN instead of dZ dN/2: +127 to +139 / -21; dZ dN/3: +9.
- Kernel softening growing with A (A/40, A/25, 2 + A/50, sqrt(A)/2): +16 to +104 / +44 to +67.
- Cusp column \|N-Z\| with 1/A at the final kernel: +648 (old kernel: -28); tune both together.
- Same span rewritten around the target (differences to the target, dZ^2, dN^2, dZ dN,
  intercept): +277 data, rms 1,724 keV. An explicit `rcond` of 1e-13 to 1e-11 changes
  nothing, so the cut-off is not the reason. Likely reason: when the target is the first
  nuclide past a kink its row is outside the row space, and the minimum-norm solution in
  the raw column scaling acts as a prior on the kink strength. That prior is worth about
  280 bits and is an accident of the parametrisation.

## 4. Where the bits are now (final model)
A < 16: 65 nuclides, 940 bits (14.5 each); A 16-39: 183, 1,909 (10.4); A 40-99: 593,
5,140 (8.7); A >= 100: 1,708, 10,320 (6.0). The 25 costliest nuclides all have A < 40
and uncertainties of at most 0.05 keV (4He: 32.7 bits); 99 nuclides above 15 bits cost 1,855.

## 5. Best next question
Is the minimum-norm accident of section 3 the best available prior? Replace it by an
explicit penalty on the kink, parity and cusp coefficients in the target-centred form
(extra rows in the least-squares system, one tuned constant) and see whether the 280
bits grow. Second: the stencil average is still 65 data bits ahead of the fit, at 1,084
more program bits; a version of it under 1,950 program bits would lead.

## 6. Checker and rules
- `from numpy.linalg import lstsq` is charged for `lstsq` only: the module name of a
  from-import is neither a use nor a spelling. It follows the rule text and carries at
  most log2(3) bits, but saves about 100 bits; the rules should say whether it is meant.
- The spelling charge makes numpy's `abs` (spelling shared with the builtin) a cheaper
  array constructor than `array` (40 bits). Legal but obscure.
- The score depends on the minimum-norm solution `lstsq` returns for rank-deficient
  systems, hence on the pinned numpy and its LAPACK. Two hash seeds give identical
  totals. No hole found or used.
