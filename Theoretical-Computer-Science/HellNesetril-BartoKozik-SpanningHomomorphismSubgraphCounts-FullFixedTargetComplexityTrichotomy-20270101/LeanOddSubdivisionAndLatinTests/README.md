# Exact odd-path subdivision counting, NAE gadget counts and Latin-square disjointness

Companion to the fixed-target spanning H-colorable subgraph complexity trichotomy at immutable parent commit [54100607430aa932cdb6ac13b464444e9eabce5f](https://github.com/blakestone-x/math/tree/54100607430aa932cdb6ac13b464444e9eabce5f). This is separate from the deterministic core anchor and rational decoding formalization.

- **`HSubdivision.odd_subdivision_feasible`** proves the exact simultaneous feasibility of literal private paths replacing original edges. Retained edges require different adjacent ZMod 2 colors; a full path forces its endpoint parity, while an incomplete path admits arbitrary prescribed endpoints by explicit construction at a missing edge. For positive odd length, the expanded path collection is colorable iff the fully retained original edges are bipartite.
- **`HSubdivision.odd_subdivision_count`** counts all retained-edge states in that model: for each feasible original edge set A, the factor is (2^t−1)^(|E|−|A|), exactly the weighted subdivision polynomial (3), equivalently grouped by original edge-cardinality. The proof constructs the exact state/fiber/dependent product equivalences, not just a symbolic identity. Its oddness hypothesis is the literal equality t=1 in ZMod 2.
- **`HNAE.path_upper`, `path_attainers`, `clause_eight`, `clause_attainers`** give the exact length-three path and three-path NAE gadget counts used in §2: differing endpoints have maximum three with one interior assignment; equal endpoints have maximum two with three interior assignments; a three-literal clause has maximum eight iff NAE-satisfying, with exactly three interior assignments attaining eight. The finite Boolean cases are discharged by ordinary kernel computation, not native_decide.
- **`HLatin.test_count`, `pair_uniqueness`, `pair_coverage`, `tests_edge_disjoint`** prove the exact q² Latin-square construction (9) for arbitrary finite additive groups, allowing independently injected coordinate labels. Every pair from distinct groups is covered once. Selected gadget edge sets are pairwise disjoint whenever a shared edge between distinct tests forces shared coordinates in two groups (the paper's private-interior/direct-cross-port condition). The cyclic group ZMod q is the source special case.

The private-path model explicitly retains every physical path edge independently as a finite subset, with internal colors represented by independent per-edge functions. The construction of the full graph, probabilistic bounds and completeness reductions are not formalized. The shared-edge condition for clause gadgets remains explicit input; no proof of the particular pp gadget graph syntax or full complexity classification is claimed.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
Five separate modules, 20 source and fresh-import axiom reports, standard axioms only.
