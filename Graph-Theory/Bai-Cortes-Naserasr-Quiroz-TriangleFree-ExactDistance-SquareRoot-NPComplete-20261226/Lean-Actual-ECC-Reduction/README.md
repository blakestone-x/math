# Actual finite exact-distance square and ECC reduction in Lean

Two independent pinned local builds passed. Actual `SimpleGraph` distance-2 relation and triangle freedom, forced bipartition of roots of the disjoint target, edge-clique-cover existence equivalence with the universal join, and fixed yes/no preprocessing instances. All 22 distinct reports are standard axioms or axiom-free. Computational complexity encoding, the NP-hardness of ECC and the final complexity classification remain mathematical prose, not fully formalized. No public CI build yet.

Run `bash build.sh` with pinned Lean and Mathlib dependency checkouts; set `FORCED_BIPARTITE_DEPS` if needed.
