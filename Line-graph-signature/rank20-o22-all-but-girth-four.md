# Rank 20, ordinary order 22: only the cyclically four-edge-connected square case remains

For a bridgeless simple cubic seed on 22 ordinary vertices, subdivide eight distinct edges once. The following covers every seed except the cyclically four-edge-connected seeds of exact girth four.

**All two-edge cuts.** Shores have even order and size at least four by cubic degree counting and simplicity. Thus the possible splits are 4+18, 6+16, 8+14 and 10+12. Earlier rank-drop-two port certificates cover the full four- and six-side marking ranges; the [portable eight-side theorem](../notes/Fathom-proof-batch-2026-12-08-376utc.md) covers up to eight marks on the smaller eight-side. The [ten-side cap-five proof](rank20-o22-cap5/README.md) covers the last 10+12 split: the cap-four ten-side and cap-two twelve-side proofs leave only the (5,3,0) allocation on the two shores and cut links. These transfers gain one edge from the rank-18 eight-edge witness.

**All triangles.** We may now assume 3-edge connectivity. Pick any triangle. If the triangle or one of its three spokes is marked, the [marked-triangle transfer](rank-eighteen-port-refinement.md#other-inherited-local-exclusions) gains one edge from the smaller rank-18 unit graph. Otherwise contract the sterile triangle. Its external neighbors are distinct, as a repeated one would form a diamond with a two-edge cut (or a whole four-vertex component). The contracted simple cubic seed stays 3-edge-connected because every cut in it lifts to a cut of equal size. It has ordinary order 20. Retain all eight marks and add a ninth at one spoke of the contracted center. The [complete order-20 theorem](rank20-o20-complete/README.md) gives a nine-edge acyclic matching. The [spoke absorption lemma](rank18-sterile-triangle-absorbs-spoke-subdivision.md) turns the artificial mark back into the sterile triangle without losing any edges or introducing a cycle. No exclusion of other triangles is required.

**Other nontrivial three-edge cuts.** In the remaining triangle-free, 3-edge-connected case, [all nontrivial three-edge cuts](rank20-o22-eleven-four/README.md) were covered in batch 380, including the balanced 11+11 cut.

**Higher remaining girths.** [Exact girth five](rank20-o22-girth-five-exact/README.md) is proved on the remaining cyclically four-edge-connected seeds; [girth six and above](rank20-o22-girth-six/README.md) are completely proved.

Thus the exact remaining ordinary-order-22 frontier consists of cyclically four-edge-connected cubic seeds of exact girth four, with eight once-subdivided links.
