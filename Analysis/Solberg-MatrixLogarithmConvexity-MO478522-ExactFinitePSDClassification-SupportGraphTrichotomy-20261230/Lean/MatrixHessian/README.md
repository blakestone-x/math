# Finite symmetric matrix logarithm Hessian in Lean

This 52-declaration module proves the exact finite Hessian criterion for real symmetric nonnegative positive-diagonal matrices with distinct rows, including the necessary invertibility. It establishes the singular kernel class-sum characterization, simplex tangent equivalence, strict Hessian on the positive orthant for the invertible criterion, support transitivity, and an explicit rational positive-definite (3×3) counterexample.

The identification of the analytic second derivative with the displayed Hessian, complete quotient-class reduction and the broader nonsymmetric theorem remain separate arguments in the papers.

[Lean proof](SolbergMatrix.lean) · [Independent import check](CheckSolberg.lean)

Run `MATHLIB_ROOT=/path/to/mathlib bash build.sh` with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The source and import reports must match with only standard Lean axioms.
