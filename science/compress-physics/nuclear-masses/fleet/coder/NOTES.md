# coder: the predictive distribution

Best: `model.py` = **22,788.1 bits** (program 2,880 + data 19,908.1), checker-verified.
Start point `models/ldm_online.py` = 31,527.

## The model in one paragraph
Mean: liquid drop refit online by least squares (as in the example), plus neighbour
stencils applied to its residuals: the two Garvey-Kelson relations that are causal in
table order (T, L; averaged when both exist), else the 3-point rectangle, else the
average of the (Z,N-1) and (Z-1,N) residuals, else the bare formula.
Coding: `code(mu, A, c)` is self-contained. For a hashable context `c` it keeps the
running sum of `(A * error)^2` and a count, started from one pseudo-sample of 1e9, so
`s = rms / A`; it returns the two-component mixture `[(4, 0.8 s), (1, 2 s)]`.
Here `c` is the string of stencils that were available. Outcomes are fed back through
`last` at the next call. To reuse it with another mean, call `code(mu, Z + N, context)`.

## Coding refinements (same mean throughout, median error 126.7 keV)
Each row is one checker run; "prog" is the change in program bits (about 5 per node,
5 more per identifier), "data" the change in data bits. Negative is better.

| Refinement | data before | data after | data | prog | data bits saved per program bit | kept |
|---|---|---|---|---|---|---|
| Spread proportional to 1/A (no context) | 25,654 | 21,706 | -3,948 | +21 | 188 | yes |
| Context = which stencils were available (with 1/A) | 21,706 | 19,930 | -1,776 | about +60 | 30 | yes |
| Same context but without 1/A | 25,654 | 22,359 | -3,295 | about +60 | 55 | superseded |
| Two-scale mixture (4, 0.8s), (1, 2s) instead of one Gaussian | 20,117 | 19,930 | -187 | +92 | 2.0 | yes |
| That mixture instead of the example's (0.9, s), (0.1, 5s) | 20,053 | 19,930 | -123 | +20 | 6 | yes |
| Fixed pseudo-sample prior instead of shrinking to the all-context rms | 19,930 | 19,925 | -5 | -60 | free | yes |
| Drop the 12-nuclide warm-up (`if vals:`) | 19,930 | 19,908 | -22 | -40 | free | yes |
| N = Z as an extra context | 19,930 | 19,906 | -24 | +32 | 0.75 | no |
| Three scales (2, s/2), (6, s), (1, 3s) | 19,930 | 19,962 | +32 | +23 | none | no |
| Four scales with an 8s tail | 19,930 | 19,961 | +31 | +83 | none | no |
| Exponent 1.5 on A | 19,930 | 20,080 | +150 | +54 | none | no |

Offline (causal replay of the same residuals, not the checker):

| Idea | data before | after | kept |
|---|---|---|---|
| Recent window (20 to 400) instead of the whole history, with 1/A | 20,054 | 20,009 to 20,060 | no, nothing left to gain |
| Shrink the spread toward the past errors of 3 to 18 neighbours | 20,060 | 20,072 to 20,461 | no |
| Add the neighbours' measurement variances to the spread | 20,948 | 20,961 to 21,025 | no |
| Add 0.1 x (T - L disagreement)^2 to the variance | 20,948 | 20,911 | no, costs about 60 program bits |
| Best fixed mixture in hindsight, any of 8 scales | 20,060 | 19,925 | reached by the 2-scale one |
| Hindsight weights per context | 19,925 | 19,845 | no, online learning eats it |
| Spread as a function of the nuclide's own sigma | no trend in z-scores | | no |

## Mean and program changes
| Change | total before | after | kept |
|---|---|---|---|
| Stencils T, L, rectangle, singles on online liquid-drop residuals | 31,527 | 23,540 | yes |
| Context = availability pattern rather than count | 23,540 | 23,447 | yes |
| Add the 2-step rectangle to the T, L average with equal weights | 23,447 | 23,676 | no |
| Count L twice plus the 2-step rectangle (weights 1:2:1) | 23,540 | 23,564 | no, the string costs more than it saves |
| Drop the single-neighbour tier | 23,152 | 23,903 | no |
| Program golf: `@` for dot, from-import, lists into lstsq, reused names (42 to 30 identifiers, so 5 bits each) | 23,447 | 23,152 | yes |
| Local additive fit g(Z)+h(N)+k(A) in a window, minimum norm | median error 127 | 160 keV | no |

## What failed and why
- Local context beyond "which stencils" is weak. Error size is nearly unpredictable from
  neighbours' past errors, from the target's sigma, from parity or shell distance. Once
  the 1/A trend and the stencil pattern are in, z-scores are flat across all of them.
- Heavy tails are mild after scaling: a 0.8/2.0 two-scale mixture is at the hindsight
  optimum. Wide safety tails (5s, 8s) cost more than the rare outlier they protect.
- Shrinkage toward a global scale is useless here: contexts differ by 30x in scale, so
  a single pseudo-sample plus the mixture's 2s tail is the cheaper start-up.
- Very imprecise measurements need nothing extra: the checker's own sigma term already
  makes them cheap (about 2 bits), and neighbour sigma only matters for about 50 nuclides.
- Averaging stencils with equal weights hurts when a poor one joins a good one.

## Next steps
1. The mean is where the bits are: every 10% off the error is about 350 bits, while the
   whole coding layer is now within about 100 bits of its hindsight floor. Regression on
   the 1,518 nuclides with all stencils gives weights T 0.27, L 0.48, 2-step rectangle
   0.24 and rms 160 -> 141 keV (about -250 bits if the weights can be learned online or
   encoded for less than that; inverse running mean-square weights give nearly these).
2. An online bias per parity class: T+L leaves -33, +52, -40, +23 keV (ee, eo, oe, oo).
3. Light nuclei: the 102 nuclides with A <= 20 cost 1,362 bits (13 each), because their
   sigmas are tiny and stencils fail there. A decoding order or a Wigner/shell-aware
   mean for N close to Z would pay more than any further spread tuning.
