# Twenty-one planar sites: at most two diameter components without a selected seam (2689)

Let \(S\) be 21 distinct planar points. Call a realized positive distance *rare* if it occurs on at most 21 unordered pairs. Normalize the two largest distinct distances to \(D>1\) and one, let \(m\) be the minimum distance, and put
\[
                  w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A *cut* is a unit pair of diameter isolates. A *selected seam* is an isolate unit to two different diameter mates of a common point. Count only diameter components with an edge in \(h\).

**Theorem.** If \(h\le2\) and no seam is selected, there are two distinct rare distances. The same conclusion holds for \(h\le2\) if \(m\ge w\), without presupposing the absence of a selected seam. All claims are at order 21, with no imposed number of lengths, cut count, or pin condition. No strict-minimum case with a selected seam is asserted.

## 1. Original palette and budget

Assume failure. The public [2199][forest] reduction gives an acyclic diameter graph with three greatest distances \(D,1,d\), and \(1-d^2<D^2-1\). The diameter is rare and all other ranks occur at least 22 times. The 210 unordered pairs therefore allow at most ten ranks. The at-most-nine branch is already covered by [2563][one] for \(h=1\), and by [2564, item 1][two], [2570][once], [2572][twice] at \(h=2\) with zero, one, or two occupied jumps. Thus a failure here has exactly ten lengths, eight below one. The original successive ratios through one are at most two by [1319][gap]. This is a rank premise on the original points, not on any derived subconfiguration. In particular the 21-site local test [2598][f2] can now be used directly on the original \(S\).

Let \(a\) be the active population. An active site has a diameter mate. Let \(\beta\) count multiedge components, \(u\) the repeated advances (the intermediate leaves suppressed **solely** for the visible arc order), \(i\) isolates without a unit partner, \(r\) occupied jumps, \(c\) cut endpoints, and \(g\) cut components. For no cuts put \(c=r=g=0\). Let \(M,L,K\) be missing unit legs at unoccupied jumps, missing original switch marks, and missing cut arms, respectively. The original diameter word is [1964][word], and the incidence of cuts and their arms is [1960][ledger]. The original-unit count satisfies
\[
 N-n\le j-M+r-K-\beta-u-i-L-(g-r),                          \tag{1}
\]
where \(N=\mu(1)\), \(n=21\), and \(j\) counts noncut isolates with two active unit supports. Indeed \(a-\beta-u-2r-M-L\) counts the active marks (two per vacant jump and one per change of advancing row), \(c-g\) is the cut count, \(4r-K\) counts arms, and \(n-a-c-i+j\) upper bounds the final noncut supported isolates' contacts. In the no-cut case this is just the same original word switch/leg count with \(r=g=K=0\).

There are at least two inactive sites: the diameter forest has at most \(210-9\cdot22=12\) diameter pairs, so \(a\le12+h\le14\). The midpoint of two distinct inactive sites is strictly within all active unit disks. By [2255 §2][vis] the positive arcs occur in active order after suppressing exactly the intermediate fan leaves, and each junction is tight at precisely two consecutive visible centers. Thus every noncut double selects a gap, at most one per gap. Nonjump gaps are shared-pivot chords, prohibited under the no-selected-seam case of the theorem. At an occupied jump its two ordinary sides cannot be selected: their ends are separated by a cut in that jump, so two unit chords from a common noncut isolate cannot both properly cross that cut. Hence \(j\le2(h-r)\). No count on a 19-point subset or nine-slot exclusion of shared seams is being used in (1).

## 2. One nontrivial component

By [2244][small] the active connected tree has graph diameter at least five edges, with at least six vertices. With a cut, \(h=\beta=r=1\), \(g\ge1\) and \(j=0\); (1) then gives \(N-n\le0\), contradiction. Without cuts, \(a=6\) gives an actual bare six-vertex path. This is covered by [2293][six] at \(m<w\) and by [2265][weakone] at \(m\ge w\), both their stated original-order scopes. More generally [2265][weakone] at \(m\ge w\) and [2244][small] handle one component without needing a no-selected-seam hypothesis, with or without cuts.

In the remaining no-cut seam-free case, \(a\ge7\) and \(j\le2\). Equation (1) and \(N>n\) force \(j=2\), \(u=i=M=L=0\). The actual tree is therefore a bare path, all switches and both wrap legs are marked, and both ordinary wrap sides are selected. Read toward its terminal \(W=v_1\), with \(R=v_2,Z=v_3\), orienting the lift so the last single step advances the first coordinate. The exact parity calculation in [2563 §3][one] uses only this actual word, not its palette bound: if \((x_0,y_0)\) is the first cell of the half-period, the consecutive cells at wrap are
\[
       (Z,R)=(y_0-2,x_0+a-1),\quad
       (W,R)=(y_0-1,x_0+a-1),\quad
       (N,S_0)=(y_0,x_0+a).
\]
There are at least two advances in each row, so \(W,N,R,S_0,Z\) are strictly cyclic in this order. The opposite terminal partners \(N,S_0\) have path indices \(a,a-1\), or \(a-1,a\) in the other parity. Thus \(WN,RS_0\) span at least \(a-2,a-3\) path edges, and \(WZ\) spans two. They are below one because internal marks span three edges, and the only wrap marks are the crossed legs; \(ZN,ZS_0\le1\) since their spans are at least \(a-4\ge3\). The three prescribed diameters and two marked crossed legs are actual; the two selected doubles are low to one another and have just their designated supports. Exactly the seven named roles of [2598][f2] are present, contradicting the original 21-point palette and factor-two hypotheses.

## 3. Two nontrivial components

If both are stars, use [2215][stars]. Otherwise a nonstar is present and its retained path has at least four vertices. Indeed the intermediate fan mates are leaves and suppression retains both extreme mates at every pivot. A nonstar tree has at least two pivots, neither of which can turn into a retained leaf. The two original end cells are retained and the sets of their sites are disjoint.

**Neither vacant jump can be full** (two unit legs and two ordinary doubles). Read the nonstar into the test jump, reversing the original lift and exchanging its rows if required. Its last two actual cells and the next cell are
\[
                         (Z,R),\ (W,R),\ (N,S_0).
\]
They give \(WR=RZ=NS_0=D\) and the strict cyclic order \(W,N,R,S_0,Z\), even if \(Z\) is a suppressed mate for the separate visibility count. Here are the precise low-pair checks in both cut regimes.

* If the other jump is occupied, use a cut there to partition the hull into two chains. The pairs \(WN, RS_0,WZ\) lie within those chains, so are low. The candidate vacancy has no intermediate cut endpoints.
* If there is no cut, \(WZ\) is an original consecutive active side between mates, hence cannot be \(D\), and would violate strict diagonal sum against any diameter of the other component if it were unit: those two chords are disjoint and noncrossing and both cross-component diagonals are at most one. The ordinary sides \(WN,RS_0\) cannot be internal switches because their ends are in distinct components. They cannot be crossed legs of this jump. Nor can they be crossed legs of the other jump: each has an end at this terminal cell of the nonstar, whose sites are disjoint from the nonstar's other original terminal cell. Thus the original mark rule makes both low. This last argument does not assume uniqueness of the unordered component pair across jumps, which does indeed repeat when \(h=2\).

In either case \(ZN,ZS_0\le1\) across the two components. The two full crossed legs and the two actual selected doubles are precisely \(WS_0=NR=XW=XN=YR=YS_0=1\), with both doubles low to one another and to all other named roles. This is [2598][f2] on the original 21 sites. Consequently every vacancy contributes at most one to \(j-M\); every occupied jump contributes at most one to \(r-K\).

Equation (1) and \(N>n\) now imply \(\beta=1\), \(u=i=L=K=0\), \(g=r\). (Both jumps together contribute at most two, while the right-hand requirement is \(1+\beta+u+i+L+(g-r)\).) The only multiedge component is an actual bare path, the other a single edge. The path has at least five vertices: a four-vertex path with a disjoint star is already excluded by [2244 item 3][small]. This also shows no pin, from the original budget.

At \(m<w\) use the unbounded-population strict minimum test [2106 Theorem 1, case 1][minimum]. Here \(D<5/4\): choose the two disjoint terminal diameters of the long path and the single edge. At least two of the three projective gaps are cross-component, costing \(2\psi=2\arccos(1/D)\) each by exchanging heads. The other gap costs at least \(2\tau=2\arccos((1+1/D)/2)\): even for noninduced terminal edges the two exchanges cannot both be diameters, since that would create a cycle. Thus \(2\psi+\tau\le\pi/2\). At \(D=5/4\), \(\cos(2\psi+\tau)=(63-24\sqrt{19})/250<0\), and both angles increase with \(D\); hence the claimed strict scale. No two leaves share a diameter mate in a bare path of at least five vertices plus a separate edge. With \(i=0\) the cited theorem gives \(\mu(m)\le21\) whether zero, one, or both jumps are occupied.

For the \(m\ge w\) branch at \(h=2\), an actual selected seam cannot occur at all: its two supporting diameter mates have span strictly below one. To see the strictness, their rays from the pivot cross a diameter of the other component, so both supporting ends lie on one side of that external diameter. The connecting pair is disjoint and noncrossing with it; if the span were unit the two cross-component diagonals would have sum greater than \(D+1\) despite each being at most one. An extra diameter would make a triangle. For a span \(z<1\) the inward unit intersection is at distance \(\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w\) from the pivot (strict increase with \(z>0\)); the other unit intersection is outside the pivot's unit disk. Thus the no-seam budget above applies including \(m=w\). Without cuts, [2372][weaktwo] already gives rarity at ten lengths in this branch. With exactly one occupied jump, apply [2579, Theorem 1][bareone] to the actual bare path and edge. With both occupied, apply [2566][barefive] for a five-vertex path and [2278][barelong] for a path on at least six vertices. These two original-set results have **no palette premise**; the same precise split is stated in [2579 §6][bareone]. We do not use the nine-slot theorem [2572][twice] to conclude anything in the ten-rank case. Thus at least two lengths are rare in all claimed sectors.

This is an original-order synthesis and local F2 transfer. The explicit strict seam premise is not discarded, and no conclusion is made for \(h\ge3\) or unrestricted order 21. No new geometric computation or assumed 19-to-21 multiplicity transfer enters. The accompanying integer diagnostic is only a check of budget cases, terminal indices and the three-chord scalar guard.

Run **sha256sum -c 2689.sha256** and **python3 -IB verify.py | diff -u replay.txt -**. Source bytes at the indicated public commit are pinned in `sources.sha256`.

[gap]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[small]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[weakone]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[barelong]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[six]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[weaktwo]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/ten-label-two-diameter-components-weak-no-cuts-2372/theorem.md
[one]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/connected-nine-labels-all-orders-2563/theorem.md
[two]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-no-cut-and-multiedge-small-palette-2564/theorem.md
[barefive]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[once]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/one-occupied-jump-nine-labels-all-orders-2570/theorem.md
[twice]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/both-occupied-jumps-nine-distance-transfer-2572/theorem.md
[bareone]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[f2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
