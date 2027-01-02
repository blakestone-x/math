# Exact Fischer polynomial norm and real Gram q-permanent endpoint identity

Parent: [Bapat–Lal real symmetric monotonicity counterexamples, rank-three spherical ordered wedge](https://github.com/blakestone-x/math/tree/6df1595d230b648f5bf5ace8eab330c7af7bdbe6/Linear-Algebra/BapatLal-Kitamura-DaFonsecaGoyal-RealQPermanentMonotonicity-FullNegative-RankThreeSphericalOrderedWedge-20270102).

This companion proves the full finite algebraic identity in manuscript §2, Eq. (4), in arbitrary finite real vector dimension and arbitrary finite row size. The polynomial is literally `MvPolynomial`, with product of linear forms; the wedge polynomials are the actual complementary linear products multiplied by wedge coefficients and summed over ordered row pairs. The Fischer square is the actual finite support sum of factorial multi-index times coefficient squared (not an assumed pairing). The derivative is the actual derivative of the q-permanent at 1.

* FiberCount: exact matching equivalence via per-coordinate fiber equivalences, and cardinality equal to the product of factorial multiplicities, or zero when coordinate counts do not match.
* Coefficient: arbitrary product families' cross-permanent equals the factorial weighted sum of coefficients, by explicit finite expansion grouped by exponent counts. Includes the homogeneous degree property.
* Complement: actual bijection of permutations fixing two designated images with equivalences of complementary row sets; regroup the Gram wedge sum into complementary permanents.
* WedgeNorm: actual factorial norm identities and the endpoint equality.
* ActualPolynomial: actual `MvPolynomial` coefficient agreement, support bounds for product and wedge polynomials, and equality of the bounded exponent-code square with the untruncated polynomial support Fischer square. The final theorem is `BapatFischer.full_endpoint_support_fischer_identity`.

This is not a formalization of the full rank-three negative monotonicity construction: the later probability law, potential selection and Laplace concentration are separate analytic arguments. The separate deterministic Gini proof and ordered wedge contraction are in other packages.

Build: pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; run bash build.sh. It uses the exact sibling LeanExactFiniteEndpointContraction (or set BAPAT_WEDGE to its checkout), manifest SHA-256 fd31cadc3ce819174e3d1eaefdcbc107a7e2b1dad7a41073e4118bc0dd7b0df2, checks 39 baseline and 64 new source reports, and compares independent fresh imports.
