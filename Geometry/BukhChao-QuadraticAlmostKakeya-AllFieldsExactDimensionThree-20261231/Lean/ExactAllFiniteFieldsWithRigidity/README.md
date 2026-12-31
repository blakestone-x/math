# All finite fields: exact minimum and rigidity for quadratic almost-Kakeya maps in dimension three

This standalone Lean proof covers the main exact finite-cardinality theorem and the large-field equality classification in [the parent manuscript](https://github.com/blakestone-x/math/blob/833b395d9ad34de1f9ba8874d4f31a958ac0b484/Geometry/BukhChao-QuadraticAlmostKakeya-AllFieldsExactDimensionThree-20261231/paper.md), Git blob 9cdd4be1ff348d13310cc8178ee74fb4fe900fb2, SHA-256 0203ee639eb28bf251b49a246dd2504f50bffd04ca6437a7a50511d3c2713b2f.

For arbitrary six vector coefficients over F, the literal polynomial expression Q(x,y)=a x²+c xy+b y²+d x+e y+k is evaluated on the finite field's two-dimensional vector space. This is exactly the general degree-at-most-two coordinate polynomial class; no triangular assumption appears. The image is literally the finite image of (s,x)↦(s,sx+Q(x)). For q odd the sharp size is q((q+1)/2)^2; for q even the sharp size is q²(q+2)/4. The even theorem states the equivalent integer-multiplied inequality and equality. Small fields q=2,3,4 are covered.

The source motivates Bukh–Chao's second-order gap (Discrete Analysis 2021:26, arXiv:2108.00074v2). It is the exact quadratic class that is formalized, not the unrestricted almost-Kakeya problem.

* Count and Det prove the actual image/collision Cauchy inequality, exact reindexing by slope, base point and nonzero difference, determinant collision criterion, and affine equation count.
* Polar proves the characteristic-two cross-term case and sharp collision estimate.
* Effective and Basis give a simplified effective-direction dichotomy: one line bounds collisions; two independent effective directions yield explicit diagonalization. No polynomial root-count theorem is needed for this version.
* Pure proves the pure-square collision count using exact normalization to projective directions (Option F), injection of non-effective good vectors and line bound for effective ones.
* Diagonal and DiagonalBounds prove the exact cardinality-preserving basis change, exact univariate quadratic/linear fibre counts, diagonal product formula and the sharp diagonal lower bounds.
* Final proves the full theorem for all finite fields, with literal attained square and shifted-square witnesses, including the small fields.
* Rigidity proves the original paper's exact classification: odd q≥5 equality iff the polynomial has a common diagonalizing basis with both quadratic coefficients nonzero; characteristic two q≥8 additionally requires the two linear coefficients to be distinct. Both directions are proved.

Strongest statements: `all_fields_exact`, `odd_equality_iff`, `even_equality_iff`. The 11 Kakeya modules are byte-identical dependencies from the [earlier complete triangular proof](https://github.com/blakestone-x/math/tree/6a8386d248d362d92836bcf967db3d11bb7f604c/Geometry/BukhChao-TriangularAlmostKakeya-ExactEven-and-OddSecondOrder-20261231/Lean/ExactOddDimensionThree), used here for the univariate image sizes and diagonal product identity. No general high-degree polynomial, unrestricted almost-Kakeya, small-field equality classification or asymptotic claim is made.

## Reproduction
Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with imported modules built:
```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The script checks source hashes, rebuilds all sources cleanly, separately fresh-imports and compares reports, and enforces the standard-only axiom whitelist.
