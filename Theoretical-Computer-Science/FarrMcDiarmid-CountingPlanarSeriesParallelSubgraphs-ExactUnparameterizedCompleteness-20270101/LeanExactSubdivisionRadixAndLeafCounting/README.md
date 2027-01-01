# Exact single-query counting mechanisms for the Farr–McDiarmid graph-subgraph questions

Companion to the [Farr–McDiarmid ordinary counting theorem](https://github.com/blakestone-x/math/tree/5d607c0293ad08f1de13ffcd887dfefa5a499b51), immutable parent commit 5d607c0293ad08f1de13ffcd887dfefa5a499b51.

This formalization proves the exact finite counting reduction mechanism in Lemmas 2.1 and 6.1, and constructs a literal simple bipartite host with exact physical-edge labels.

- **`FarrCounting.exact_state_count`** proves the exact dependent product count over literal retained-edge masks with arbitrary individual path lengths, by an explicit state/fiber/product equivalence. **`two_class_count`** proves the two-radix polynomial (2).
- **`mandatory_mask_decoding`**, **`mandatory_polynomial`**, **`exact_coefficient_decoding`** prove the actual modulus and digit extraction formula for every free-edge omission coefficient; the bound l≥M+2, L≥lm+M+2 is the source's integer size choice. No interpolation or numerical approximation is used.
- **`FarrHost.expandedGraph`** is a literal Mathlib SimpleGraph with original vertices and private intermediate Fin(t(e)−1) vertices, and actual consecutive-path adjacency. **`even_subdivision_bipartite`** proves Mathlib's bipartiteness predicate. **`host_vertex_count`**, **`physical_edge_unique`**, **`edge_label_bijective`**, and **`exact_host_edge_count`** prove the finite size formulas and bijection between path labels and actual graph edgeSet, when each original edge has distinct endpoints, length at least two, and even parity.
- **`FarrHost.exact_host_coefficient_decoding`** states the whole finite one-query decoder directly for actual physical edge subsets of that SimpleGraph. Its explicit hypothesis Q(mask(state)) iff P(fullSet(state)) is the path-and-leaf property-invariance assertion (1) in the paper. All remaining combinatorial and arithmetic steps of the decoder are proved, including the actual equivalence of dependent path masks to physical graph edge subsets.
- **`FarrLeaf.exact_leaf_count`** models the actual three local choices (absent, present isolated, present attached) for each private leaf. If its original endpoint is absent, attachment is forbidden, leaving exactly two. For any admissible vertex-edge mask predicate, the exact counting identity (6) is proved via dependent products.
- **`FarrLeaf.leaf_quotient_decoding`** proves that integer division by 3^(tN) recovers exactly the count with every original vertex present at the source choice t=3(N+M+2); all incomplete vertex states are explicitly bounded below the radix. No rounding is assumed.

The underlying graph topological invariance for planarity, excluded minors, treewidth and genus, the apex equivalences, and complexity-class membership/hardness are not formalized; the pinned Mathlib lacks those definitions and foundational theorems. The actual graph count theorem therefore takes the source property-transfer condition explicitly. The leaf model takes the predicate on admissible original masks (including incidence compatibility) and the invariance conclusion as input via the set of extensions. No full theorem of computational complexity or topological graph classification is claimed.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
Seven separate source modules, 32 source reports and 32 matching fresh-import reports; standard axioms only.
