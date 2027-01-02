# Literal dimension-five rational quadratic sign inequalities

Source manuscript: [Frank–Loss/Seo dimension-five extension](https://github.com/blakestone-x/math/tree/7672de2dbd5dd168aacd587543cac905da3ea338), proof blob 6f02f5b7286d186540b0141fd407cd0945f0a91b and exact checker blob 5216fd261da4ca96cbfa0268ea0f733791ad0264.

The exact source rational variables a,m,z,g,w,r,sqrt(r) and coefficients C,D²,E for E0 and F are defined. The eight exact rational numerator/denominator identities in the Python checker are checked by field arithmetic and ring normalization, linking the rational expressions themselves to the verified Bernstein residual tables. The factored denominator (x+1)q is equivalently 1+x^5. The two positive quadratic coefficient and determinant assertions yield the literal scalar quadratic signs for every real argument y, on 0<x≤1, 0≤u≤1. The F quadratic is strictly positive whenever u>0 (equivalently r>0 by sr5_sq and m positivity), including x=1. The general quadratic determinant proof is independent of the application.

The univariate concavity and comparator derivative identities, differential divergence machinery, Clifford spinors, and full Dirac–Sobolev minimizer theorem are not included in this companion.

Dependency sibling `LeanFiveBernstein`, expected manifest SHA256 10b0285c8e71d28984a1c59acdb50b0a281ceb0d929e2607f06b4eb70337ff27. Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean BASE_ROOT=/path/to/LeanFiveBernstein bash build.sh` (BASE_ROOT optional with sibling layout).
