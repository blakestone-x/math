# Quartic matrix preserver cone: finite quadratic obstruction

Parent: [exact manuscript, Theorem 3](https://github.com/blakestone-x/math/blob/89de70e957023ecab459a0ae9c23306127622b1a/Linear-Algebra/ClarkPaparella-BrannanClarkKepler-ExactQuarticNonnegativeTwoMatrixPreserverCone-AllExtremeRays-FiniteQuadraticConjecture61False-20270102/proof.md).

This package proves the literal nonexistence of a description of the quartic cone of entrywise nonnegativity preservers of ordinary nonnegative real 2-by-2 matrices by any finite Boolean combination of polynomial sign conditions of total degree at most two. It uses the exact ordinary matrix cone from the sibling LeanExactNumerical package (34 reports; manifest SHA256 298ac54b5369c167f14d1289fe45dd886b17297a4f69f2828c18e751d76528fe).

The coefficient convention is p0+p1*x−p2*x²+p3*x³+p4*x⁴, an invertible signed coordinate identification. Theorem `Quartic.no_finite_polynomial_description` quantifies over an arbitrary finite type of actual Mathlib `MvPolynomial (Fin 5) ℝ` and an arbitrary predicate of the joint integer-valued signs. This includes any finite list of quadratic inequalities and arbitrary Boolean combinations. The proof restricts to the explicit two-dimensional affine section, proves tight arc membership and downward infeasibility, proves no nonzero quadratic restricts identically along the arc, avoids all finitely many roots of the resulting univariate polynomials, and uses continuity of each sign locally. `Quartic.arc_frontier` proves actual membership in the topological frontier; `Quartic.no_nonzero_quadratic_boundary_cover` excludes any finite cover of that frontier by zero sets of nonzero quadratic functions on the section. The explicit full quadratic-array representation bridges the actual multivariate polynomial total-degree constraint, including constants and lower-degree polynomials.

Independent direct combined source execution completed exit 0 with 34 dependency plus 19 new axiom reports, all standard axioms only. The modular clean script verifies the exact source manifests, compiles the numerical dependency and boundary module separately, compares source and fresh import axiom reports byte-for-byte, and rejects warning/error or forbidden axiom markers.

Toolchain: Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, with built dependencies.
Run:
```bash
MATHLIB_ROOT=/absolute/pinned/mathlib LEAN_BIN=/absolute/pinned/lean bash build.sh
```
Set NUMERICAL_ROOT to override the default relative sibling path.
