# Exact common-hub graph transfer for all uniformities

Source: [Cameron–Berman et al., triple degree threshold, Equations (19) and Section 6](https://github.com/blakestone-x/math/blob/aa6c40ce48a2c137ee6265f64e41d6e8144df8ae/Graph-Theory/CameronBerman-BojikianFirbasGanianHoangSzilagyi-HuntMarathe-IndependentDegreeSpanningTreeTripleThreshold-ExactCountOptimizationParity-20270102/proof.md).

This packet formalizes the actual common-hub graph reduction. The vertex set is S ⊕ Option U, where S indexes sets and none is the hub. The host is the actual SimpleGraph with each set vertex adjacent to the hub and all its listed elements. GoodTree N d is the literal type of spanning subgraphs H≤host with H.IsTree and degree either 1 or d+1 at every constrained set vertex. ExactCover is the type of pairwise disjoint selected sets whose union is the entire universe. fromCover is an explicit bijection between GoodTree and a selected exact cover decorated by one leaf-neighbor choice for each unselected set; its injectivity and surjectivity are proved.

The exact_count theorem, for every positive d and arbitrary finite d-uniform indexed family, is the literal counting identity Nat.card (GoodTree N d)=(d+1)^(|S|−|U|/d) * Nat.card {C : Finset S // ExactCover N C}. This includes empty/no-cover inputs automatically. The degree-three count, degree-four existence and degree-five parity transfer are explicit named corollaries. This is the mathematical reduction, not a formalization of the complexity-class hardness of the source exact-cover problems or graph code execution.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN, run bash build.sh. Exact source manifest, fresh compile and fresh import match 35 standard-axiom reports.
