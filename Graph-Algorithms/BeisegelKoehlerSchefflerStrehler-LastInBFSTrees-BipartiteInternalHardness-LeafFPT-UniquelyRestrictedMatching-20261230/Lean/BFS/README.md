# Lean: bipartite uniquely restricted matching and arbitrary-root last-in BFS

The package accompanies the [manuscript](../../manuscript.pdf).

- `BFSMatch.mc_larger_matching_iff`: actual finite ordered vertex-choice and edge-choice groups, literal adjacency relation with levels and label disagreement; matching length at least Rg iff choices are consistent, with exact endpoint injectivity and cross-block bounds.
- `BFSMatch.mc_UR_iff`: independent finite permutation characterization of uniquely restricted matching as a triangular ordering, establishing the literal clique-to-UR matching reduction.
- `BFSLast.hub_FIFO_UR_equiv`: the actual finite bipartite hub graph, root at distance at most two from every vertex, FIFO layer orders, last-in parent choices, and exact internal count; the rooted target equivalence to UR matching.

- `BFSCopies.mc_free_root_reduction`: the actual amplified hub graph on 4k+1 copies, exact arbitrary-root target threshold 1+(4k+1)k, and a constructive FIFO witness. The no direction covers every start satisfying the necessary BFS and last-in order axioms; the yes direction constructs a root FIFO order.

- `BFSLeaf.fifo_exact` and `BFSLeaf.dp_exact`: exact discovery-batch order characterization, last-parent leaf count and finite layered dynamic program; exact factorial state and transition bounds.

The general BFS queue implementation and W[1]/FPT metatheory remain in the manuscript.

## Reproduce

Lean 4.30.0-rc1 (commit 714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

The script compiles the five sources and their separately importing axiom check files in a fresh temporary directory.
