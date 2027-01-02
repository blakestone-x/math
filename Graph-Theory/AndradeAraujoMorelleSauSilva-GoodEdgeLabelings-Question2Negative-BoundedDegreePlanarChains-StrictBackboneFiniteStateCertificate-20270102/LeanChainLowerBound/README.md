# Literal chain lower bound and temporal token-walk uniqueness

Immutable parent: https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/AndradeAraujoMorelleSauSilva-GoodEdgeLabelings-Question2Negative-BoundedDegreePlanarChains-StrictBackboneFiniteStateCertificate-20270102/proof.md.

The actual graph is the union of embedded J2 copies on the finite vertex type Fin(M+3) ⊕ (Fin M × Fin 4), with exactly the source's overlapping port vertices and private tags. The Good predicate quantifies arbitrary real symmetric labels, nondecreasing simple vertex paths, and unique ordered endpoints. The two-return-path and four-cycle arguments give the exact strict monotone port theorem for J2. The embedding pullback and overlapping pairs force the entire arbitrary-length backbone strictly monotone. `chain_label_count` proves at least M+2 distinct real labels in the literal edge-label image for every M>0 and every good symmetric labeling.

Separately `GelToken.walk_unique` proves that a chronological event list with no source-token collisions permits at most one strictly time-increasing temporal walk between fixed endpoints. Token reachability includes the empty path; this stronger walk result implies uniqueness on simple paths after the event chronology is identified with their edge weights.

This is the universal lower-bound proof and the generic uncompressed token-walk lemma, not yet the full planar graph-goodness theorem from the finite state machine. Planarity, maximum degree and pathwidth are not formalized in this package. Vertex count 5M+3 is literal.

Build against pinned Lean/Mathlib; clean source and fresh-import reports compare exactly, only standard axioms.
