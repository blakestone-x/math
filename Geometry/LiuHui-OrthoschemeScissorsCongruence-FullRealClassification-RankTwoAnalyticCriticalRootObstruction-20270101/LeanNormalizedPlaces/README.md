# Existence of normalized complex places

This companion removes the explicit normalized-place existence premise from the integer rank-one and finite-place rigidity formalizations of the [Liu–Hui orthoscheme manuscript](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md).

The literal theorem `normalized_places_exist : AllNormalizedPlaces` constructs, for every prime p, an additive valuation of the entire complex field with values in WithTop ℝ, whose value on every nonzero natural number n is exactly padicValNat p n.

The proof shows Q_p and its algebraic closure have cardinality continuum, using the lower bound for complete nontrivially normed fields and the upper bound for rational Cauchy sequences. Mathlib's classification of uncountable algebraically closed characteristic-zero fields provides a ring isomorphism from ℂ to PadicAlgCl p. Pull back the additive valuation −log(norm)/log(p) with the value ∞ at zero. This proves the actual prior interface, with no extra axioms.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` (Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2). Exact previous dependencies are rebuilt; all eight new declaration reports are checked against independent fresh imports.
