# Exact determinant size for all sparse scalar trilinear IMM polynomials

Let H be any finite bipartite multigraph with nonempty parts of sizes a,b and no isolated vertices. Give each vertex its own endpoint variable and each edge an independent middle variable. Then over every field the ordinary and geometric border determinantal complexities of

    f_H = Σ_{ij∈E(H)} u_i M_ij v_j

coincide, with exact value:

| Case | Size |
|---|---:|
| max(a,b) ≤ 2 | 3 |
| min(a,b) ≤ 2 and max(a,b) ≥ 3 | max(a,b)+2 |
| a,b ≥ 3, H disconnected, maximum matching size 2 | a+b |
| all remaining cases | a+b+1 |

The exceptional graph is exactly a disjoint union of two stars with centers in opposite parts. Parallel edges are merged by a linear coordinate sum; arbitrary nonzero edge coefficients are absorbed by coordinate scaling. All upper pencils are defined over the original field. For arbitrary connected useful graphs, the size is exactly that of the dense rectangle with the same part sizes.

The new sparse proof uses a proper three-coloring forced by two integer-balanced support indicators, a bilinear generic-rank comparison via vertex covers, and a rational residue obstruction for the connected double-star graph. This is exact unrestricted affine matrix-size complexity, not a regular or read-once determinant restriction. It does not establish a higher-layer IMM theorem or exact size under arbitrary reused labels.

**Predecessors:** [Characteristic-free support packing (#1090)](https://github.com/blakestone-x/math/tree/8b746fb2af41eb3b545340503ad8f3ad544538af/Complexity-Theory/Kelvin-Lempers-Characteristic-Free-Border-Determinantal-Complexity-Weighted-Matching-Cubics-20270101), [rectangular scalar IMM (#1095)](https://github.com/blakestone-x/math/tree/8986c85dcbe07db940a7f8ad4da29e2affb820f6/Complexity-Theory/Kelvin-Lempers-Rectangular-Scalar-Trilinear-IMM-Exact-Border-Determinantal-Complexity-20270101), [shifted path polynomials (#1091)](https://github.com/blakestone-x/math/tree/de7a5c3dcd8e0ddd4d5bcca2e4c709a49c376c0f/Complexity-Theory/Kelvin-Lempers-Shifted-Acyclic-Path-Polynomial-Nonhomogeneous-Exact-Border-Determinantal-Complexity-20270101). Classical sources and recent neighboring literature are credited in the paper. In particular the Sheshadri homomorphism polynomial is distinct from this independent-edge cubic.

**Verification:** two independent nonauthor analytical proof audits passed the entire classification, including disconnected exceptions. The dependency-free JavaScript diagnostic reproduced 2,633 useful graphs, 403,032 proper three-colorings, 21 connected and 21 disconnected matching-two graphs, and 1,056 rank-two center-color cases. These are exact finite diagnostics; the all-graph proof is analytic. Independent external publication and acceptance, priority, and Lean compilation have not been established.

Files: paper.tex (complete analytic proof), checker.js (exact diagnostics), VERIFICATION.md.
