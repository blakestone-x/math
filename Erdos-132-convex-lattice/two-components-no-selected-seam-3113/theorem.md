# Paired cut arms and the two-component seam theorem through eleven distances (3113)

A realized distance is **rare** if its multiplicity on unordered pairs of the original set is at most the number of sites. Normalize the two largest distinct distances to \(D>1\) and \(1\). An **active** site is incident to a diameter; all other sites are called isolates. A **cut** is an actual unit pair of isolates. An **actual selected seam** is an isolate at unit distance from two different diameter mates of one original pivot.

**Theorem.** Let \(n\ge23\) distinct planar sites realize at most eleven positive distances. If their original diameter graph has exactly two edge-bearing components and no actual selected seam, there are two distinct rare distances. The distance-count hypothesis is unnecessary at \(n=23,24\).

Consequently any failure at these orders with two edge-bearing components must have an actual selected seam and
\[
 m<w:=\sqrt{D^2-1/4}-\sqrt3/2
\]
for the original minimum \(m\). No condition on the number of cuts, pins (isolates with no unit partner), intermediate leaves, or hull size is imposed. This does not treat a failure with a selected seam or settle either unrestricted order.

The key extra incidence is that the two terminal cut arms facing a single edge are themselves joined at their isolate ends by an **actual cut**. This gives an eighth anchor with no additional continuous parameter. The new chart has neither a weak-minimum floor nor the small-\(D^2-1\) restriction of [2400, Direct][2400]. In particular it handles the decorated weak-minimum residues of [3071] without a separate analysis of their omitted-leaf positions.

## 1. Reduction on the original set

Assume failure. By [2199] the diameter graph is a forest and the third distance \(d\) satisfies \(d^2>1-p\), with \(p=D^2-1\). The diameter is rare and every other distance has at least \(n+1\) pairs. At orders 23 and 24, twelve or more distinct distances would cost at least \(2+11(n+1)>\binom n2\) pairs. At most ten distances are covered by [2949]. Thus the actual strictly subunit lengths (called **low**) satisfy
\[
 m=\lambda_1<\cdots<\lambda_9=d<\lambda_{10}=1,\qquad
 \lambda_2^2\le(2+\sqrt3)m^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2\quad(2\le j\le9)
\]
by [1319] at each rich predecessor. In particular \(m\ge1/512\).

Without cuts use [2375] if \(m\ge w\), and [2433] if \(m<w\); the latter's exact eleven lengths and no-selection assumption both hold. Henceforth there is a cut. The two-star case is [2215], including a one-edge star. Let \(\beta\) be the number of components with at least two edges. It is one or two.

Use the original diameter cells ordered along the two active chains opened at a cut, as in [1960, §§1–2][1960] and [2949, §2][2949]. A step advancing both coordinates is a jump, including the wrap with swapped coordinates. There are two jumps. A jump is occupied if its two open gaps contain the ends of a cut. Let \(q\in\{1,2\}\) count occupied jumps, \(g\ge q\) the number of nontrivial cut components and \(i\) the number of pins. Within a block, a repeated advance of the same coordinate describes an intermediate true fan leaf; write \(u\) for the total number of such repeats. Missing crossed legs at vacant jumps, missing marks at unlike consecutive switches and missing occupied cut arms are counted by \(M,L,K\), respectively. Let \(j\) count noncut isolate doubles (two active unit partners). Then
\[
 \mu(1)-n=j-M+q-\beta-\{u+i+L+K+(g-q)\}.                 \tag{1}
\]
Indeed, for \(a\) actives and \(c\) cut endpoints the four unit counts are
\(a-4-\beta-u-L+2(2-q)-M\) active pairs,
\(4q-K\) arms, \(c-g\) cuts, and \(n-a-c-i+j\) remaining unit pairs. All are original counts, including when a shore contains just one cut endpoint.

By the support argument of [2356, §2][2356] and [2949, §2][2949], the noncut doubles are at junctions of consecutive visible active unit-disk arcs, at most one per junction. The cut midpoint supplies strict interior. Suppressing intermediate true leaves for this description leaves consecutive corners either between two mates of a pivot or at ordinary jump sides. The first kind is forbidden by hypothesis, not by a minimum estimate. At an occupied jump the two ends of a side lie on opposite sides of the cut line; both contacts of a noncut double would have to cross the cut, which is impossible. Thus \(j\le2(2-q)\). At \(q=1\), the score \(j-M=2\) means that both crossed legs are units and both sides carry actual noncut doubles, called a **full vacancy**.

