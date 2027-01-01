# Edge-angle archimedean and finite-place rigidity

This package proves the central analytic and arithmetic arguments of section 3.2, Lemmas 2–3, of [the exact parent manuscript](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md).

- `edge_root_phase_conjugate`: literal phase equations (12)–(15) for arbitrary complex conjugate values force real S≥r² and both remaining phase norms one. The proof uses strict monotonicity of x coth x.
- `primitive_positive_place_prime_power` and `positive_sine_valuation_prime_power`: exact cyclotomic evaluation at one and normalized valuation formula, including exclusion of prime two.
- `edge_nonunit_forces_prime_candidate`: the complete normalized-place arithmetic forces prime order N=p and r=(p−1)/(p+1) whenever the remaining phase has nonzero valuation.
- `cube_candidate_impossible`: the p=3 remaining case is excluded for actual positive imaginary acute-angle phases by exact csum values, equality y=z², and rational algebraic integrality.
- `prime_candidate_large_impossible`: the p≥5 case contradicts the conjugate inequality r²≤sin²(π/p).

The package does not yet formalize the extension and assembly of conjugate embeddings, the numberfield integrality bridge, or the literal original real edge-angle geometry. It does not claim the whole one-angle classification or existence of all normalized places.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The six exact dependency source packages are verified and rebuilt. New declarations are checked on separate source modules and fresh imports.
