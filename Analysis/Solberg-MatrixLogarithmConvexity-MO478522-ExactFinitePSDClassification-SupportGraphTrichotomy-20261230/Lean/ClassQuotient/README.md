# Canonical row quotient for the symmetric matrix logarithm Hessian

The 21 additional Lean declarations prove the full finite symmetric classification, with repeated rows and singular matrices allowed. The theorem `exact_simplex_class_hessian` identifies the positive-simplex tangent-Hessian condition with the invertible reduced matrix's column PSD tests. The canonical quotient is the finite set of actual distinct rows; the class-sum lift and strict quadratic behavior are verified. Together with the [base matrix Hessian module](../MatrixHessian/README.md), this gives 73 checked declarations.

The analytic differentiation identifying this quadratic form as the Hessian of the logarithmic functional and the nonsymmetric matrix classification remain in the prose papers.

[Proof](SolbergQuotient.lean) · [Independent import check](CheckQuotient.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` from this folder with Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. The builder verifies the exact base source hash, recompiles it, and checks the 21 source/import axiom reports. Base module location can be overridden with `BASE_DIR`. All reports match with only standard axioms.