No minimum-pair ledger is used: in particular no active–pin minimum is discarded and no bound on the supported population is assumed.

## 2. Two multiedge blocks

For \(\beta=2,\ m\ge w\) apply [3067] directly. Suppose \(\beta=2,\ m<w\). Equation (1) and strict unit richness give \(q=1,\ j=2\) and every debit zero. Take a nonstar immediately before the vacancy, reversing the cut-open order if needed and exchanging rows. Its last three real cells and the next are
\[
 (Z,T),\ (Z,R),\ (W,R)\longrightarrow(N,S).
\]
Indeed a nonstar has at least two internal steps, there is no repeat and the switch is marked, \(WT=1\). The cyclic active order is \(W,N,T,R,S,Z\) up to reflection. The same-chain lengths \(WN,RS,WZ,ZN,RT\) are low. Also \(WR+ZS<WS+RZ=D+1\) by the strict diagonal sum for the quadrilateral in order \(W,R,S,Z\); hence \(ZS<1\). The cross-component pairs \(TN,TS\) can be low or unit, not diameters.

These are exactly the original incidence checks of [3067], but here use **only** the strict local Mode 0 of [2433, §2][2433], not the global no-cut statement there or the weak chart of [2375]. The doubles \(X,Y\) on \(WN,RS\) have only their two indicated unit partners and no diameter. All other original sites are therefore low to both. Cuts among auxiliary sites do not affect the [Mode 0 verifier][2433v], which requires just these two low-contact conditions on each of at least fifteen auxiliaries. The scale \(3p<1\) follows from [2356, §3][2356]: two disjoint diameters from the nonstar, one from the other component, and a cut give the stated scale by head exchanges without a minimum hypothesis. The strict first-rank cap \(m<w\), nine low ranks, their growth and the top-low deficit have all been checked. The [zero-open replay][2433r] therefore excludes this vacancy.

## 3. A single edge and a nonstar: forcing the paired arms

Let \(\beta=1\). The other component is a single edge. A nonstar of graph diameter three is either a four-vertex path, covered by [2244, case 3][2244], or a double star with at least three pendants, covered by [2223] or [2217] for one or two occupied jumps respectively. Their deficit and richness hypotheses were checked in §1. Thus the nonstar has graph diameter at least four. The two terminal cells have disjoint endpoints: the visible block after suppression is a path of at least five vertices, and its extreme spokes remain the original terminal cells. In detail, suppressing only strictly intermediate fan leaves reduces the monotone cell block to alternating advances, hence to a path, and a removed leaf at an interior pivot cannot extend the distance to either end beyond the path's diameter. Two such leaves are at graph distance at most the path diameter as well.

If \(u=0\), this is an original bare path and a separate edge, covered for **either** minimum band by the no-selection alternative in the [2579 Corollary][2579], which allows one or both jumps occupied. Thus \(u\ge1\). In (1), \(q=2\) would now give \(\mu(1)\le n\). Hence
\[
 q=1,\quad u=1,\quad j=2,\quad M=L=K=i=0,\quad g=1.
\]
There is a full vacancy and every cut arm is present. In particular this conclusion was not inferred by assuming away pins.

Read the single edge \(WR\) first in the cut-open word and the first long-block cell \(NS\) next. Write \(X,Y\) for the respective noncut doubles supported on \(WN,RS\). Reflect to make \(W,N,R,S\) positive in cyclic order. The occupied jump ends at the single edge (with the coordinate swap at the wrap). Let \(Z\) be the last listed cut endpoint in the gap before \(W\), and \(T\) the last in the gap before \(R\), in forward hull order. Thus
\[
 W,N,T,R,S,Z
\]
occur in that cyclic order among the actives and cut endpoints, ignoring intervening sites. In particular \(W,R,Z\) is positive and \(W,R,T\) negative. Since \(K=0\), the opposite-gap terminal arms are \(RZ=WT=1\).

**Terminal cut lemma.** We also have \(ZT=1\). Indeed the two gap lists are nonempty and every listed endpoint belongs to an actual cut joining the lists. The cut cells are coordinatewise ordered in their forward orders, by the crossing property of [1960, §1][1960]. A cell using the last row and one using the last column must therefore include the joint last cell among them, or else they would be incomparable. This proves the assertion even on singleton shores. It is a statement about the actual cut graph, not about hypothetical available slots.

