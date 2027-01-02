# Deterministic exponential unrooted mate-class lower bound

Companion to `LeanExplicitExponentialFamily` and the [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

`mate_unrooted_class_count_lower` proves an exact finite lower bound on the number C of underlying unrooted graph isomorphism classes among the 2^n explicit rooted mate family, for M>0:
[
 2^n le C (n+1)(1+|V(P_M)|).
]
Here C is literally the cardinality of the quotient of the finite binary-string parameter domain by existence of an adjacency-preserving vertex equivalence, forgetting the root. The actual family graph order is (n+1)(1+|V(P_M)|). The generic counting theorem proves every unrooted fibre has at most that order: choose a representative and one graph isomorphism from each family member to it. Distinct rooted types must map their roots to distinct vertices, since otherwise the chosen isomorphisms compose to a rooted graph isomorphism. Exact summation over finite quotient fibres gives the product inequality. All representatives of these classes are actual finite trees with the same ordinary degree-polynomial determinant deletion histograms for orders below M, by the earlier explicit family theorem.

For fixed k use M=k+1 and the verified limb order 1+2^k(1+33(k+1)); this is a deterministic exponential lower bound at the constructed sequence of graph orders, not an almost-all or typical-tree exponential result. No first-priority claim is made.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; exact source dependency manifests and 481 dependency source reports, then 6 matching source/fresh-import reports.
