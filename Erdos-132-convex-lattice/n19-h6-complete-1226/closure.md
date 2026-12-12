# No 19-point counterexample has exactly six strict hull vertices

A counterexample to the two-rare-distance assertion of [Erdos–Pach #132](https://www.erdosproblems.com/132) at (n=19) would determine exactly nine distinct positive distances by [batch 1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md). The following chain excludes every case with exactly six strict hull vertices. No assumption is made that a nonextreme site lies in the interior of the original convex hull rather than on a hull side.

1. [The fan theorem](../n19-h6-diameter-fan-1198/theorem.md) bounds each vertex's hull second-distance degree by two, so the number of hull pairs at that distance is at most six.
2. [Batch 1202](../n19-h6-six-hull-contacts-1202/theorem.md) excludes six; [batch 1212](../n19-h6-three-hull-contacts-1212/theorem.md) excludes all counts at most three.
3. [Batches 1216](../n19-h6-four-hull-cycle-1216/theorem.md) and [1217](../n19-h6-four-hull-closed-1217/theorem.md) reduce and then exclude the count four.
4. [Batch 1223](../n19-h6-five-hull-masks-1223/theorem.md) classifies the count-five candidates into three masks up to rotation and excludes the five-diameter mask. [Batch 1225](../n19-h6-five-hull-four-diameter-1225/theorem.md) excludes the four-diameter mask. [The proof in this packet](theorem.md) excludes the three-diameter mask.

This is a computer-assisted closure of one hull-size branch of the 19-point case. It does not solve the unrestricted 19-point case or the all-sizes conjecture.
