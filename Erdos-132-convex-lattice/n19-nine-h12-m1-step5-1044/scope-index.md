# All unbalanced unique-diameter placements at twelve hull vertices

For a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and a unique diameter, the generic rank-nine cap lemma permits exactly the shorter cyclic steps3,4,5,6. The cap spans sum to12, and uniqueness makes each at most9.

* Steps3 and4 are excluded by [`../n19-nine-h12-m1-steps34-1043/theorem.md`](../n19-nine-h12-m1-steps34-1043/theorem.md), pinned at `50acbfbf42b788b7c373fa4258a0931eb25fcdfd`. Those disjoint types have483 full d-masks,768 grouped visits and13 terminal masks. Both130-chamber traversals close in2286 visits without cutoffs.
* Step5 is the present theorem and complete replay:636 full d-masks,3430 grouped visits and158 terminal masks. Each initial traversal uses350780 visits and leaves exactly ten cutoff masks; their complete retries use249242 visits. All1580 chambers are covered per order, total600022 visits including retries.

The union excludes every unbalanced placement, with1119 full masks,4198 grouped visits and171 terminal masks. Both complete1710-chamber traversals use602308 visits including the explicit retries. The former cutoff rows are not silently counted as exclusions.

Any remaining unique diameter must therefore have step6: five other strict hull vertices lie on each of its two open hull arcs. This is a combinatorial balance condition, not an assertion of equal arc lengths, angles, or areas. The767 full step-six masks and their rank-search outcomes are not part of this exclusion; balanced step6 remains open here. All other diameter multiplicities are also outside this index.
