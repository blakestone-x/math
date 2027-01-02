# Complete exact finite rank-five factor-width ratio-two witness

Parent manuscript https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Linear-Algebra/JohnstonMoeinPlosker-Shitov-RealComplexFactorWidthRanks-SharpFactorTwoExactSaturation-RationalFivePlaneConstruction-20270102/proof.md.

Dependency sibling LeanExactCertificate, exact manifest SHA256 c23ab01655a252dae549c1e2d1aa5b9eccf95062f8aeb4672137b9ae638c0367, supplies original integer X,Y,D and explicit annihilator/row/left-inverse certificates, including actual kernel-checked modular inverse of the 15 by 15 symmetric coefficient matrix.

The literal final theorem exact_sharp_integer_psd_witness proves the full finite witness of source Theorem 1. There is an integer matrix J on Row = Fin 5 × Fin 11, its real and complex casts are the same Gram matrix A, real A is Mathlib PosSemidef and has Mathlib matrix rank five, Row has 55 elements, A has a real 10-column factor of width 44 and no real factor of width 44 with fewer columns, and A has a complex 5-column factor of width 44 and no complex factor with fewer columns. Factor models are actual real transpose and complex conjugate transpose equalities, for arbitrary natural column count, with width proved equal to the cardinality of the finite nonzero support. This proves the exact finite 10/5 sharp ratio, not only a determinant diagnostic.

- width_iff_plane: literal 55-row support bound iff membership in the union of five real/complex two-column spaces, over any characteristic-zero field. Direct three-root quadratic proof.
- coeffSum_injective: exact characteristic-zero independence of the fifteen symmetric coefficient columns, from the verified modular inverse.
- realU_gram, complexU_gram: actual real 10-column and complex unitary square Gram identities.
- group_coeff_unique, at_least_ten: grouping any real plane factor by its chosen plane, the coefficient identity is unique and each of five groups needs at least two columns. No rank heuristic.
- real_factor_lift, real_lift_gram: actual full real factor lifting, using a left inverse and zero Gram sum of squares, and exact identity Gram in latent coordinates.
- real_width_exact, complex_width_exact, exact_sharp_integer_psd_witness: complete literal conclusions.

The prior general upper inequality and source Section 5 arbitrary-rank family, Section 6 minimal saturation ordinary rank and perturbation argument are not claimed formally proved here. Shitov's earlier strict-inequality result is credited by the parent manuscript.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh. Default certificate sibling path overridden by CERT_ROOT; both packages compiled and checked from exact sources, fresh imports, standard axioms only.
