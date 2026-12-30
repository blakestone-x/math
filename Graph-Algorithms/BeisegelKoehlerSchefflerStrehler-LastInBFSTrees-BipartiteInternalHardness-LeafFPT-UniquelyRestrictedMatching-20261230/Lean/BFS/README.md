# Lean: bipartite uniquely restricted matching and fixed-root last-in BFS

The package accompanies the [manuscript](../../manuscript.pdf).

- `BFSMatch.mc_larger_matching_iff`: actual finite ordered vertex-choice and edge-choice groups, literal adjacency relation with levels and label disagreement; matching length at least Rg iff choices are consistent, with exact endpoint injectivity and cross-block bounds.
- `BFSMatch.mc_UR_iff`: independent finite permutation characterization of uniquely restricted matching as a triangular ordering, establishing the literal clique-to-UR matching reduction.
- `BFSLast.hub_FIFO_UR_equiv`: the actual finite bipartite hub graph, root at distance at most two from every vertex, FIFO layer orders, last-in parent choices, and exact internal count; the rooted target equivalence to UR matching.

The complete arbitrary-root copy amplification and algorithmic W[1]/FPT metatheory remain in the manuscript, not claims of this package.

## Reproduce

Lean 4.30.0-rc1 (commit 714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

The script compiles the three sources and their separately importing axiom check files in a fresh temporary directory.
