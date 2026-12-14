# An actual selected seam is necessary beyond order 21 for up to two diameter components (2949)

Let \(S\) consist of \(n\ge22\) distinct planar sites determining at most ten positive distances. A realized distance is **rare** if it occurs on at most \(n\) unordered pairs of original sites. Normalize the largest two distinct distances to \(D>1\) and \(1\). Let \(h\) count the connected components containing edges in the original diameter graph. An active site is a diameter endpoint; all others are isolates. A **cut** is an actual unit pair of isolates. An **actual selected seam** is an isolate unit from two distinct diameter mates of one original pivot. Let \(m\) be the minimum distance and put \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

**Theorem.** Suppose \(h\le2\). If there is no actual selected seam, there are two distinct rare distances. The same conclusion holds when \(m\ge w\), without assuming absence of a seam. An arbitrary original number of cuts, pins, and intermediate fan leaves is allowed.

**Order-22 corollary.** If \(n=22\), the at-most-ten assumption in the theorem is unnecessary. Thus a putative failure on 22 sites with \(h\le2\) requires an actual selected seam and \(m<w\). This does not close that remaining branch or treat more than two original edge-components.

At order 21 these conclusions were already obtained in [2689][prior]. We transfer the original proof beyond that size by replacing its order-specific lower count of inactive sites with an independent strict-interior argument. The seven-site local F₂ theorem already permits any ambient population at least 21. No proof on a smaller counterexample, unsettled packet, or assumption on its rank multiplicities is used.

## 1. The original unit disks are strictly feasible

Suppose fewer than two distinct distances are rare. By [2199][forest] the original diameter graph is a forest, with top three lengths \(D,1,d\) satisfying \(1-d^2<D^2-1\). In particular \(D\) is rare, and every nondiameter length, including \(1\), occurs at least \(n+1\) times. Under the at-most-ten premise there are at most eight actual lengths below one; the ratios through one are at most two by [1319][gap].

If \(h=1\), [2244, case 2][small] excludes original graph diameter at most four, so there is an actual path of at least five diameter edges. Its first, third and fifth edges have six distinct endpoints. If \(h=2\) and both components are original stars (an edge counts as a star), [2215][stars] applies at every such order, irrespective of cuts. Otherwise some original nonstar tree has a three-edge path; take its two disjoint end edges and any diameter in the other component. Again there are three diameter segments with distinct endpoints. These cases also exclude every original branch with only two vertex-disjoint diameters that could otherwise remain in this argument.

Orient the three diameter directions modulo \(\pi\). One adjacent projective gap is at most \(\pi/3\). For its two segments choose representatives realizing that angle; their vector sum has length at least \(\sqrt3D\). Exchanging the heads of these two vectors preserves their sum. The exchanged edges cannot both be diameter edges, because together with the original two they would be a four-cycle. The sum of exchanged lengths is thus at most \(D+1\). Therefore
\[
                  \sqrt3D\le D+1,\qquad
                  D\le(1+\sqrt3)/2<\sqrt2 .
\]
The center of an axis-aligned bounding box of the original active vertices is within distance \(D/\sqrt2<1\) of every active center. This gives strict interior for the intersection of their closed unit disks, even if the count of original isolates does not itself certify interior. An actual cut, when present, still has its original two endpoints.

## 2. Original unit slots, with cut accounting

Suppress only strictly intermediate original true leaves to describe the visible center order. By [2255 §2][vis], with the strict feasibility just established, the remaining active circles each have one positive arc, no corner has three tight centers, and omitted leaf inequalities are strict. The arcs are in the same cyclic order as the visible centers: at an interior point of a positive arc, the unit vector from that point toward its tight center strictly exposes that center among the original active points. As the boundary normal turns, the tight centers rotate in their polygon order. Thus each actual noncut isolate with two active unit partners selects one junction of consecutive visible centers; there is at most one such site at that junction. An internal junction comes from the extreme mate chord at its original pivot, by the original diameter word [1964][word]. When there is no actual selected seam, only ordinary jump sides can be selected.

An ordinary jump is occupied if it contains an actual cut in its paired gaps. The cut-line result of [1960 §1][ledger] puts the two active ends of either of its ordinary sides strictly on opposite sides of that cut's line. A noncut double cannot use those two ends as supports: both unit pairs would meet the original cut properly, forcing both opposite ends to lie on the side opposite the double. Thus ordinary doubles occur only at vacant jumps.

