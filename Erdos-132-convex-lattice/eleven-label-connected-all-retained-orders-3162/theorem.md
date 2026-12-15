# The connected diameter-graph case with at most eleven distances (3162)

**Theorem.** Let \(S\) be \(n\ge23\) distinct planar points with at most eleven realized positive distances. Suppose the graph of diameter pairs has just one component containing an edge, with any number of isolated vertices. Then \(S\) realizes two distinct positive distances each occurring on at most \(n\) original unordered pairs. No upper bound on \(n\), restrictions on cuts, or lower bound on the minimum distance is imposed.

**Proof.** Otherwise [2199] makes the original diameter graph a forest and guarantees at least three distinct realized positive distances. Normalize its actual second-largest distance to one. The graph is one original tree apart from isolates. Let \(r\) be its retained path order after removing only strictly intermediate true leaf mates as in [2265, §1][2265]. This operation preserves the length of a longest path: the original nonleaf spine is kept, and at each end at least one terminal leaf is kept (at most one mate there is not a leaf, and both extreme mates are kept). A single edge or a star is immediate directly. Thus \(r\le5\) means original graph diameter at most four, excluded by [2244, assertion 2][2244]. For \(r=6\), apply [3136] with the at-most-eleven hypothesis. For \(r\ge8\), use [3103, theorem item 2][3103] with the original forest and palette.

For \(r=7\), [3146] makes the number \(b\) of actual selected pivots between one and three in this putative failure, at all orders with the given palette. If \(b=1\), apply [3132]'s order-free theorem. If \(b=2\), apply the order-free eleven-distance corollary of [3137]. If \(b=3\), apply the order-free eleven-distance theorem of [3141D]. All these theorems concern the original tree and sites, not subsets obtained by deleting leaves. This exhausts the original tree orders. \(\square\)

This does not assert an automatic eleven-distance bound at orders beyond 24 and does not handle a graph with multiple edge-bearing diameter components.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3132]: https://github.com/blakestone-x/math/blob/c20cfbcc064bccdd1435dbf530fb44ca61c6793b/Erdos-132-convex-lattice/connected-seven-single-selected-pivot-3132/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3137]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/theorem.md
[3141D]: https://github.com/blakestone-x/math/blob/43a8d2dbbc817871d02ec5d3208349d7a8f5eef8/Erdos-132-convex-lattice/original-three-selected-seven-ledger-3141d/theorem.md
[3146]: https://github.com/blakestone-x/math/blob/0ce41e68e459c12f22cdd242f9be206381d3b172/Erdos-132-convex-lattice/seven-five-actual-below-gap-3146/theorem.md
