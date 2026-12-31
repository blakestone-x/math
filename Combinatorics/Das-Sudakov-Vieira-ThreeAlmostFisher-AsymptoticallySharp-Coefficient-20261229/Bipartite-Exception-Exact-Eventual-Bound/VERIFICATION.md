# Verification and scope

Two independent nonauthor mathematical reviewers gave full analytical PASS on December 31, 2026, including the final stronger n≥232 threshold, rather than only the earlier n≥945 checkpoint. They independently checked:
- kernel and affine-dimension argument for positive semidefinite binary blocks;
- minimal counterexample, triangle removal, Bessel inequality and equality, local common-neighbor graph classification, and binary cube contradiction;
- full SVD rank identity for a rectangular bipartite block, including singular values greater than one, and sparse defect-column support;
- the common-core reduction excluding all zero diagonal entries for the hypothetical extremal family;
- radius-three local closure, including degree-one and degree-two cases, and the explicit 21×22=462 threshold;
- classical matching Hadamard equality only on orders where the construction exists.

The proof is analytic. No computational or Lean certificate is claimed. No external review or accepted publication is claimed.

## Source and prior
Direct [Das–Sudakov–Vieira, arXiv:1408.3496v2](https://arxiv.org/pdf/1408.3496v2), Section 6, lines 2461–2473, asks the unrestricted eventual three-exception (2n-2) question. Definition, incidence-matrix framework, Theorem 1.4 for disjoint families (lines 124–133), the common-core deletion principle in the two-exception case (lines 1529–1543), and classical normalized Hadamard equality (lines 488–492) are credited. The earlier [unrestricted (2n+2) and sharp leading coefficient](https://github.com/blakestone-x/math/tree/8637b5187a24d9b34b8b9bd32d30bb1c463bbdd6/Combinatorics/Das-Sudakov-Vieira-ThreeAlmostFisher-AsymptoticallySharp-Coefficient-20261229) is also credited, but the present bipartite result uses SVD for the half-order rank bound and does not require the earlier block analysis. Finite rolling 90-day and older searches for the bipartite three-almost Fisher bound, exact problem and related PSD rank did not locate an exact prior theorem; absolute precedence remains unestablished. Exact current canonical tree checked at the stated immutable commit. 

This manuscript proves a necessary upper bound on the stated bipartite class; not the full historical three-exception question, not the best finite threshold, nor attainment at all orders. The padded equality examples of the source are not asserted to have bipartite exception graphs.

Integration root: direct primary and current/older overlap checks refreshed 31 December 2026; standalone manuscript compiled twice and all rendered pages inspected. No external peer-review assertion.
