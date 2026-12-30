# All binary strengths: exact no-retraction boundary

This Lean module proves the full finite mathematical all-strength no-retraction theorem in the binary qualitative-independence corollary of the Thomas–Akhtar source. For every finite ground set V of cardinality N, strength t≥3, and feasible N≥2^t, the balanced/almost-balanced induced hypergraph is a retract of the full binary qualitative-independence hypergraph iff N=2^t or N=2^t+1.

## Actual definitions and final statement

The module uses l=t−2 and n=floor(N/2). An oriented column is a finite subset of V. The actual unordered binary partition type `Part V` is the quotient of finite subsets by equality up to complement. `Valid (2^l)` means both parts have cardinality at least 2·2^l=2^(t−1), exactly the source vertex condition. `Balanced n` means both parts have size at least n; `balancedLiteral` proves this means sizes n or N−n when n=floor(N/2).

`Edge l q0 q` is the full-support relation on an actual unordered partition and l+1 further unordered partitions: there exist oriented column representatives whose joint membership patterns exhaust all 2^(l+2) possibilities. `edge_any_orientation` proves the property is independent of every chosen orientation. `edgeActualVertices` proves that every such tuple consists of valid, pairwise distinct unordered partitions, so this is exactly an ordered presentation of the source's hyperedges. 

`Retracts l n V` is existence of a map from the actual subtype of valid unordered partitions to the actual subtype of balanced unordered partitions, fixing every balanced valid vertex and preserving the full-support edge relation. It is not a premise restating the answer.

The final theorem is:

```lean
theorem exactStrengthBoundary (t : ℕ) (ht : 3 ≤ t)
    (hFeasible : 2^t ≤ Fintype.card V) :
    Retracts (t-2) (Fintype.card V/2) V ↔
      Fintype.card V=2^t ∨ Fintype.card V=2^t+1
```

The valid-to-balanced map is constructed explicitly at equality; nonexistence for every larger feasible N is proved by contradiction, rather than by computation or a finite case limit.

## Proof structure

* `patternOnes_double`, `balancedCanonical`, `allPatterns`, `mixed_uniqueOutside`, `mixedExists`: exact finite binary-pattern counts and the canonical mixed-pattern construction for arbitrary l,r,e.
* `arbitraryGroundConstruction`: transports canonical allocation to any finite ground set through actual finite equivalences (including forcing a specified point to the unique outside mixed-pattern row). For A⊊Y of the specified size, all further columns have exact balanced cardinality, all patterns occur both inside and outside A, and some pattern is missing outside Y. 
* `pairOK_cells`, `cells_card_iff`, `pairExtension_iff`, `jointFullSupport`: actual four-cell cardinal characterization and both directions of the extension to all binary patterns using finite injections in every cell, hence genuine pair-adjacency criterion. `supportValid` and `supportDistinctAnchor`, `supportDistinctCols` justify validity and distinctness of the edge vertices.
* `swapSizes`, `separatingSwap`: the exact positive fewer-than-c swaps from Y to a balanced B, preserving compatibility A–B while breaking Y–B whenever A is not contained in the chosen orientation of Y.
* `preserves_pair`, `noBalancedRetraction`: full-support-preserving oriented maps preserve the pair condition; the separating swap forces inclusion A⊆Y; the explicit mixed-pattern balanced columns then contradict edge preservation.
* `partitionSetoid`, `part_eq_iff`, `col_orientation_invariance`, `edge_any_orientation`: actual complement quotient and independent orientation invariance. `noQuotientRetraction` selects an oriented lift fixing balanced input subsets, and `noActualRetraction` proves the result for the actual valid-domain subtype rather than an artificially enlarged domain. `actualRetractionBoundary`, `exactStrengthBoundary` complete the exact positive and negative boundary.

The **even-half Steiner-system equivalence companion is not formalized here**, nor is any stronger claim that no homomorphism exists in general, or an external graph-core classification. The no-retraction result is the actual finite all-strength theorem; the implication for graph/hypergraph cores follows the standard separate core/retraction equivalence.

## Verification

35 actual theorem declarations compile cleanly using Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All axioms are standard or fewer, with two theorems axiom-free. No `sorry`, `admit`, `native_decide`, or project-specific axiom. Author source compiled exactly via stdin. Included independent importer and portable pinned fresh build allow verification without a stale project object.