The resulting eight distinct sites have precisely the following high pairs:
\[
 WR=NS=D,\qquad
 RN=WS=WX=NX=RY=SY=RZ=WT=ZT=1.                         \tag{2}
\]
In fact \(WN,RS\) are low within the two chains. The only other possible active unit partner of a cut endpoint in this occupied gap is on the **opposite terminal cell** of the long block, disjoint from \(N,S\). This is the original cut-arm inventory of [1960, §2][1960], including the singleton-shore case. It also excludes units \(WZ,RT\). Neither cut endpoint has a diameter. The two doubles have no further unit or diameter partners. Thus all unlisted anchor pairs and all contacts of further sites to \(X,Y\) are low.

## 4. The eight-site obstruction, without a minimum band

Under the palette conditions of §1, (2) and the indicated orders are impossible on at least 23 sites. Here is the exact test, adapted from [2400][2400v] but with the additional forced anchor \(T\), no cap on \(p\), no \(w\)-floor, and no circle-enumeration filter.

Set \(x=WN,\ y=RS,\ z=WZ\), \(F(t)=\sqrt{1-t^2/4}\), \(H=F(x-y)\), and let \(J\) be positive quarter-turn. In the frame along \(WN\) with origin \(W\), subtracting squared distances places \(R,S\) at first coordinates \((x^2+p)/(2x),(x^2-p)/(2x)\) with equal positive heights. Hence \(xy=p\), their height is \(H\), and their first coordinates are \((x+y)/2,(x-y)/2\). In this frame the two doubles are
\[
 X=(x/2,F(x)),\qquad Y=(x/2,H-F(y)).
\]
The other choices violate \(RX<1\) or \(WY<1\), since \(H,F(x),F(y)\ge\sqrt3/2\).

Now take \(W=(0,0), R=(D,0)\), so \(D=\sqrt{1+xy}\). The unit vector along \(WN\) is \(e=((x+y)/2,-H)/D\). With \(C=S-R,\ B=X-R\) the formulas become
\[
\begin{aligned}
 N&=xe,\quad C=-ye,\quad B=y\left(-e/2+\frac{y-2x}{4(F(x)+H)}Je\right),\\
 Y&=(x/2)e+\frac{x(2y-x)}{4(H+F(y))}Je.
\end{aligned}
\]
For \(\nu=p/z\) put
\[
 r=\frac{((z+\nu)/2,F(z-\nu))}{D},\qquad
 Z=zr,\qquad T=Z/2-F(z)Jr.
\]
Indeed \(RZ=1\) gives \(2R\cdot Z=z^2+p\), and \(Z\) lies above \(WR\). Thus \(r\) is the unit vector along \(WZ\). The two intersections with \(WT=ZT=1\) are \(Z/2\pm F(z)Jr\); the plus choice is above \(WR\) since both coordinates of \(r\) are positive. Require \(T\) below \(WR\). The triangle inequality gives **\(z\ge D-1\)** irrespective of \(m\), so \(0<\nu\le D+1<3\) as \(p=xy\le1\). It is not necessary to assert \(m\ge D-1\).

The fifteen forced low squares, after omitting repeated entries, are represented by
\[
\begin{gathered}
 x^2,\ y^2,\ z^2,\ |B|^2,\ |Y|^2,\ 1-p-2B\cdot Y,\\
 |Z-N|^2,\ 1-p-2C\cdot Z,\ 1-p-2B\cdot Z,\ |Y-Z|^2,\\
 |T-R|^2,\ |T-N|^2,\ |T-S|^2,\ |T-X|^2,\ |T-Y|^2 .
\end{gathered}
\]
Here \(RX=SX,\ WY=NY\); the dot-product forms are \(XY^2,SZ^2,XZ^2\) from \(WX=WS=RY=RZ=1\). A sixteenth interval \([1-\overline p,1]\) covers \(d^2\).

### Exhaustive test

