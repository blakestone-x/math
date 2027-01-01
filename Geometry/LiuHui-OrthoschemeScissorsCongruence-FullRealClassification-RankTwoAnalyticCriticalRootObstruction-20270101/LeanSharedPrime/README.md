# Lean: shared odd-prime valuation obstruction (Lemma 5)

Source: Blake Stone, *The only rectangular 3-orthoscheme scissors-congruent to a cube is the equal-step orthoscheme*, §4 Lemma 5 and Corollary 6, immutable [paper](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md).

The proof uses actual Mathlib additive valuations, literal field expressions in (22) and root phase (7), with a=gA,d=gD for positive integers, gcd(A,D)=1 and odd prime p|g, p∤c. For every valuation normalized by `v(n)=padicValNat p n` on nonzero natural integers, `integer_slice_shared_prime_bound` proves p|(D−A), 2A v_p(g)=(D−A)v_p(D−A), and g>D for the actual integer orthoscheme equation (4). The sign-free proof uses explicit cancellation of reciprocal root phases under u→−u, so does not need a 2- or p-adic square-root sign choice. The inequality g>D is proved with exact elementary natural powers (3v≤p^v and 8m<3·3^m), rather than logarithmic estimates. `two_shared_divisors_impossible` is the exact arithmetic contradiction of Corollary 6, under its explicit divisor hypotheses.

This does not prove existence of the normalized valuation on ℂ (an external extension-of-valuation input), the binary cases, or the full rank-one exclusion. The odd-prime result is the literal mathematical local theorem from the source, not a numerical proxy.

Dependencies are immutable manifests: 43 analytic obstruction, 36 Laurent/Kronecker, 22 actual Dehn/integer reduction, 36 OddPlace source SHA256 e318f24362cd69732b050946ee443667317159debaf59652126c06e98a4b73e6. The script verifies each dependency manifest and cleanly compiles them, then all 10 new declarations and a separate import-only axiom replay.

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; optionally LEAN_BASE, LEAN_RANKTWO, LEAN_DEHN, LEAN_ODDPLACE to specify dependency folders if not adjacent defaults.
