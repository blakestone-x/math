# Actual finite rooted tree contexts preserve tree structure and distinguish the parity limbs

This companion strengthens `LeanAmbientReplacement` for actual tree graphs in the [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

* `RootTreeSpec` states actual adjacency symmetry/irreflexivity, root connectivity and exact ordered-edge-pair cardinality. `specSimpleGraph_tree` derives Mathlib `SimpleGraph.IsTree` under precisely these hypotheses.
* `RootContext.fill_spec` proves arbitrary recursively nested rooted contexts with actual tree sibling graphs preserve tree structure. `RootContext.fill_size_eq` proves replacing equally-sized holes preserves total vertex count.
* `graft_root_noniso` and `RootContext.fill_root_noniso` prove rooted nonisomorphism survives identical tree context filling. An exact count of root-neighbor component isomorphism types distinguishes the one replaced child even when its type also occurs among unchanged siblings.
* `ambient_context_actual_tree_pair` combines actual tree structure, rooted nonisomorphism, and equality of joint polynomial deletion histograms for the two concrete parity limbs in every tree context. `ambient_context_parity_size_eq` certifies equal order for M>0.

This does not assert arbitrary underlying unrooted graph nonisomorphism after context filling. The ordinary deleted-set histogram quotient and typical exponential-fiber asymptotics are distinct.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; exact source dependency manifests checked, 428 dependency source reports and 12 matching source/fresh-import reports.
