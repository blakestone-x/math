# Literal positive-crossing regularity gadget

Formalizes the exact 12-vertex rooted gadget in §4 of [the positive balanced-crossing theorem](https://github.com/blakestone-x/math/blob/08ec9b6aefc598466d1252ed6e3eb01bf8467bc1/Graph-Theory/BangJensenBessyHavetYeo-SpanningEulerianBipartitePartitions-PositiveSemidegree-SharpTwoRegularCounting-20270102/proof.md).

The `Digraph` model has coherent incoming and outgoing adjacency lists, no repetitions, no loops, and no opposite arcs. `gadget` is the literal rooted graph with vertex 11 the root, vertex 10 the shared port, and 0–4 and 5–9 the two cyclic tournament copies. `gadget_degrees` proves that the root has both semidegrees one while every other vertex has both semidegrees two. The model's `localOK` is exactly equality of incoming and outgoing crossing-arc counts together with a strictly positive outgoing count.

`gadget_nonroot_unique` proves that imposing `localOK` at all nonroot vertices forces the coloring to be the explicit unique extension from the root. It uses the literal local row equations and the bit-sum equalities, not a search over colorings. The extension satisfies all nonroot constraints, and `gadgetColor_root_no_crossing` proves that it contributes zero crossing arcs both ways at the root. `gadget_unique_extension` states exact uniqueness for either given root bit.

This is the rooted regularization gadget, not yet a formalization of the entire source SAT reduction, graph attachment construction, or complexity classification.

Lean 4.30.0-rc1 with Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` after obtaining the pinned Mathlib build cache. The script compares all 18 source and fresh import axiom reports and rejects any warnings, errors, or nonstandard proof axioms.
