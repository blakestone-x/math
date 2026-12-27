# Actual forest tree-subgraph realization in Lean 4

The actual theorem `all_tree_subgraph_counts_logarithmic` constructs for each natural t a finite Mathlib simple graph, proves it is acyclic, proves that the number of actual tree subgraphs equals t, and bounds its vertex cardinality by 16 log₂ t + 4095. The theorem `tree_count_lower_log` proves logarithmic optimality among forests. Rooted graph recurrence, connected subset bijections, tree preservation, exact growing construction and residual logarithmic bound are formal rather than simulated. 

Fresh independent root module and importer replay on pinned Lean/Mathlib exited 0; 42 distinct axiom reports, standard axioms only. Classical forest planarity, caterpillar spine geometry, general planar-host lower bound, and bit runtime remain in [mathematical prose](../paper.md). Public clean-checkout CI not yet run; build.sh recreates proof replay with a pinned built dependency tree.
