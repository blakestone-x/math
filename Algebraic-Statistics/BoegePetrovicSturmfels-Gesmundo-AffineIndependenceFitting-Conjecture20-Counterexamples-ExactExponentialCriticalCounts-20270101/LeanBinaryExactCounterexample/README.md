# Exact affine Segre distance-fit counterexample: 2×2×2

Formalization of Section 7 of [the manuscript](https://github.com/blakestone-x/math/blob/4889ad2f9fea7460914ccee6c6ee303c8d339d54/Algebraic-Statistics/BoegePetrovicSturmfels-Gesmundo-AffineIndependenceFitting-Conjecture20-Counterexamples-ExactExponentialCriticalCounts-20270101/paper.md), pinned at immutable commit `4889ad2f9fea7460914ccee6c6ee303c8d339d54`, Git blob `8030e5b80c51e9193ce5557a5f1368305e3ff632`, SHA-256 `28ca090a2ff4c7058565dcacaf716ef2eedadddd8717c4448a272357d9d5fc27`.

The literal counterexample addresses Boege–Petrović–Sturmfels (2022) Conjecture 20 in the full-independence affine rank-one model, also discussed in Gesmundo (2023) Problem 13. It is not a theorem about likelihood, projective cone ED degree, or the full count classification in arbitrary formats.

## Exact checked mathematics

- `Core.lean`: every real solution of the three stationary equations with 1/2 < τ < 1 is zero or has all coordinates equal to ±sqrt(sqrt(2τ)−1). Pairwise equation subtraction and a sharp uniform coordinate bound establish the classification without dropping negative factors.
- `Binary.lean`: every signed real binary sum-one factor has a unique affine chart (1+x)/2,(1−x)/2. The actual three-factor product has these factors as marginals and the chart is injective. The literal strictly positive probability data have exactly the manuscript's two entries 43/128, six entries 7/128. The objective is the actual sum of eight squared residuals. The three partial derivatives are computed using Lean's HasDerivAt, and `BPS.exact_critical_points` says for every real x,y,z that their simultaneous vanishing is equivalent to the three listed points. No restriction to positive fitted factors is imposed.
- `Minima.lean`: a compact sublevel contains all competitors of the origin; continuity yields a global minimizer and the derivative equations hold at every minimizer. Both nonzero stationary points have exactly equal distance strictly less than the origin. The actual global minimizers are exactly the two opposite nonzero points; all fitted factors at the three critical points are strictly positive.
- `Local.lean`: each minimum is strict on the corresponding open sign halfspace, excluding the minimizer itself. At the origin the exact distance strictly decreases along the equal-coordinate path and strictly increases along (s,−s,0) for every 0<s≤1/8. Thus the origin is a saddle, not a minimum.
- `Hessian.lean`: the Hessian matrix consists of actual mixed partial derivatives of the squared distance. Its exact common-coordinate form is verified. The Hessian quadratic form at each nonzero point is strictly positive for every nonzero direction. At the origin the constant-vector direction has eigenvalue −1/32 and the sum-zero plane has eigenvalue 25/64, so the origin is nondegenerate with exactly one negative direction.

The arbitrary-format exponential family and open-neighborhood persistence theorem in the manuscript are **not** claimed to be covered by this finite binary witness package.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with built dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script verifies source hashes and Mathlib pin, builds all modules into fresh temporary output, then imports the fresh modules and compares the declaration-axiom reports. No placeholders or nonstandard axioms.
