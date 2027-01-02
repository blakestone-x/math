# Actual rooted parity trees are nonisomorphic

Companion to the [universal tree spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md). The actual graph recursion is unchanged.

`parity_rooted_noniso` proves the two adjacency-defined rooted graphs are nonisomorphic for every M, with an actual vertex equivalence preserving adjacency and the distinguished root as the definition of rooted isomorphism.

The invariant is the number of root-neighbors whose connected component after removal of the root is rooted-isomorphic to a specified target graph, with the neighbor as its new root. The proof establishes the full graph-component restriction/lifting under any rooted isomorphism, functoriality under root attachment and disjoint union, and exact finite counting. The two concrete base shapes are distinguished by their root-child component orders (9,23 vs 11,21). The first-level graph of parameter s has exactly s child components of the second base shape, for 0≤s≤M; consequently the parameter is a rooted-isomorphism invariant. The upper parity graph has a child of type M, whereas the opposite parity graph has none. This is a literal rooted graph statement, not a syntactic shape proxy. The unrooted distinction at sufficiently large M and size asymptotics are separate.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; seven exact sibling manifests, 359 dependency source reports, and 41 matching source/fresh-import reports.