For clarity, let \(a\) count the original actives, \(i\) original isolates without a unit partner, \(u\) omitted original intermediate fan mates, and \(\beta\) the number of edge-components with at least two diameter edges. Let \(r\) be the number of occupied jumps, \(c\) the original cut endpoints, and \(g\) the number of nontrivial cut components. Write \(M,L,K\) for the numbers of missing crossed active legs at vacancies, original unlike-switch marks, and cut arms respectively. Put \(j\) equal to the number of actual noncut double-supported isolates. If there is no cut use \(c=r=g=K=0\). There are \(h\) ordinary jumps. The original word and cut identity [1964][word], [1960 §§1–2][ledger] give
\[
 N-n=j-M+r-K-\beta-u-i-L-(g-r),\qquad N=\mu(1).       \tag{1}
\]
One can check the terms directly: there are \(a-2h\) single steps, with \(\beta\) first steps of multiedge blocks and \(u\) repeats that are not switches, and \(2(h-r)\) formal vacant leg seats. Subtract \(M,L\) for the two missing contributions. The actual cut graph contributes \(c-g\), the actual active-to-cut arms contribute \(4r-K\), and the other supported isolates pay \(n-a-c-i+j\). These are disjoint counts and \(g\ge r\). With no cut, the identical active and support counts alone give (1); no graph of hypothetical cuts is introduced. Every ordinary gap or leg in this argument is a seat in the original word, not an optional contact in the retained graph.

## 3. Connected branch without a selected seam

Here \(\beta=h=1\), since graph diameter at least five is already necessary. If any cut exists, \(r=1\); there are no vacant jumps, hence \(j=0\), and (1) gives \(N-n\le0\), impossible. If there is no cut, \(j\le2\). Strict unit richness in (1) forces \(j=2\) and \(u=i=M=L=0\). So the original tree is a **bare** path, both ordinary side double sites actually occur, and all original active marks are present. The case of six active vertices follows from [2293][six] at \(m<w\), or [2265][weakone] at \(m\ge w\), both on the original population.

For \(a\ge7\) we exhibit the actual seven F₂ roles, spelling out the terminal parity. Let \(V_1,\dots,V_a\) be the original bare path. Take \(W=V_1\), \(R=V_2\), \(Z=V_3\). Let \(N\) be the terminal vertex of the even-index row and \(S_0\) the terminal vertex of the odd-index row (this is one-based indexing). The even and odd rows are each in increasing path order around the strict active hull, up to reflection. Reading from \(W\) against this order if needed gives the strict cyclic order \(W,N,R,S_0,Z\). The two ordinary sides are \(WN,RS_0\), and the two actual closing marks are \(WS_0,NR\). The terminal indices are \(a,a-1\) in one order, so \(WN\) and \(RS_0\) span at least \(a-3\ge4\) original edges and are ordinary sides, not any permitted active unit mark. Also \(WZ\) spans two edges, so it is low, and \(ZN,ZS_0\le1\) since they span at least \(a-4\ge3\) edges. The triples \(WR,RZ,NS_0\) are actual diameters. The two original ordinary doubles \(X,Y\) have exactly the designated support pairs, as the visible disk junction has exactly two tight centers. Every other named pair is low: there is no cut, and no additional active support at those junctions. These are precisely the seven local hypotheses of the [2598 F₂ theorem][f2], which forbids them on the original \(n\ge22\) points with the ambient at-most-eight-low factor-two palette. It only needs fourteen further actual sites besides the seven anchors, not exact order 21 or richness on a chosen subset.

## 4. Two components without a selected seam

By §1 at least one original nonstar is present, otherwise [2215][stars] already finishes. Read that block into a proposed vacant jump. Let its last two **original** diameter cells and the following cell be
\[
                           (Z,R),\ (W,R),\ (N,S_0).
\]
The true original cyclic order is \(W,N,R,S_0,Z\), regardless of whether \(Z\) is suppressed from the separate visible order, and \(WR,RZ,NS_0\) are actual diameters. If the other jump is occupied, use one real cut there. Its two shores split the original active polygon into two strict chains. Both ordinary sides \(WN,RS_0\) of the vacant jump lie within chains (the vacant gap contains no cut endpoint), and \(WZ\) is a within-block advance, also within one chain. All three lengths are low by the actual cut-line comparison.

If neither jump is occupied, \(WZ\) is a true consecutive active side within the nonstar block. It is not diametral, and if it were unit it would contradict the strict diagonal sum against any diameter of the exterior component: the two chords are disjoint and noncrossing, while their cross-component diagonals are at most one. The lengths \(WN,RS_0\) cannot be internal switch marks because their ends are in different diameter components. Neither is a crossed leg of its own jump. Neither can be a crossed leg at the other jump, since the two terminal diameter cells of the original nonstar path have disjoint sites, even when its terminal fans contain intermediate mates. These ordinary sides therefore are low by the original unit mark rule. In both cut regimes \(ZN,ZS_0\le1\) across components.

