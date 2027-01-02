# Exact mixed-twin pebbling capacity and aggregate equivalence

Parent: [Arbitrary binary demand magnitudes on bounded-support mixed twin templates](https://github.com/blakestone-x/math/tree/7d840b533efa91f8c1972a29e5c508a3963c6eac/Graph-Theory/LewisCusackDion-Appozai-PebblingNumbers-ArbitraryBinaryDemandBoundedSupport-ExactJointSemilinearTwinCapacity-20270101).

Exact dependency: the complete bounded-flow certificate formalization of the earlier fixed-diameter planar pebbling paper (85 reports, manifest SHA256 9a6fda81c0f4c00fd55ae300682a91bb44fd17e1d258f8860ce25c6e2ee58a6d). All configurations, adjacency, legal moves, reachability and balance certificates use its literal model.

* Capacity: the actual pair count and odd-site count of a finite class satisfy exact four-case parity transitions under any legal pebbling move. The potential P+min(I,floor((I+O)/2)) proves the external departure cap under arbitrary interleaving, including internal clique moves, and its equivalent two linear inequalities.
* Attain: exact attainment by greedy incoming pebble allocation (inductive, one arrival at a time) followed by integer allocation of outgoing pairs.
* Transport: actual finite-set integer transportation: every pair of nonnegative integer margin lists with equal total has an integer matrix realizing both, with all entries outside the designated sets zero.
* Aggregate: exact external type-table counting and necessity, including arbitrary internal moves on demand-free types and literal balance at singleton target types.
* Lift: three explicit transportation stages realize any feasible abstract type table as an actual directed supported move matrix without internal edges, then the earlier complete balance theorem gives a legal schedule. This proves full exact aggregate equivalence and simultaneous deletion of all residual internal edges.
* Refine: actual singleton refinement map, surjectivity, target singleton property, preservation of complete cross-type adjacency for genuine mixed twin templates, and exact finite cardinal bound q+#support. The arbitrary-support refined theorem is literal; its type count is parameterized by support, not total demand.
* Params: every admissible pair/odd stock parameter tuple on a nonempty demand-free class is realized by actual nonnegative integer stocks. Equality of the prescribed sufficient statistics for two configurations implies exactly the same reachability of the given demand.

The finite mathematical mechanism of manuscript Lemma 1 and Theorem 2, and the parameter realization and sufficient-statistic bridge underlying Theorem 3, are checked. Effective Presburger quantifier elimination, semilinear compilation, and the FPT complexity bound remain mathematical prose, not an implemented/formalized algorithm.

Build: Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN, optionally PEBBLE_BASE, and run bash build.sh. Verifies both exact source manifests, compiles the dependency and seven new modules in a fresh temporary directory, and compares 85+76 source reports with separate fresh-import reports using only standard axioms.
