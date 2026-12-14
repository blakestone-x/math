# The original connected retained eight-path with an actual cut at order 22 (2980)

**Theorem.** Let \(S\) be 22 distinct planar sites, and normalize its two greatest distinct realized distances to \(D>1\) and one. Suppose its original diameter graph, apart from isolates, is one tree whose extreme-mate reduction retains a path on eight vertices. If some original unit pair joins two diameter-isolates, then two distinct realized distances each occur on at most 22 unordered pairs of \(S\).

Only original true leaf mates strictly between the two extreme incident partners of their pivot are suppressed in describing the retained path. No original count is changed. There is no palette, pin, decoration or cut-count hypothesis within this sector. The statement makes no claim without an actual cut or beyond the original retained-eight sector.

## 1. Original ledger, scale and local supports

Assume failure. By [2199] the diameter is rare, the other ranks all have at least 23 unordered pairs, and the third-largest length \(d\) satisfies \(d^2>1-p\), with \(p=D^2-1\). There are at least seven true diameter pairs, so at most ten distinct lengths: otherwise \(7+10\cdot23>231\). Put
\[
   m=\min_{X\ne Y}\lvert X-Y\rvert,\quad \sigma=D-1,\quad
   w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w .
\]

The cut-open lifted word of [1960] has six full retained internal turns, each the sum of a group of consecutive original turns in one fan. Different consecutive groups alternate. Omitted leaves contribute the original straight-step defect \(u\); there are \(8+u\) actives, \(14-u\) isolates, and five available true original switch marks, each using the two bordering raw turns rather than a reduced three-step substitute. The actual cut occupies the only ordinary closing jump. The six retained turns are in \((0,\pi/3)\) because the two extreme mates at each retained pivot lie on the same side of an actual cut and have chord strictly below one. Each adjacent turn pair satisfies \(H(x,y)\ge p\) for
\[
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2),
\]
since its original three-edge endpoint chord is not a diameter in the induced retained path. The log-sine and AM–GM estimate of [2254, §1] gives \(xy\ge\tau^2\) for \(\tau=\arccos((D+1)/(2D))\). Pair the six full turns successively; their sum is at least \(6\tau\). In the genuine half-period from a chosen original cut, the two cut-to-terminal angles are each at least \(\gamma=\arccos((3-D^2)/(2D))\), by exchanging heads and using the unit upper bound on the exchanged cut-to-active lengths. Hence \(6\tau+2\gamma\le\pi\). By the exact rational comparisons in [scales.py](scales.py),
\[
                              D<1.11,\qquad w<.125 .
\]
This ceiling does not need a selected seam or any special disk support.

An omitted original leaf cannot be a unit support of an isolate: the isolate's unit disk contains both extreme mates and strictly contains their intervening open short arc on the pivot's \(D\)-circle. Every retained unit disk contributes a positive boundary arc in the intersection by the local outside-witness proof of [2249, §1], applicable since \(D(D-1)<1\) and the midpoint of the two actual cut endpoints supplies strict interior. Consequently a noncut two-support isolate has consecutive retained centers as supports; its two unit segments cross the chosen actual cut, so both supports are on the same shore. The two ordinary shores at the occupied jump supply no such doubles. The remaining possible pairs are exactly the six internal seams. The near circle intersection is the only admissible selecting point; at a mate span \(z\in(0,1)\) its displacement is
\[
                 q=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\in(\sigma,w).
\]
Since the near point is inside the angle of both spokes, no cut through it can cross both length-\(D\) spokes. Different selected pivots give distinct noncut doubles by the two-support restriction of [1867] and [1960]. Thus if \(j\) counts these actual selectors, \(i\) counts pins, \(g\) counts true cut components, and \(k\) counts missing original switch marks and missing arms, the original identity gives
\[
             \mu(1)-22=j+1-g-i-k-u,\qquad
             6\ge j\ge g+i+k+u,\quad g\ge1.
\]
In particular \(u+i\le5\), some actual seam exists, and \(m<w\). By [2946] exactly ten original distances occur and every true shift is \(>1/13\), hence \(D>1.0673\). Public [2962] proves the no-pin sector for original retained order at least eight even with cuts, so we may assume \(i\ge1\) everywhere below.

