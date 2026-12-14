# One diameter component with at most nine lengths, at every order from nineteen

Call a positive distance **rare** on \(n\) distinct planar sites if at most \(n\) unordered pairs realize it. A *cut* is a pair of diameter isolates at the second-largest distinct distance.

**Theorem.** Let \(n\ge19\) distinct Euclidean plane points determine at most nine positive distances. If their diameter graph has just one component containing edges, then they determine two different rare distances. No minimum gap, cut condition, or assumption of full support is imposed.

**Corollary.** Twenty distinct planar points whose diameter graph has just one nontrivial component determine two different rare distances, with no hypothesis on their number of distances.

This is a connected-component theorem and does not assert the unrestricted twenty-point case. The proof extends the local seven-site exclusion [2302][local] through a nine-rank palette, independent of the nineteen-site wrap packet. The result uses published computer-assisted local inputs; the deductions here are analytic.

## 1. An inactive population without an order-specific search

Suppose there is a failure. The diameter graph is a forest and at least three distinct lengths exist by [2199][forest]. Since the active graph is connected, if \(a\) denotes its diameter endpoint count, its diameter multiplicity is \(a-1\) and is rare. Every other length therefore occurs on at least \(n+1\) pairs. Normalize the second-largest to one and write \(D>1\) for the diameter. Equation (1) of the local test [2302][local] is satisfied: there are at most seven low lengths below one, and [1319][gap] gives ratios at most two going up through the unit rank. Pad with halvings at the bottom if necessary. The heights of points on hull sides do not count as additional strict hull vertices.

Let \(H\) be the strict hull size. Altman's bound and odd equality theorem, stated in [Fishburn, Theorem 1][fh] and [Amit–Claude, Theorem 9][ac], give \(\lfloor H/2\rfloor\le9\), hence \(H\le19\). Every active is strictly exposed by the tangent to the diameter disk at a mate, so \(a\le H\). If \(n\ge21\), this already gives at least two inactive sites.

If \(n=20\) and \(H=19\), the odd equality case makes the hull a regular nineteen-gon. Let its circumradius be \(R\), its center \(O\), and \(q\) the additional point. For \(q\ne O\), a circle centered at \(q\) meets the hull circle in at most two points: subtraction of the squared circle equations gives a nonconstant affine linear equation, and a line meets a circle at most twice. Thus at least \(\lceil19/2\rceil=10\) different distances occur from \(q\) to the vertices. For \(q=O\) there is a radius \(R\), not one of the nine old chords: for \(1\le k\le9\), \(2R\sin(\pi k/19)=R\) would give \(\pi k/19=\pi/6\) by strict increase on \((0,\pi/2)\), impossible. Either case contradicts the palette. Thus \(H\le18\) when \(n=20\).

For \(n=19\), if \(H=19\) its regular polygon already has nine distances each on nineteen pairs (or use the cycle theorem in [2199][forest]). If \(H=18\), the convex distance bound forces exactly nine lengths in the whole set. The diameter count satisfies \(a-1+8\cdot20\le171\), so \(a\le12\). If \(H\le17\), use \(a\le H\). Therefore in every remaining case there are at least two diameter isolates. The proof uses no nineteen-site exact eight-distance elimination.

By [2244][small], we can assume \(a\ge6\) and the connected tree has graph diameter at least five edges. If \(a=6\) this makes it a bare six-vertex path. Without a cut that path is already excluded for all \(n\ge19\) by [2293, corollary][six] (its strict \(n\ge20\) theorem and [2265][weak] at \(m\ge w_*\); [2249][six19] at nineteen). We do not apply the no-cut corollary when there is a cut.

## 2. The only possible double contacts

An inactive site with unit partners and no cut partner is called supported, and a supported site with two active unit contacts is a double. All unit partners of such a site are active. The intersection of the active unit disks contains the midpoint of two distinct inactive sites strictly, hence has interior. By [2255, §2][arc], there are no triple tight points, each positive tight arc is connected, and precisely the strictly intermediate fan mates are invisible centers. At a boundary contact the reversed outward normal strictly exposes its center among the centers; the tight arcs therefore occur in cyclic center order. A double selects a gap between two consecutive visible centers.

Use the actual half-period word of [1867][word], with a *jump* a simultaneous advance of both coordinates. In identical single-step runs the unchanged coordinate is a pivot and the progressing coordinate lists its mates; removing only intermediate mates retains the extremes and suppresses exactly the repeated single steps. The retained tree is a path by [1964, §3][matching]. Each retained internal gap is a seam between two mates of a pivot. The other gaps are the original jump shores, unchanged by that suppression. Each selected seam would give a configuration in the palette of [2541][seam]: the span between the two mates is at most one, since an extra diameter between them would be a triangle. That local result allows at most eighteen points, contradiction. Thus only jump shores can have a double, with at most one per gap in the visible polygon of at least three centers.

### When there is a cut

