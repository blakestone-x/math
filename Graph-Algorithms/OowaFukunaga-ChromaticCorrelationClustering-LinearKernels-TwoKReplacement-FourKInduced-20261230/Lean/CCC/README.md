# Lean formalization of the chromatic correlation clustering kernel rules

This accompanies the [2k replacement and 4k induced kernel manuscript](../../manuscript.pdf).

- **CCCPure:** actual weighted pair labels, arbitrary target partitions, pure-color twin normalization, exact deletion/extension with budget decrement, and the 4k vertex bound by touched/untouched charge.
- **CCCTwo:** actual positive-color closed-neighborhood rule, at most one beneficial attachment, exact isolate/attach cost and offset, integer weighted two-k vertex bound.
- **CCCLeaf:** literal weighted replacement graph on the outside vertices and one retained representative, with one special attachment edge of weight r and forbidden-change costs K above the residual budget. Exact two-way budget preservation and strict vertex decrease.
- **CCCGadget:** literal unweighted replacement clique of r retained vertices, exact feasible equivalence and strict size decrease. The proof handles arbitrary gadget partitions by disjoint charge, not an assumed unsplitting property.

The four modules formalize the local reductions, actual finite weighted and unweighted graph constructions, and vertex size bounds. The iterative algorithm's runtime, encoding/bit-compression and Frank–Tardos application remain in the manuscript.

## Reproduce

Lean 4.30.0-rc1 (commit 714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and their built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

The clean build separately imports and checks each module and compares exact axiom reports.
