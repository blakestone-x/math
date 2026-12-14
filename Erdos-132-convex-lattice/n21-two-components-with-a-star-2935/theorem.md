# Two diameter components with a star at order 21

**Theorem 2935.** Let \(S\) be 21 distinct points in the Euclidean plane whose original diameter graph has exactly two components containing edges. If at least one of those components is a star, then two distinct positive realized distances occur on at most 21 unordered pairs each. A single edge counts as a star.

**Proof.** If the original second-largest distance joins two original diameter-isolates, apply [2915 v2][cut]. With no such pair, if both components are stars use [2215][stars]. It remains to consider no actual cut and a unique nonstar. Suppose failure. By [2199][forest] the original diameter graph is a forest. After scaling the largest distances to \(D>1\) and one, the third-largest distance \(c\) exists, and its squared deficit satisfies \(1-c^2<D^2-1\). The second-largest distance is rich, since the original diameter is rare.

The extreme-mate reduction suppresses only original strictly intermediate true leaves, leaving a retained path on \(t\) vertices. Every omitted true leaf attaches at an interior pivot, so the original graph diameter of this tree is exactly \(t-1\). Indeed the retained endpoints realize \(t-1\); the graph distance from a leaf attached at index \(j\in[1,t-2]\) to a retained vertex at \(k\) is at most \(1+|j-k|\le t-1\), and two omitted leaves have distance at most \(2+|j-k|\le t-1\). All points remain in the original distance counts.

Since the component is not a star, \(t\ge4\). At \(t=4\), the tree of graph diameter three is a double star: deleting the middle edge of a longest path divides it into two pivot stars, each with a leaf, because any deeper branch would make a four-edge path. If it has just two pendant leaves in total it is the original bare four-vertex path, and [2244, case 3][p4] applies. Otherwise it has at least three pendants and [2228][ds] applies, with the actual original no-cut, rich unit, and squared-deficit conditions verified above.

At \(t=5\) use the full retained-five result [2924][five]. For \(t\ge6\) the [six-window result 2928][window] already excludes \(t=6\). In the only surviving rows, \(t=7\) or \(8\) and the home component has two actual selected pivots at retained path distance at least four. By the original [2795 §1][common] reduction their displacements agree and exceed \(1/13\), and there are exactly ten actual positive lengths. By [2803 §1][span] their supports are the true extreme mates; no new selector is introduced. The [far-selections theorem 2931][far] forces eleven distinct actual positive lengths. This contradiction exhausts the stated two-component star family. \(\square\)

**Residual two-component corollary.** Any failure at 21 points with exactly two original diameter components containing edges must have **both** components nonstars, no original unit cut, and at least one original pin. For the pin condition use [2819][pinfree]. There is a genuine selected seam by [2795 §1][common], which has original extreme supports by [2803 §1][span]. Its common mate span \(x\) satisfies \(x^2\ge D(D-1)\), by the separate strict-small-span two-nonstar theorem [2886][narrow]. By [2870][ceiling], the unordered pair of retained path orders is one of
\[
                    (4,4),\quad (4,5),\quad (4,6),\quad (5,5).
\]
These residual conditions are necessary, not sufficient for a failure. This does not settle those two-nonstar no-cut cases, higher component counts, or unrestricted order 21. The synthesis is analytic, using independently checked geometric and computational inputs at their stated scopes.

[cut]: https://github.com/blakestone-x/math/blob/dccf7fe4c13857fa49aaf77ddb103d8e83e7376f/Erdos-132-convex-lattice/n21-up-to-two-components-actual-cut-2915/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[p4]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[ds]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md
[five]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/n21-entire-two-component-retained-five-2924/theorem.md
[window]: https://github.com/blakestone-x/math/blob/9266d4e518dac546977632b05ac8e9f9d6bfafc2/Erdos-132-convex-lattice/six-window-selector-separation-2928/theorem.md
[pinfree]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[common]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[ceiling]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[narrow]: https://github.com/blakestone-x/math/blob/e3200281544c64a24ef7fb8b5fcc0318c5c431a5/Erdos-132-convex-lattice/n21-both-nonstars-small-span-all-pins-2886/theorem.md
[far]: https://github.com/blakestone-x/math/blob/b88b63d5ce8a9d035decf96a989c4870a6224158/Erdos-132-convex-lattice/separated-selections-eleven-lengths-2931/theorem.md
