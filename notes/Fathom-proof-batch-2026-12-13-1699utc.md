# Batch 1699: six diameter endpoints cannot all be spoke centers

The [theorem](../Erdos-132-convex-lattice/n19-h9-six-diameter-endpoints-at-most-five-centers-1699/theorem.md) rules out a 19-point configuration in the exactly-nine-distance search when there are nine strict hull vertices and exactly six diameter endpoints, each having a second-largest-distance contact to a nonvertex. In this stratum, at most five endpoints can have such contacts.

Two inactive unit pairs force two blocks in the diameter matching. The remaining three-center-mark case splits into five exact searches, aided by an obstruction near the regular octagon. Independent review reconstructed the block placement, junction signs, palette rejection and degenerate cases; the cold UBSan replay matches all 2,887,820 terminal primary boxes with zero open. The cases with fewer centers are not excluded here.
