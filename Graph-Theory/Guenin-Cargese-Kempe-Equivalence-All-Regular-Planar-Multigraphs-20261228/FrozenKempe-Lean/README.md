# Guenin Cargèse Problem 4: actual finite physical multigraph Kempe obstruction, all degrees ≥3

Source mathematical packet: Guenin-Cargese-PlanarRegularMultigraph-KempeEquivalence-Problem4-AllDegreesAtLeastThree-Exact-FrozenProjectedFactorization-ParallelLift-MaximalEdgeConnectivity-ExponentialClasses-PriorAware-Review-20261229.md (15,280 bytes). Source question concerns planar regular multigraphs at sufficiently large degree. Classical dodecahedron perfect-factorization seed and isolation credited to earlier literature; this Lean packet verifies the new finite lifting argument, not priority.

## Exact checked scope

The module proves the complete finite combinatorial obstruction on 20 vertices in every integer degree r≥3, with **actual physical parallel edges**. It does not independently formalize spherical embedding/planarity or the additional connected chain exponential-class lower bound and edge-connectivity strengthening.

* Matching is a fixed-point-free involution on vertices, exactly a projected perfect matching. For any two such matchings whose symmetric difference has at most one nontrivial alternating component, we use the corresponding closure predicate: any vertex subset closed under both matchings contains either all differing endpoints or none. (This is weaker than pairwise disjoint Hamiltonian cycles and includes common projected edges.) Prove any switch satisfying closure changes the projected ordered color list only by a global color transposition or identity. Induction on actual `Relation.ReflTransGen` yields invariance of the full projected multiset, expressed by a permutation of the color labels.
* The two given dodecahedral factorizations are explicit 6 tables of involutions, all fixed-point-free, checked by kernel `decide` (not native_decide). For each of the first triple's distinct pairs the 20 vertices are reached by 10 iterations of the two matching compositions with the two phases of the alternating step; bounded quantified root orbit checked by `decide`. General proof gives pairwise frozen closure. H1 differs from every F_i by explicit coordinates, not an assumed inequivalence. Actual edge multiplicity from each triple is identical, and the base adjacency is exactly the standard GP(10,2) dodecahedral skeleton.
* For colors (Fin m × Fin 3) ⊕ Fin s, each projection repeated m times plus s copies of F1, all m>0, all nonnegative s. Prove actual color count 3m+s and exact multiplicity m for each underlying edge plus s on F1, both colorings represent the same multigraph. No reachable projection list contains H1. Choose m=r/3, s=r%3 for every r≥3.
* Physical multigraph edges are an independent type with endpoint function; parallel edges distinct. Actual proper regular coloring means every vertex and every color has a unique incident physical edge. Projection is constructed from that unique edge, no loops hypothesis, and checked to be a fixed-point-free involution. Physical switch uses any set of physical edges in the two chosen colors such that at every vertex both selected incident edges belong or neither belongs. Swapping exactly those physical color labels projects to the required closed vertex-set switch. This condition includes each alternating cycle, also length-two parallel cycles; even arbitrary unions of alternating components are allowed, giving a stronger invariant. Physical coloring reachability therefore projects to the checked permutation invariant.
* To avoid assuming existence of two physical colorings, the actual finite canonical edge type is a dependent sum over ordered endpoint pairs vw with v<w, with a separate edge for each color whose projected matching joins those endpoints. Canonical coloring proper and projects identically to the given family (existence/uniqueness checked). Equality of multiplicities gives a true fiberwise bijection preserving endpoints; transport the second physical coloring to the first physical graph. Both proper, projections exact, then actual reachability impossible. `all_degrees_physical_regular` states for every r≥3 existence of actual 20-vertex physical graph of prescribed degree r and two proper r-colorings not related even by these more general physical swaps. Degree count is literal cardinality of the incident physical edge subtype at every vertex; derived via equivalence with colors. Looplessness checked. The planarity bridge is classical GP(10,2) dodecahedral embedding with parallel edges placed in narrow corridors, supplied in the mathematical manuscript, not claimed Lean-checked.

No claim of formalizing the topological planar embedding, exponential connected chain construction or optimal degree ≤2 statement. Exact graph finite semantics and no-reachability are genuine, not a Boolean proxy or conditional on intended inequivalence.

## Exact reproducibility

Rename files FrozenKempe.lean, Check.lean, build.sh. Set LEAN_BIN and FROZENKEMPE_DEPS to pinned executable and built package directory including mathlib. Build script checks every Git dependency pin before compiling to a fresh mktemp directory, then independently loads the object via Check.lean. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; all dependency revisions in script. Does not assert public CI execution.

Author fresh isolated object/importer EXIT0 at /tmp/frozen-kempe-build.R2OVkB. 43 unique theorem axiom reports twice = 86 total. Per module: 27 full standard, 8 propext+Quot.sound, 3 propext only, 2 Classical.choice only, 1 Quot.sound only, 2 axiom-free. Zero warnings/errors/admissions/custom axioms.

```
27687  8bc55c77eea3e84994a5b0facf244a075bdf5bd3479157e7b2d313cc301f0f65  FrozenKempe.lean
3303   96ecad5639d793aecfde532c9ea56d18c30566a436659cf39d14634038c30fca  Check.lean
1635   adac86fa32f2b6d4973b25423398a9e0203fbea62de38c440f670cb90c187468  build.sh
05fb571016cea0c5f1769eff14cac9aa8c25788ca696c2e7254e5e33caed7f13  FrozenKempe.log
34f34d15a254791e5e2ad74139fef360274eb7246f50340d6549913c469db76c  Check.log
```

Independent parent clean replay pending. No Git writes.

## Independent replay

Exact source SHA-256 `8bc55c77eea3e84994a5b0facf244a075bdf5bd3479157e7b2d313cc301f0f65`, Check `96ecad5639d793aecfde532c9ea56d18c30566a436659cf39d14634038c30fca`. Separate module and importer compiled exit zero. 43 distinct declarations, 86 reports: 54 all three standard axioms, 16 propext/Quot.sound, 6 propext only, 4 choice only, 2 Quot.sound only, 4 axiom-free. No warnings, errors, admissions or nonstandard axioms. [Module log](FrozenKempe.log), [importer log](Check.log). Exact combinatorial physical same-multigraph obstruction, no Lean planarity or exponential chain assertion.
