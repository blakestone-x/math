# Two rare distances for every pair of diameter stars

Let $S$ be a set of $n\ge5$ distinct planar points. Suppose the entire diameter graph has exactly two nontrivial components, each a star with at least one edge. Other sites are isolated in the diameter graph. A realized distance is **rare** if it occurs on at most $n$ unordered pairs.

**Theorem.** There are two distinct rare distances. More specifically, if $n\ge19$ and at least one star has at least two leaves, normalize the second length to one and write $D>1>d$ for the top three ranks. If $1-d^2\le D^2-1$, then richness of rank two forces rarity of rank three. That rank-specific conclusion is not asserted for the other regimes.

**Proof.** The diameter graph is a forest, with at most $n-1$ edges, so the diameter is rare. The three largest distinct distances exist: the unique planar two-distance set of size five is the regular pentagon up to similarity, and no larger planar two-distance set exists, by [Erdős–Fishburn, Theorem 1](https://doi.org/10.1016/0012-365X(95)00153-N). A regular pentagon has a cyclic diameter graph. A one-distance planar set has at most three sites.

If both stars are single edges, use the [all-order pure-matching theorem 2072](../pure-diameter-matchings-all-orders-2072/theorem.md) for two rare distances. We make no rank-specific assertion here for the two-single-edge case.

For at least one star with at least two leaves and $n\ge19$, scale the second distance to one, and write $D>1>d$ for the top three ranks. Set $p=D^2-1$ and $\delta=1-d^2$. If $\delta>p$ then [2160](../all-high-deficit-diameter-forests-2160/theorem.md) gives two rare distances without a particular second witness. Suppose $\delta\le p$. If the second distance is rare we are done. Otherwise use the following three cases:
* No unit cut: [2197](../two-diameter-stars-no-unit-cut-2197/theorem.md).
* Exactly one occupied ordinary jump: [2210](../two-diameter-stars-one-occupied-jump-2210/theorem.md), on the original order $n$.
* Both ordinary jumps occupied: [2200](../two-diameter-stars-both-jumps-2200/theorem.md).

Here a unit cut is a unit pair with both endpoints isolated in the diameter graph. By the cut-order description of [1960](../unit-cut-diameter-component-ledger-1960/theorem.md), any such cut belongs to one of the ordinary jumps, and there are two ordinary jumps for the two nontrivial components. If there are cuts, one or both of these jumps are therefore occupied; if there are none, we are in the first case. All three low-deficit results give a rare third rank when the second is rich.

For $5\le n\le18$, the small-order proof spelled out in [2197's corollary](../two-diameter-stars-no-unit-cut-2197/theorem.md) does not use the absence of cuts: through order sixteen the distance-count and spectral exclusions use at least two diameter pairs, and at seventeen and eighteen deleting one pivot of each star removes all diameter pairs, with the same two-site extension test. That argument uses the [1937 classification inputs](../no-unit-cut-third-rank-1937/finite.md), including the indicated preprint results. Equivalently at $n=17,18$ one may use the repository's general theorems [992](../../notes/Fathom-proof-batch-2026-12-11-992utc.md) and [1013](../n18-complete-1013/theorem.md). The resulting rare witness is not necessarily rank three. $\square$

This is a synthesis for the stated topology, not a theorem for all two-component diameter forests. It is not a resolution of Erdős–Pach #132.
