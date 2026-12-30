# Formalized d-cut output-growth obstruction and free-placement kernel core

This package accompanies the [manuscript](../../manuscript.pdf) on cluster-vertex-deletion parameterization of d-cut enumeration.

- `CutGrowth.min_cut_lower_witness`, `CutGrowth.max_cut_lower_witness`: for all positive r,t,d, construct actual connected finite simple graphs with cluster modulators of size 2r or 2dr, exact vertex counts, and t^r distinct inclusion-minimal or inclusion-maximal d-cut edge sets. The associated growth theorems defeat every bound of form C(r)n^c for fixed c.
- `CutFree.small_free_label_obstruction`: any small clique of at most 2d vertices with no capacity-free placement has a witness among at most d+2 modulator vertices. The two marked-component capacity theorems, exact characterization of free placements, large-clique uniformity, tail and prefix completion are included.

The proof uses explicit finite symmetric irreflexive graph adjacency and finite cardinalities, including the actual cut labeling and edge-set predicates. The complete enumeration algorithm, runtime and kernel lifting framework remain in the manuscript, not a claim of this package.

## Reproduce

Use Lean 4.30.0-rc1 (commit 714601b) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 with dependencies built.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

Clean compilation of both sources plus separately importing check files verifies matching axiom reports.