## 2. The strict short band and the four-pin equality test

By the local pointwise comparisons in [2106, §1], every active pair of length at most \(w\) consists of two true sibling leaves. A minimum sibling gap must be consecutive on that short fan arc; each retained pivot can have at most one retained leaf mate, hence in total at most \(u\) such gaps occur. Put \(B=14-u-i\), the number of original supported isolates, including those supported only by an isolate. Their strict exposure by their unit-support disks and the local normal arguments of [2249, §2] show that supported minimum pairs are polygon sides, each pin has at most three supported minimum neighbors, and the pins attaining three are independent in the pin minimum graph. The required scale \(D+3m<1.485<\sqrt3\) holds. These are local assertions preceding the fixed-order counts in that source.

If \(m<\sigma\), a mixed minimum would make an isolate exceed one to an active's diameter mate, impossible. For \(i\le3\) the pin-contact bound \(G_1=3,G_2=6,G_3=10\) follows from that independence property by charging each internal pin edge once and debiting a deficient pin at each vertex of a cover. For three pins with \(e\) internal edges the number of deficient vertices is at least \(\max(0,e-1)\). Hence \(\mu(m)\le u+B+G_i=14-i+G_i\le21\).

For \(i=4\), \(B=10-u\le10\), and both ends of an actual cut are supported. Neither boundary route joining them can consist entirely of minimum sides: each route has at most nine edges and \(9m<9\sigma<.99<1\). Thus \(B\) contributes at most \(B-2\) minimum sides. Let \(e\) and \(\kappa\) be the number of pin–pin minimum edges and their graph's minimum vertex-cover number. There are at most \(12-\kappa\) pin–supported pairs, at most five pin–pin edges, and \(e-\kappa\le3\) with equality only for \(K_4\) minus one edge. Consequently
\[
                    \mu(m)\le u+B-2+12+e-\kappa\le23 .
\]
The threshold 23 forces equality in all these bounds. The two pins having three contacts with \(B\) are the unique independent pin pair, the apices of two equilateral triangles sharing the other pins as their base, so their separation is \(\sqrt3\,m\).

For explicitness, put the base horizontal. At the upper apex the two known pin rays have arguments \(-120^\circ,-60^\circ\). Its three supported-contact rays are in the closed upper semicircle and separated by at least \(60^\circ\); hence they lie in the ordered intervals \([0,60],[60,120],[120,180]\) in degrees. A supported site's outward normal strictly prefers its own radius-\(m\) contact ray over any of these other contact rays: expand its unit-support disk inequality on the two isolate endpoints. Thus the first and last contact normals lie strictly in the angular ranges \((-30,90)\) and \((90,210)\), from the consecutive-ray bisectors. Their angular difference in that lift is less than \(240^\circ\); any containing arc shorter than \(120^\circ\) must pass through \(90^\circ\). At the lower apex the identical argument requires \(270^\circ\). But the six normals are pairwise at smaller angle below \(120^\circ\), since their points are separated by at most \((2+\sqrt3)m\) and \(D+(2+\sqrt3)m<\sqrt3\) in this strict small scale. Such directions lie in one arc shorter than \(120^\circ\) (lift about any direction, then compare extremes). It cannot contain both \(90^\circ\) and \(270^\circ\). This re-establishes the local rhombus obstruction of [2749, §2] at the new exact equality rather than carrying over an order-21 estimate.

If \(i=5\), the original unit identity forces \(u=0,j=6,g=1,k=0\). This is the bare path with all six selected seams and all five **actual** switches marked. The alternating two-full-angle chart in [2749, §4] measures just these original vertices and selected sites: it has no common-minimum or population requirement. Its verified 3,185 boxes rule out this full roster at either order. This chart also harmlessly covers the same active/selected geometry at smaller pin counts. Thus \(m<\sigma\) is completely excluded.

## 3. The normal membership conditions at order 22