By [1960, §§1–2][ledger] there is one jump and it is occupied. An actual cut through its shores strictly separates the two active ends of either shore. A double at that shore would have both its unit segments cross the cut but would have both supports on the same side of its line; this is a contradiction. Hence there are no doubles.

In the original-set identity of [1960][ledger] the occupied-jump count is one, the multiedge-component count is one, the double count is zero, and the cut graph has \(g\ge1\) components on its endpoints. With \(i,u,k\) the nonnegative counts of unsupported sites, repeated singles and missing slots, respectively, the unit count \(N\) satisfies \(N-n=1-g-i-u-k\le0\). The unit length is rare, contrary to failure.

### When there is no cut

We have already handled \(a=6\), so \(a\ge7\). In the actual unwrapped half-period word [1867][word], the number of shifts is \(a-1=s+r\), and \(a=2s+r\), where \(s\) and \(r\) are the simultaneous and single step counts. Thus \(s=1\), with \(a-2>0\) singles in the sole block. The active marks can occur only at the two crossed legs of the closing jump or at the opposite corners of the switches of unlike singles. There are \(a-3-u\) switches; hence the active unit count is \(a-1-u-k\) with \(k\ge0\) missing slots. No unit pair joins inactive sites. If \(j\) is the double count there are exactly \(n-a-i+j\) active–inactive unit pairs on the original set. Section 2 gives \(j\le2\), since only the two ordinary jump sides can be selected. It follows that
\[
                  N-n=j-1-i-u-k\le1 .
\]
Unit richness forces \(j=2,\ i=u=k=0,\ N=n+1\). There are no pruned mates, the original tree is a bare path, both consecutive jump sides are selected, both crossed legs are marked, and every internal switch is marked.

## 3. The long path gives the local obstruction

Write the path as \(v_1=W,v_2=R,v_3=Z,\ldots,v_a\). Read toward the \(W\) end, choosing the half-period orientation with the last single step advancing the first coordinate. As the block alternates, its cells are \(e_{a-1},\ldots,e_1\), where \(e_j=(v_j,v_{j+1})\) for odd \(j\) and the reversed pair for even \(j\). Let \((x_0,y_0)\) be the first lifted cell of this block. The next half-period begins at \((y_0,x_0+a)=(N,S)\), while the closing cell is \((y_0-1,x_0+a-1)=(W,R)\) and the previous one is \((y_0-2,x_0+a-1)=(Z,R)\). These are the actual cells after orientation exchange at wrap. Because \(a\ge7\), there are at least two single advances in each coordinate. Consequently the lifted indices satisfy \(W<N<R<S<Z+a\), giving the strict cyclic order \(W,N,R,S,Z\).

The terminal partners \(N,S\) have path indices \(a,a-1\) for even \(a\), and \(a-1,a\) for odd \(a\). Hence the graph distances \(WN,RS\) are at least \(a-2\) and \(a-3\), respectively, and \(WZ\) has graph distance two. A unit mark at an internal switch joins vertices of graph distance three, and the only other marks are the two jumped legs \(WS,NR\). Thus \(WN,RS,WZ\) are low. Also \(ZN,ZS\le1\) since their graph distances are at least \(a-4\ge3\). By saturation \(WR=NS=RZ=D\), \(WS=NR=1\). The two distinct selected doubles give \(XW=XN=YR=YS=1\). They have exactly these active supports, no diameter partners, and \(XY<1\) since there is no cut. Thus there are no additional high pairs among the measured seven beyond the optional \(ZN,ZS\le1\).

Choose **any twelve** from the \(n-7\) remaining sites. On this nineteen-site subset, the measured seven still have the same ranks, the diameter \(D\) and unit length are realized there, and all distances remain in the allowed nine-slot palette even if some slots become unoccupied. None of their multiplicities on the subset is used. [2302, Theorem 1][local] is a local seven-site obstruction that allows all palette ranks at the other twelve sites and has no separate scale or minimum restriction. It excludes this configuration and proves the theorem.

Finally, if a twenty-site set with one nontrivial component were a failure and had ten or more lengths, its forest diameter is rare, so nine nondiameter ranks already require \(9\cdot21=189\) of the 190 pairs. Ten ranks is the only possible count above nine, and there is exactly one diameter pair. It has two active endpoints, excluded by [2244][small]. Hence at most nine lengths occur, and the theorem applies. This proves the corollary.

The optional diagnostic replays the exact parity decoder and hull/count arithmetic. Run **python3 -IB verify.py** and compare [replay.txt](replay.txt).

[fh]: https://doi.org/10.1016/0925-7721(94)00020-V
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[small]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[six]: https://github.com/blakestone-x/math/blob/b3b860e28e1577435edffe9fee6c74677cb798e0/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[six19]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[weak]: https://github.com/blakestone-x/math/blob/80a05b8b122e08c8e101bdc3db31378aa12fe319/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[word]: https://github.com/blakestone-x/math/blob/3b8e5f03d4b62b62ed6b30e83f6a4e6c19a5abc2/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[local]: https://github.com/blakestone-x/math/blob/f039c2b78563d01eeba5711043a8f6de28d99530/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
