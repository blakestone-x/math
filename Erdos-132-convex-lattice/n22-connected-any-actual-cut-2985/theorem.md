# Every connected 22-point diameter tree with an actual cut (2985)

Let P be a set of 22 distinct points in the Euclidean plane. Normalize its second-greatest distinct distance to one. An actual cut is a unit pair whose two endpoints are both isolated in the diameter graph. A distinct distance is rare if at most 22 unordered pairs of original sites realize it.

**Theorem.** If an actual cut exists and the diameter graph has exactly one component containing edges, then there are two distinct rare distances. There are no other palette, pin, or strict-minimum assumptions.

**Proof.** If there are exactly two diameter endpoints, the original component is a single edge and [2244, part 2] gives the conclusion. Otherwise there are at least three diameter endpoints. Apply [1960] to the original set: the graph on the diameter endpoints is a forest, and by hypothesis is connected, so it is a tree. In the extreme-mate reduction of [1964], strictly intermediate mates at a diameter fan are original true leaves. Remove them from the graph description only. Every surviving pivot keeps its extreme mates, all surviving degrees are one or two, and the component stays connected. Thus the retained graph is a path on r≥2 sites.

The graph diameter of the original tree is r−1: the retained endpoints achieve it. A deleted leaf at an internal retained pivot of index i∈{1,…,r−2} is at distance at most 1+max(i,r−1−i)≤r−1 from any retained vertex, and two deleted leaves at pivots i,j are at distance at most 2+|i−j|≤r−1. If no internal pivot exists there are no deleted leaves. Importantly the counts of distances below all remain on the original 22 points.

* If r≤5, use [2244, part 2], since the original graph diameter is at most four.
* For r=6 use [2971], for r=7 use [2974], for r=8 use [2980], and for r=9 use [2981]. Each handles the stated retained order with at least one actual cut, on all 22 original points and all original ornaments.
* For r≥10 use [2975], whose no-extra-palette corollary includes order 22.

These disjoint cases cover every r. All conclusions count two distinct distances realized on the original site set. ∎

This synthesis does not treat the connected no-cut cases or the remaining two-component cases with two nonstars. It does not solve unrestricted order 22 or the full Erdős–Pach conjecture.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2244, part 2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2971]: https://github.com/blakestone-x/math/blob/2f9e428a1986ec5bca951126b104175f60b972d2/Erdos-132-convex-lattice/n22-original-p6-actual-cut-2971/theorem.md
[2974]: https://github.com/blakestone-x/math/blob/58b2904f9a793ccea10bc34daa385e014ebe06f3/Erdos-132-convex-lattice/n22-original-p7-actual-cut-2974/theorem.md
[2980]: https://github.com/blakestone-x/math/blob/1249b8d8797533228a5c7fd6a5517be01ea7be0c/Erdos-132-convex-lattice/n22-original-p8-actual-cut-2980/theorem.md
[2981]: https://github.com/blakestone-x/math/blob/2ac69686107de7a7f2b9e43b7e98da467171593a/Erdos-132-convex-lattice/n22-original-p9-actual-cut-2981/theorem.md
[2975]: https://github.com/blakestone-x/math/blob/ec43fafcc8124f0f205b43b49f024be068703e43/Erdos-132-convex-lattice/order-free-retained-ten-actual-cut-2975/theorem.md
