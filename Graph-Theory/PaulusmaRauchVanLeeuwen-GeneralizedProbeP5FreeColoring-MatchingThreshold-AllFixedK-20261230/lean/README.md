# Lean verification: matching threshold for generalized probe $P_5$-free colouring

This package accompanies the mathematical reduction in the manuscript answering the matching restriction of Problem 29, §6 of D. Paulusma, J. Rauch and E. J. van Leeuwen, *Colouring Probe H-Free Graphs*, STACS 2026, Article 73, [arXiv:2505.20784](https://arxiv.org/abs/2505.20784), [DOI](https://doi.org/10.4230/LIPIcs.STACS.2026.73).

## Actual theorem

For ordinary $K$-colouring with $K\ge3$, the input is an arbitrary finite vertex type $A$ and a symmetric, irreflexive adjacency relation $H$. The formal construction uses $K-1$ reference vertices forming a clique, one terminal per input vertex, and a fresh pair of non-probes for each original edge and each of its $K-1$ indices. A canonical orientation represents each undirected edge exactly once. Every pair is joined, each of its vertices is joined to all reference vertices except its own index, and each vertex is joined to the appropriate terminal.

The actual finite reduction proves:

- The original graph is ordinarily $K$-colourable if and only if the constructed (uncompleted) graph is ordinarily $K$-colourable. There are no lists or precoloured vertices.
- The initial non-probe subgraph is a perfect matching. Every non-probe vertex has degree $K$, exactly $K-2$ reference neighbours, its mate, and the specified terminal.
- The probe graph is a $(K-1)$-clique together with isolated terminals. The graph has $|A|+K-1+2(K-1)|E(H)|$ vertices.
- The explicit completion adds precisely all missing pairs of non-probes. Its non-probes form a clique, and its other adjacencies are unchanged.
- The completed graph excludes induced $2P_2$ and induced $P_5$.

These statements refer to the actual finite graph defined by the construction, not a proxy or a Boolean-only palette exercise. The graph uses a finite inductive vertex type and a literal adjacency relation, with symmetry and irreflexivity proved explicitly. The proof uses $k=K-1$ for the number of references; `Colour k` is an option type of cardinality $k+1$, explicitly equivalent to ordinary `Fin K` colours.

## Source proposition map

| Formal theorem/definition in `Full.lean` | Mathematical role |
|---|---|
| `Vertex`, `vertexEquiv`, `Adj`, `CompleteAdj` | Actual finite graph and explicit completion |
| `adj_irrefl`, `adj_symm`, `complete_irrefl`, `complete_symm` | Simple undirected graph laws |
| `input_edge_oriented_once`, `graph_colouring_iff` | Faithful arbitrary finite input graph, one orientation per edge |
| `palette_equiv`, `normalize_colouring`, `non_palette` | Reference-clique palette normalisation |
| `forward_normalized`, `local_palette`, `extension_proper`, `colouring_equivalence` | Both directions of the graph-colouring equivalence |
| `matching_non`, `probe_edges`, `vertex_count`, `degree_non` | Exact structure, size and degree of the output |
| `original_ref_neighbor`, `original_terminal_neighbor`, `reference_neighbour_count` | Literal non-probe neighbourhood |
| `completion_only_non`, `completion_clique`, `exact_added_edge` | Completion adds exactly the missing non-probe pairs |
| `completion_no_twoP2`, `completion_no_p5` | Forbidden-induced-subgraph guarantees |
| `actual_reduction` | Integrated finite mathematical reduction, arbitrary finite $H$ and $K-1\ge2$ |
| `ordinary_k_colouring_reduction` | Colourability equivalence expressed directly with ordinary `Fin K` colours for $K\ge3$ |

## Verification and limits

The package contains 36 reported mathematical theorems. A normal Lean kernel compile and a separate independent clean source/importer replay both succeeded without warnings and using only standard foundational axioms or fewer. `Check.lean` imports the compiled source and reports the same 36 theorems, giving 72 matching source and importer reports. This is local pinned verification, not a claim of public CI.

The formal theorem is the finite reduction itself. The usual external complexity assumptions (ordinary fixed-$K$ Colouring is NP-complete), polynomial-time construction/verification and the resulting complexity-class conclusion remain prose mathematics, not formal Lean complexity theorems. No claim is made about the unresolved independent-non-probe problem for $K\ge4$, the unpartitioned recognition problem, research priority, or independent human peer review. The original source already gives the independent-non-probe $K=3$ polynomial result and observes that allowing unrestricted initial non-probe edges makes hardness immediate; the new restriction is that the initial non-probes form a perfect matching.

## Pinned replay

- Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a`.
- Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, including its pinned Lake dependencies.
- Source imports `Mathlib.Tactic` only.

Prepare a clean pinned Mathlib checkout and its normal Lake dependencies/compiled caches. Run:

```bash
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean bash build.sh
```

The script verifies toolchain and dependency revisions, compiles into a fresh directory, separately imports `Full` via `Check.lean`, rejects diagnostic warnings/errors and untrusted axiom names, and checks exact theorem names, axiom sets and count. It accesses no network and modifies no pinned sources.

Additional independent portable-wrapper replay: exit 0 against the pinned locally prepared dependency tree, with 36 declarations and 72 matching source/importer axiom reports. No hosted CI run is claimed.