1. Cover \([1/512,1]^3\) for \(x,y,z\) by simultaneous midpoint bisection with shared boundaries through depth 16. Use closed outward intervals. Clip \(\nu\) to \([0,3]\), reject \(T\) strictly above the horizontal axis, and intersect each low slot with \([1/262144,1]\), rejecting empties. There is no upper or lower cutoff on \(p\) beyond its formula.
2. Sort slots by increasing upper endpoint. Starting with no stabs, if the last stab does not reach the current lower endpoint, append stabs until it does. Each is at most the current upper endpoint: take that endpoint for the first, the smaller of that endpoint and \(3733/1000\) times the last (rounded upward) for the second, and likewise with factor four thereafter. The \(j\)-th stab dominates the true \(j\)-th low square. Indeed whenever a new stab is needed the preceding true squares are below the current interval, so the next true square is at most the current upper endpoint and obeys the rank growth bound. This also holds for intervening advances. Reject a tenth stab, or a last stab at index \(j\) which even after \(9-j\) further factors of four cannot reach \(1-\overline p\).
3. From depth nine choose a strictly disjoint sublist greedily by earliest upper endpoint. If it has \(k\) intervals, index \(s\) from zero has true rank at most \(10-k+s\). Dividing its lower endpoint by \(4^{9-k+s}\) rounded downward gives a lower bound for \(m^2\). Take the maximum over the list and \(1/262144\), denoted \(m_0^2\).
4. Every other site lies in \([-2,2]^2\) by its distance to \(W\). Cover this square by dyadic quartering. Intersect the admissibility tests for squared distances to the eight anchors with the bounds \(m_0^2,D^2\), rejecting strict violations. Add the contacts to \(X,Y\) and any other forced-low contacts to the sixteen slots and rerun step 2. Any possible high contact to another anchor may instead be omitted. Unrelated auxiliary sites need not use a common choice of ranks in this relaxation.
5. Merge a surviving square into a previous covering rectangle only if the resulting bounding rectangle still has diagonal strictly below \(m_0\). Otherwise, when its side is below \(m_0/16\), start a new such rectangle, subdividing further if necessary. Each rectangle contains at most one true auxiliary. Reaching fifteen rectangles or exceeding 5,000 visits is inconclusive, retaining the parameter box. Only a complete cover with fewer than fifteen rectangles rejects, since \(n-8\ge15\).

Endpoints use the grid \(2^{-34}\); signed 128-bit products over all four endpoint pairs, arithmetic right shifts for floors, negated floors for ceilings, and positive reciprocal bounds with an extra upper grid unit provide outward arithmetic. Square-root seeds are corrected by integer comparisons before adding one upper unit. Negative lower endpoints of squared quantities and radicands may be clipped to zero since all exact inputs under consideration are real. All denominators are positive; the tested executable retains its assertions.

The [checker](verify.cpp) gives 66,451 bound, 413,075 stabbing and 10,489 population rejections, with **zero** remaining boxes. This proves the paired-arm obstruction and finishes the original two-component no-selection theorem.

Finally, a selection at \(m\ge w\) is impossible here, by the two-component comparison of [2949, §5][2949]: a mate chord has span \(x<2-D<1\) by strict diagonal sums against a diameter from the other component. The only possible unit junction within one of the pivot has displacement \(\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w\). This gives the claimed necessary strict band.

## Reproduction

    sha256sum -c 3113.sha256
    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The [source roster](sources.tsv) pins all direct dependencies. The [patch](from-2400.patch) applies to the pinned [2400 source][2400v] using `patch -o rebuilt.cpp original.cpp < from-2400.patch`, then `cmp rebuilt.cpp verify.cpp`. For the imported strict terminal chart compile [2433 source][2433v] separately by the same compiler command and compare its output against [2433 replay][2433r]. These are exact computer-assisted arguments, not a formal proof or an external-review claim.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2217]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-double-star-star-both-jumps-2217/theorem.md
[2223]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-components-double-star-star-one-jump-2223/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2356]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2375]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md
[2400]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/theorem.md
[2400v]: https://github.com/blakestone-x/math/blob/8a35690df1f5c0a9b739195faa91324ded533f3b/Erdos-132-convex-lattice/eleven-label-weak-cuts-two-terminal-defects-2400/verify.cpp
[2433]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/theorem.md
[2433r]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/replay.txt
[2433v]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-two-components-strict-no-shared-seam-2433/verify.cpp
[2579]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[3067]: https://github.com/blakestone-x/math/blob/346a7394272b9006937637a3cc40cf8960e8a91d/Erdos-132-convex-lattice/two-multiedge-weak-cut-3067/theorem.md
[3071]: https://github.com/blakestone-x/math/blob/261c98b1da250c9da8f0b001be4c920b9a0e05bc/Erdos-132-convex-lattice/edge-long-path-weak-cut-3071/theorem.md
