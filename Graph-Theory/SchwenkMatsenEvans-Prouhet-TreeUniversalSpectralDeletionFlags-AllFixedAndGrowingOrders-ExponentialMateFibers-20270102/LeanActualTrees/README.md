# Literal parity graphs are finite trees

Companion to the literal adjacency recursion in `LeanActualGlobalGraph` of the [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

* `actualParitySimpleGraph`: actual adjacency-defined finite simple graphs for arbitrary M and either parity; symmetry and irreflexivity checked.
* `actualParitySimpleGraph_connected`: literal reachability from each vertex to the distinguished root by reflexive-transitive closure, including arbitrary rooted forest attachment and transported base graphs.
* `actualParitySimpleGraph_tree`: both actual graphs satisfy Mathlib `SimpleGraph.IsTree`, by exact ordered edge-pair bijections for disjoint union, root attachment and reindexing. The proof is independent of the determinant identities and does not assume acyclicity. The exact relation between number of directed edge-pairs and vertices is twice the number of edges plus two equals twice the number of vertices, which together with connectivity gives IsTree.

Rooted/unrooted nonisomorphism and exponential-size conclusion are not claimed here. This is a structural theorem for the very same graphs whose labelled deletion polynomial histograms have been formally established.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Reproduce with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; six exact dependency manifests and 332 dependency source reports, then 27 source/fresh import matches.
