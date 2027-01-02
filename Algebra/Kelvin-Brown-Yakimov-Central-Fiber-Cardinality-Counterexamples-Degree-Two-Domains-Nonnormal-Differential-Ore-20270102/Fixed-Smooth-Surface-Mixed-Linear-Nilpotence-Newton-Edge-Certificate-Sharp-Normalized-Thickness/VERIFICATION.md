# Verification record

January 2, 2027. This is an internal mathematical audit record, not external peer review.

## Proof and scope

The exact frozen 19,528-byte proof note was independently audited by two reviewers and the coordinating root, all PASS. The reviewers checked:
- finite mixed normalization and the linear Noether normalization from the actual cone;
- regular parameter sequence and free residue basis, degreewise Nakayama, characteristic polynomial coefficients, and faithful determinant annihilation;
- distinction between individual exponent valid in every characteristic and ideal exponent using polarization only in characteristic zero or (p>R);
- actual monomial classes, grading homogeneity over arbitrary fields, Minkowski faces, minima, correct left/right coordinate lengths, partial jump labels, bounded actual endpoint-copy counts, residue collision and strict divisibility;
- exact sharp family at (Nmid r), including normalized thickness, actual generator defect, and strict distinction from prior hypersurface classification.

The standalone typeset proof reproduces these arguments, without widening the scope. The final source was compiled twice with a local pdfTeX/e-TeX format. Seven pages were rendered and visually inspected. No overfull, underfull, undefined reference or fatal warnings remained.

## Exact integer diagnostic

`node check.js` performs bounded finite tests as an independent diagnostic, not a proof. It constructs antichains, convex lower chains, integer Minkowski frontiers, primitive positive edge normals, and exact support-face endpoint records. It tests the constructive residue certificate by recomputing the actual monomial frontiers, both for the selected strict-divisor subproduct and the entire product.

| Check | Count |
|---|---:|
| Exhaustive single monomial ideals (axis exponents ≤6) | 923 |
| Surviving nil classes in single-ideal enumeration | 5,920 |
| Deterministic mixed families (two or three ideals) | 300 |
| Surviving nil classes in mixed families | 47,968 |
| Mixed systems sharing a slope | 111 |
| Mixed systems with an ideal having multiple compact edges | 256 |
| Systems with nonempty enumerated nil classes | 961 |
| Constructed product certificates | 9,968 |
| Selected subproduct factors | 32,567 |
| Prescribed (N>1) sharp parameter cases | 120 |
| Exact sharp-family power-survival checks | 1,980 |

All finite assertions passed; a separate Node replay matched check.json byte-for-byte. The source is dependency-free and uses only exact integer arithmetic at the bounded sizes stated. The finite class counts include multidegrees, not distinct algebra generators.

## Prior art and scope

Repository current main checked at [c09a741](https://github.com/blakestone-x/math/commit/c09a741162fd888ebf1baea228fc600808289fe8); the predecessor bounds at [409cc986](https://github.com/blakestone-x/math/commit/409cc9867ea5a8d697367f8eea0d88d2d8bca5af) and [78ac5fd](https://github.com/blakestone-x/math/commit/78ac5fd53afbbf18df9be66eed2418fa712eda46) are credited. Searches of repository commits and README for nilpotence, Newton edges and normalization defect found these predecessor packages and adjacent work, not the present linear mixed bounds.

Rolling October 4–January 2 and older literature screening used fiber-cone nilpotence, monomial Newton polygon, mixed fiber cone, reduction number and characteristic polynomial terms. Closest primary sources:
- [Verma (1990), Joint reductions of complete ideals](https://doi.org/10.1017/S0027763000003044)
- [Swanson, Rees valuations](https://www.math.purdue.edu/~iswanso/reesvals.pdf)
- [Shah (1991), Cohen–Macaulayness of the fiber cone](https://www.sciencedirect.com/science/article/pii/0021869391902579)
- [Herzog–Zhu (2019), monomial fiber cones](https://arxiv.org/abs/1904.04988), Thm 2.2
- [Herzog–Qureshi–Saem (2017/2019), two-variable monomial cones](https://arxiv.org/abs/1711.08775)

The free-residue degree-one framework, determinant mechanism, and three-generator hypersurface presentations are classical or known. The claimed contribution is the new linear mixed contraction estimate, fractional endpoint-label full monomial ideal-power estimate, and exact sharp normalized-thickness comparison. No matching exact bound was identified in the searches. External priority and peer acceptance remain provisional.

Final mathematical source fidelity: two independent reviewers separately compared exact 23,089-byte source SHA-256 5a4726d06b801fafe75007d725f4ca573bd320a07caaec35fd37e389167d1379 to frozen 19,528-byte proof; both PASS. Lead reran checker (exact byte match) and inspected all seven PDF pages. No mathematical source edits. External review/priority remain provisional.
