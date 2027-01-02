# Exact rank-three Fischer polynomial norm via a complex-sphere chart

Parent: [Bapat–Lal real symmetric monotonicity counterexamples](https://github.com/blakestone-x/math/tree/6df1595d230b648f5bf5ace8eab330c7af7bdbe6/Linear-Algebra/BapatLal-Kitamura-DaFonsecaGoyal-RealQPermanentMonotonicity-FullNegative-RankThreeSphericalOrderedWedge-20270102).

This companion proves the exact rank-three norm-to-sphere integral identity underlying §3, Eq. (5), using the explicit stick-breaking chart instead of Gaussian polar independence. The chart is
`z_i = sqrt(t_i) exp(2πi θ_i)`, with masses `t=(u,(1-u)v,(1-u)(1-v))`, independent normalized Haar circle phases, and actual iterated radial integration over `u,v∈[0,1]` with density `2(1-u)`. It verifies the chart has Euclidean norm 1. No identification with rotation-invariant sphere measure and no full-support or analytic Laplace assertion is made by this package alone.

* BetaNat: exact complex beta integral (integer exponents) using Mathlib's Gamma theorem.
* Phase: exact normalized additive circle Haar Fourier moments and pair orthogonality.
* Radial: exact chart mass nonnegativity/normalization and its actual two-variable radial moments, equal to `2 a! b! c!/(a+b+c+2)!`.
* PhasePi: actual three-phase product Haar law, product monomial orthogonality.
* Energy: finite polynomial phase diagonalization, chart norm identity and actual monomial evaluation.
* Chart: literal `MvPolynomial (Fin 3) ℝ`, actual complex evaluation and conjugate square, integrability/finite interchange, exact `chartIntegral_formula` for every real-coefficient polynomial and `chartIntegral_homogeneous` saying the chart integral is `2/(d+2)!` times the factorial weighted polynomial coefficient square for every degree-d polynomial (with homogeneous support hypothesis).

The final formula is actual untruncated polynomial support and matches the rank-three factor in Eq. (5); no surrogate finite quadrature and no assumed sphere moment. The remaining probabilistic identification, full-support and potential/concentration steps of the negative monotonicity paper are separate.

Build pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; run bash build.sh for six fresh modules and 28 source reports compared to matching fresh-import reports.
