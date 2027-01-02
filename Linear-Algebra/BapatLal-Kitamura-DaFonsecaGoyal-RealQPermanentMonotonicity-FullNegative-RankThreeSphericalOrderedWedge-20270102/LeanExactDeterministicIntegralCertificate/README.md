# Exact deterministic Gini integral certificate for real rank-three q-permanent counterexamples

Parent: [Bapat–Lal real symmetric q-permanent monotonicity counterexample, rank-three spherical ordered-wedge construction](https://github.com/blakestone-x/math/tree/6df1595d230b648f5bf5ace8eab330c7af7bdbe6/Linear-Algebra/BapatLal-Kitamura-DaFonsecaGoyal-RealQPermanentMonotonicity-FullNegative-RankThreeSphericalOrderedWedge-20270102).

* `Cert.lean`: exact 100 grid points and four integer sqrt floors at each point, with exact total S=120847802175966 and the strict integer comparison in the proof. The square roots and arithmetic are kernel-checked using ordinary norm_num.
* `Integral.lean`: the actual continuous real upper envelope `pbar` is nonnegative and decreasing on the positive half-line; each grid point is bounded by its certified integer floor expression. The proof bounds the actual interval integral on [0,5] by the left Riemann sum and the actual improper tail integral of (1/(2x²))² is exactly 1/1500. The complete squared-envelope integral is strictly below 379/1000 under the displayed pointwise bounds.
* `Means.lean`: actual pi and sqrt(2) inequalities establish all four rational bin-mean upper bounds, the moment lower bound, monotonicity in the mean parameter, and the full-mean tail bound. `deterministic_gini_certificate` gives the exact strict 1/sqrt(2) lower margin for 2sqrt(2)/pi minus half the squared-tail integral, under the explicitly stated nonnegativity, integrability and bin/whole-mean tail bounds.

This is the complete deterministic numerical and integral certificate used in manuscript Lemma 2. The stochastic spherical distribution identities (9)–(13) and probabilistic Jensen passage producing the indicated pointwise envelope bounds are not independently formalized by this package. It is not a full formal proof of the real q-permanent counterexample theorem.

Build: Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; run bash build.sh to check the exact source manifest and reproduce 45 source and 45 matching fresh-import reports using only standard axioms.
