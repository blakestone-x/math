# Exact dimension-five derivative and comparator residual

Source manuscript: [Frank–Loss/Seo dimension-five extension](https://github.com/blakestone-x/math/tree/7672de2dbd5dd168aacd587543cac905da3ea338), proof blob 6f02f5b7286d186540b0141fd407cd0945f0a91b, exact checker blob 5216fd261da4ca96cbfa0268ea0f733791ad0264.

Actual scalar derivative in the a coordinate is defined as da5 f x = deriv f x / deriv a5 x. The w derivative is calculated using literal HasDerivAt proofs, including local equality of the differentiated functions. The exact second derivative numerator and denominator map to the certified concavity polynomial, and concavity5_strict proves da5 (da5 w5) x < 0 for all 0<x≤1. The source comparator L5 and residual5 are literal rational expressions; the derivative of L5 is computed via actual HasDerivAt. The exact residual identity is its affine interpolation from the two certified endpoint polynomials; residual5_positive holds throughout 0<x<1 and the whole omega interval [181/100,1811/1000]. The endpoint x=1 is not included in the comparator's positive denominator.

These are exact scalar calculus/sign statements, not integration/comparison of the source ODE, analytic divergence identity, or the full sharp Dirac inequality.

Dependencies: sibling LeanFiveBernstein manifest 10b0285c8e71d28984a1c59acdb50b0a281ceb0d929e2607f06b4eb70337ff27; sibling LeanFiveQuadraticSigns manifest 3a75cbad07b6cd18237b90dc93c0e949c16bdb993777d7aa7f784b673a5a5515. Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT, LEAN_BIN, optionally BASE_ROOT and SIGN_ROOT, then bash build.sh.
