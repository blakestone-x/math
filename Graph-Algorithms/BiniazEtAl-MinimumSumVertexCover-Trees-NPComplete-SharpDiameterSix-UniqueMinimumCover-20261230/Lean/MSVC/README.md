# Formal Minimum Sum Vertex Cover reduction on diameter-six trees

This package checks the finite graph reduction from Exact Cover by 3-Sets (X3C) to Minimum Sum Vertex Cover. It constructs the literal finite graph, proves an exact ordering-budget equivalence, and establishes that the graph is simple, connected, acyclic, and has diameter at most six. It also proves explicit polynomial bounds on the constructed vertex and edge counts, and that the constructed tree has a unique minimum ordinary vertex cover.

| Module | What is checked |
|---|---|
| MSVC | Endpoint allocation, load/order equivalence, threshold histograms, exact tuning and budget arithmetic |
| MSVCGraph | Literal graph flips, pendant normalization, star gadget, hub budget and private-pair cover |
| MSVCForest | All heterogeneous gadgets, exact forest and tree budget, actual finite X3C reduction |
| MSVCTopology | Loopless and simple, actual bounded walks, acyclicity |
| MSVCSize | Polynomial cardinality bounds on tuning counts and the actual reduction graph |
| MSVCCover | Explicit center cover and unique minimum cover for the actual tree |

Key endpoints: `MSVCX3C.x3c_reduction`, `MSVCTopology.literal_tree_properties`, the polynomial cardinality bounds `polynomial_vertex_bound` and `polynomial_edge_bound`, and `literal_unique_cover`.

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The formal results concern finite mathematical objects and their size and budget equivalence; the computational complexity machine-level reduction, support of an optimal ordering, and the positive diameter-five algorithm remain at the parent mathematical proof.