Now \(m\ge\sigma>w/\sqrt2\), so [2946] identifies every selected shift with \(q=m>\sigma\), and all selected retained turns agree. The equality \(m=\sigma\) cannot fail. No other short rank is presumed. The original bound on one mixed minimum per active follows from the strict \(30^\circ\) mate cone at all radii no larger than \(w<\sqrt p\), as in [2106, §1].

At this scale \(B\le14\). A full supported minimum cycle would put the two ends of an actual cut on two routes each with at least nine links since \(m<w<.125\). It would require at least 18 sites, impossible. Therefore there are at most \(B-1\) supported minimum pairs. For \(i\le2\), pin–supported and pin–pin contribute at most \(3i\) (if the two pins are adjacent, at least one loses a third supported hit). Writing \(r\) for the number of mixed minimum pairs (including an active paired with a pin), we obtain the original-count inequality
\[
       23\le u+r+(14-u-i)-1+3i,\qquad r\ge10-2i .
\]
For a genuinely bare row whose pin ceiling is one, there is exactly one pin because the no-pin sector was already closed. Then \(r=8\) and all \(B-1\) possible supported minimum boundary sides actually occur, giving one minimum path through all supported isolates. These are exactly the old bare-one-pin incidence, all-active minimum and connectivity filters at the new population.

For the full normal atlas use the six-group compositions, actual selected subsets and original five switch bits of [2749, §§4–5]. Its pin ceiling \(I_{\max}=j-1-u-(5-\ell)\), where \(\ell\) is the number of marked switches, is unchanged. The actual marked adjacent raw turns satisfy the complementary involution; the marked-word parity and reflection compression and the directed geometry describe the same original mandatory role list. An \(I_{\max}=0\) roster cannot occur because [2962] handles it. We keep the old extra zero-pin chart subset byte-for-byte as redundant computations; no claim that its separate order-21 sibling predicates follow at order 22 is needed. Every remaining actual failure has \(i\ge1\), at most its chart ceiling, and no sibling predicate added by that code. For its normal \(I_{\max}\le2\) rows the weakening \(r\ge 10-2I_{\max}\) is valid; if \(u=0,I_{\max}=1\), the actual supported path above justifies the connectivity check.

For eight pinned low radii, the first genuine selected pivot/near point gives an original radial pair. The local identity of [2695, §1] gives \(UW>YW\) for any remaining isolate \(W\), and \(UW-YW\le q\) by the triangle inequality. As \(Y\) is noncut, \(YW<1\). Signed two-circle slots therefore enclose every remaining original site, with actual distinct sites never needing the same signed slot. The original measured sites include all original actives and the real selectors. Remaining isolates form a compatible clique of size \(N=22-\#\text{measured}\), including an actual cut. Proper coloring and degree peeling are conservative. In the bare-one-pin path test, all original supported unmeasured sites (at least \(N-1\)) lie in the eligible minimum component of the selected sites, including any support supplied only by an actual cut. Per-rank class maxima bound original unmeasured and measured pairs by the same conservative formula as [2749, §5]; the floor is 23. All [1319] rich-rank bounds apply to actual original levels. No optional test is used before exactly eight low intervals are pinned, and check caps report open rather than reject an unresolved box.

## 4. Exact transfer and replay

Only the original unmeasured population \(N\), the per-rank floor, and the displayed order in the normal source header are changed from the pinned [2749] sources. The small unequal-shift checker is identical to that original local source; no size assumption enters. The [source diff](source-delta.diff), [antecedents](antecedents.tsv), and [summary](summary.txt) give exact provenance. Cold replays close 3,185 small-case boxes and all 2,546 normal charts (1,425,286 boxes), zero open. No unpublished proof or previous order's rank quota is an antecedent.

~~~sh
set -o pipefail
python3 -B scales.py | diff -u scales.txt -
node small.js | diff -u replay-small.txt -
node normal.js | diff -u replay-normal.txt -
~~~

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2106, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2249, §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2254, §1]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2749]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2749, §2]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2749, §4]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2749, §§4–5]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2749, §5]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2962]: https://github.com/blakestone-x/math/blob/3b3a3c0655ca99f5d10a1cbdeb39533175ba73b2/Erdos-132-convex-lattice/order-free-connected-pin-free-one-pin-2962/theorem.md
