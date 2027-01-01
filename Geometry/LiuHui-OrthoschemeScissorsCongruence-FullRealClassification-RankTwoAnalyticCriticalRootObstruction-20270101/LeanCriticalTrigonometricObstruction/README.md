# Lean: full analytic nonreal critical trigonometric obstruction

Source: Blake Stone, *The only rectangular 3-orthoscheme scissors-congruent to a cube is the equal-step orthoscheme*, January 1, 2027, §7.1, Lemma 8, equations (35)–(46).
[Immutable manuscript](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md), SHA256 28a4285a4be645f86ad557df84b99568e99cbc31f23c27922401f36a62c84a31.

The theorem `Orthoscheme.no_nonreal_critical_trigonometric_solution` is the literal full Lemma 8: for nonzero real p,q with |p|+|q|>1 and complex A,C,D with nonzero Im D, the exact imaginary-part constraints Im A=-p Im D, Im C=-q Im D, and simultaneous cosine/sine equations in (36) are impossible. All signs and both endpoints t=0,1 are included.

The proof uses actual real sinh/cosh and complex trigonometric functions. `F_v_deriv` identifies the explicit G with the paper's partial derivative with respect to v. `secant` derives (43) by Cauchy's mean value theorem rather than weighted integration and applies to both modes, including t=0. `no_scalar_critical` establishes the contradiction (41) using the strict secant inequality and a direct two-coordinate Cauchy bound. `positive_cosine_critical` takes literal real and imaginary parts, followed by the exact sign, interchange and conjugation reductions.

This package formalizes the key analytic obstruction, not the remaining algebraic unit/Kronecker, p-adic valuation, rational angle classification, Dehn invariant or scissors congruence steps of the full manuscript.

Pinned Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the Mathlib dependencies built. The manifest pins the sources and reproducibility metadata. A clean modular build and separate fresh-import replay must match all 43 source declaration axiom reports, with standard axioms only.
