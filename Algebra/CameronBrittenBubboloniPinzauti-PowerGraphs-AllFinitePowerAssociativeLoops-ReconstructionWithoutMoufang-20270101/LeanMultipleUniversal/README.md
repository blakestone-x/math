# Lean: H92 multiple-universal classification and exact rooted-tree bundle mechanism

Parent: [finite cyclic power system theorem](https://github.com/blakestone-x/math/tree/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Algebra/CameronBrittenBubboloniPinzauti-PowerGraphs-AllFinitePowerAssociativeLoops-ReconstructionWithoutMoufang-20270101).

This companion imports the exact source of the 77-report H92 critical-class package (same actual finite cyclic-incidence structure). It formalizes Sections 2–3's multi-universal classification and weighted rooted-tree reconstruction mechanism, rather than merely checking cardinal examples.

- `complete_single_cyclic`, `multiple_universal_dichotomy`: complete graph is one cyclic subset; a nonidentity universal vertex forces either a single cyclic system or all element orders powers of one prime.
- `primary_unique_parent`, `actual_node_weight`, `primary_universal_path`: literal finite subobject inclusion tree, unique immediate parent, generator totient weight, and universal set equal to the largest universal cyclic subset, of cardinality p^a.
- `first_child_exists`, `first_children_unique_inside`, `residual_reach_same_branch`: literal residual graph components after removing a parent initial subobject coincide with unique child-descendant branches, by actual reflexive transitive graph reachability.
- `recursive_bundle`: the universal vertices inside every such branch form exactly the difference of a larger cyclic subset and its parent, cardinality p^b−p^a; after deleting that bundle the remaining vertices are exactly strict descendants of its maximal subobject.
- `component_size_multiple_parent`, `primary_no_inducedP4`, `nonprimepower_divisor_classification`, `cyclic_pq_bad_component`, and `noncomplete_multiple_universal_detector`: the complete graph-only distinction from the source: for noncomplete graphs with a nonidentity universal vertex, an induced P4 or a nondivisible residual component exists iff the system is a single non-prime-power cyclic subset. The exceptional pq class size and its actual residual component are proved.

This does not claim the final graph reconstruction isomorphism theorem, arbitrary splitting algorithm or its polynomial execution are formalized. It establishes the full structural and classification mechanism used to reconstruct the multiple-universal case. The multiplication-to-incidence bridge remains prose.

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN, and BASE_DIR to the 77-report critical package location if not the default ../LeanCriticalCore. BASE-SHA256.txt pins all unchanged mathematical source modules and build order irrespective of editorial README changes. The script compiles the 77 dependencies and 65 new declarations, then independently imports and checks the 65 new reports.