If this vacancy had both unit legs and both real side double sites, then \(WS_0=NR=XW=XN=YR=YS_0=1\). The two actual \(E\)-doubles have exactly their indicated supports and do not form a cut because they are noncut isolates. Thus again all remaining named pairs are low and [2598][f2] applies to the full original set, with no weak minimum hypothesis. Consequently each vacant jump contributes at most one to \(j-M\); each occupied jump contributes at most one through \(r-K\). This reasoning is applied to each vacancy in turn, using the actual nonstar-facing end at that jump.

Since there are two jumps, (1) and \(N>n\) now imply \(\beta=1\), \(u=i=L=K=0\) and \(g=r\). The only multiedge component is an **original bare path**, and the other is a separate diameter edge. There are no original pins. The path has at least five vertices since [2244, case 3][small] excludes an original four-vertex path plus a separate star.

For \(m<w\), apply [2106 Theorem 1, case 1][minimum], checking its strict scale on the actual topology. Take the two disjoint original terminal diameters and the separate edge. The three projective gaps include two cross-component ones, each costing at least \(2\psi\), where \(\psi=\arccos(1/D)\), by exchanging heads. The remaining gap costs at least \(2\tau\), \(\tau=\arccos((1+1/D)/2)\), since both exchanges cannot be diameters in a forest. Thus \(2\psi+\tau\le\pi/2\). At \(D=5/4\) its cosine is \((63-24\sqrt{19})/250<0\), and both angles increase in \(D\), so \(D<5/4\). In a bare path of at least five vertices plus an edge, no two true leaves share a diameter mate, and the sibling premise of 2106 is vacuous. The lack of pins is the real original conclusion above. Hence the minimum is rare, with no cut restriction.

For \(m\ge w\), if there is no cut, [2372][weaktwo] applies at every \(n\ge21\) under the actual at-most-ten premise. With one occupied jump apply [2579 Theorem item 1][bareone], for the original bare path and separate edge with the original low deficit and rich unit. With both occupied, an original five-path qualifies for [2566][barefive], and a path on at least six vertices has original graph diameter at least five edges so [2278][barelong] applies. These are their all-order actual-cut scopes; no fixed-population result is used.

## 5. Weak minimum and automatic order-22 palette

If \(m\ge w\) without initially assuming no selection, a selected seam would have a true span \(0<x<1\). In the connected branch this follows from the original extreme-mate span in [2265 §1][weakone]: the unit disk of its isolate covers the whole actual mate arc, so the two named contacts must be the actual endpoints of that short covered arc. In the two-component branch any exterior diameter crosses both spokes, forcing the chord of their outer endpoints to be disjoint and noncrossing with the exterior diameter; strict diagonal sums against the two cross-component chords give \(x+D<2\). The actual inward intersection is the only one within one of the pivot and has displacement
\[
           \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w
\]
by strict increase in \(x\). This contradicts \(m\ge w\), so such a set is already seam-free. The weak branch is therefore covered with the same original \(h\), not by imposing a spurious new marked-pair condition.

Finally at \(n=22\), any putative failure with the stated component count has at least two original diameter pairs: with \(h=2\) this is immediate, and with \(h=1\) after [2244][small] there is an actual path of five original diameter edges. The diameter is rare by the original forest reduction and every nondiameter length has multiplicity at least 23. Eleven actual labels would require \(2+10\cdot23=232>\binom{22}{2}=231\) pairs. The at-most-ten hypothesis is thus automatic for precisely the stated order-22 transfer.

## Reproduction

    sha256sum -c 2949.sha256
    python3 -IB verify.py | diff -u replay.txt -

The companion diagnostic only verifies rational scale signs, original analytic seat-budget implications, and the bare connected parity index check. The separately published F₂ proof remains the original finite local antecedent, at its stated population and palette scopes. This is not an originality, formal-verification, external-peer-review, or unrestricted-order claim.

[gap]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[small]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[weakone]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[barelong]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[six]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[weaktwo]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/ten-label-two-diameter-components-weak-no-cuts-2372/theorem.md
[barefive]: https://github.com/blakestone-x/math/blob/8f8e9fd7b26a0de8159f43e8d7b2c5ec3fc615af/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[bareone]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[f2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
