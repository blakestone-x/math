# Two rare distances among any 22 planar points (3044)

**Theorem.** Let $S$ be any set of 22 distinct points in the Euclidean plane. There exist two different positive distances $a,b$ realized by $S$ such that each is realized on at most 22 unordered pairs of points of $S$.

A distance is **rare** here only if at least one original pair realizes it and at most 22 original pairs realize it. This proves the order-22 case of the two-distance question of Erdős and Pach. It does not assert the same conclusion at every order, give an asymptotic rate, or make a priority or external-review claim.

## Proof

Suppose a counterexample exists. There are at least two distinct distances, since three displacement vectors from one of four mutually equidistant planar points would have a positive-definite Gram matrix. Normalize the largest two distinct distances to $D>1$ and one. Let $m$ be the least positive distance, and let $w=\sqrt{D^2-1/4}-\sqrt3/2$. The original diameter graph has all sites as vertices and precisely the pairs at distance $D$ as edges. By [3023], it has exactly one component with edges, that component is a tree, and there is no unit pair between two original diameter-isolates (no actual cut). Thus its diameter distance is rare and every other realized distance has at least 23 original pairs.

In this tree, retaining the two original extreme mates in each diameter fan describes a path on $r$ vertices [1964]. Only original true leaves strictly intermediate in a fan are suppressed. In particular $r\ge2$ and the graph diameter of the original tree is $r-1$. For completeness, a suppressed leaf is attached at an internal vertex of the retained path: its pivot originally had both extreme mates and retains both. From an internal vertex indexed $j$ along $0,\dots,r-1$, the distance from an attached leaf to a retained vertex is at most $1+\max(j,r-1-j)\le r-1$. Two attached leaves at internal indices $j,k$ have tree distance $2+|j-k|\le r-1$, and the retained endpoint pair gives distance $r-1$. No original point is removed for geometric multiplicities.

The public cases exhaust the original retained order:

* **$r\le5$:** the unique edge-bearing component has graph diameter at most four, so [2244] (part 2) applies to the original set.
* **$r=6$ or $7$:** apply the respective order-22 corollaries of [2967] and [2957]. Both allow the original cut-free omissions and minimum.
* **$r=8$:** let $i$ count original diameter-isolates with no unit partner. If $i\le1$, apply the order-22 conclusion of [3032]; $r\ge8$ and $21\le22\le r+15$. For $i\ge2$ and $m\ge w/\sqrt2$, apply [3038]; its scope includes equality and all true omitted leaves. Otherwise $m<w/\sqrt2$. If a true leaf was suppressed, apply [3028]. With none suppressed, the graph on the fourteen original diameter-isolates formed by minimum-distance pairs is either connected or disconnected. Apply [3030] in the first case and [3041] in the second. These are the original short-minimum lemmas, and neither assumes the larger-minimum regime.
* **$r=9$ or $10$:** apply the original order-22 syntheses [3043] and [3035], respectively.
* **$r\ge11$:** there are at least $r-1\ge10$ original diameter pairs. If there were at least eleven distinct lengths, the diameter and ten other lengths would contribute at least $10+10\cdot23>\binom{22}{2}=231$ unordered pairs, a contradiction. With at most ten actual lengths, [3029, part 1] excludes these retained orders.

Every branch contradicts the original failure. The argument uses the whole set in all multiplicity assertions; some underlying lemmas transfer the existence of distinct labels from induced sets, not their multiplicities. ∎

Proof replay: `sha256sum -c 3044.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter verifies the structure of the direct-pin table; it is not a formalization of the geometric theorems listed there.

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2957]: https://github.com/blakestone-x/math/blob/93d0275c8a0e1433fbd6cac546113dfeb4182aea/Erdos-132-convex-lattice/order-free-original-retained-seven-no-cut-2957/theorem.md
[2967]: https://github.com/blakestone-x/math/blob/22682f687d9db374f03a305b7bd764c155a171ff/Erdos-132-convex-lattice/order-free-original-retained-six-no-cut-2967/theorem.md
[3023]: https://github.com/blakestone-x/math/blob/426e5fc106d8f3456f37f4dfa3178030f7b7e8ff/Erdos-132-convex-lattice/n22-connected-no-cut-reduction-3023/theorem.md
[3028]: https://github.com/blakestone-x/math/blob/dde5783d2eaa37139d59f97cd2ade5db16295749/Erdos-132-convex-lattice/n22-connected-decorated-p8-short-minimum-3028/theorem.md
[3029]: https://github.com/blakestone-x/math/blob/1f9f6c861171671022c611f8028186d8a83f47e5/Erdos-132-convex-lattice/induced-single-tree-windows-3029/theorem.md
[3030]: https://github.com/blakestone-x/math/blob/948ef820b5f1be243f24d7c7183dfc47c784d03c/Erdos-132-convex-lattice/n22-bare-p8-short-connected-inactive-3030/theorem.md
[3032]: https://github.com/blakestone-x/math/blob/5e7e1bc100aec75346bfb39f2694a596732dee57/Erdos-132-convex-lattice/connected-one-pin-matched-chord-3032/theorem.md
[3035]: https://github.com/blakestone-x/math/blob/bca7e4b14fc549875d0556cb441a7fa4f10111eb/Erdos-132-convex-lattice/n22-connected-retained-p10-complete-3035/theorem.md
[3038]: https://github.com/blakestone-x/math/blob/f766ad832b0fb9e142c0308743d9cbe758da7c7e/Erdos-132-convex-lattice/n22-p8-multipin-normal-3038/theorem.md
[3041]: https://github.com/blakestone-x/math/blob/3dc2ead57925c45661cb9a5313441e8235a7303f/Erdos-132-convex-lattice/n22-bare-p8-short-disconnected-complete-3041/theorem.md
[3043]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/n22-connected-retained-p9-complete-3043/theorem.md
