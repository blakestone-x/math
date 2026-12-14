# A short-population third-rank bound for saturated one-edge forests (2657)

Let \(S\) be \(n\) distinct planar sites determining largest three distances \(D>1>d\), with multiplicities counted on unordered pairs. Apart from isolates, the diameter graph consists of one \(K_2\) and \(k-1\) paths on at least three vertices, where \(k\ge5\). Assume \(n\le4k+1\). Use the cyclic diameter-list terminology of [2640][base]: there are no cuts, pins, or selected seams, all original switch marks are unit, and **each jump has both unit legs and exactly one selected ordinary side**. In particular, the assertion is only for the all-\((2,1)\) saturation. Put \(p=D^2-1\), \(\delta=1-d^2\).

**Theorem.** If \(\delta<p\), then \(\mu(d)\le n\). Thus the diameter and \(d\) are rare. For \(\delta\ge p\), [2199][forest] separately gives two rare distances in this class, without identifying the second one as \(d\) here. The sharper third-rank assertion needs no \(D+d>2\) assumption. It includes \(n=21,k=5\) in the stipulated saturation. It does not solve unrestricted \(n=21\), \(k=4\) at \(n=21\), other saturated jump counts, or the full conjecture.

## 1. Population, original ranks and genuine neighbor slots

Let \(t\) be the number of active vertices, \(e\) the number of singles, and \(a_3\) the number of \(P_3\) components (three vertices). By the original unit mark and disk-arc reading [1867][marks], [1964][word], [2640 §1][base], each diameter isolate is either a single or a double. There are no pins or cut endpoints. A double supports exactly the two ends of an ordinary side: the disk boundary has no point with three tight active centers, and the seam selections are absent. The one selected side at every jump therefore gives exactly \(k\) distinct doubles, and the singles and doubles are disjoint. Thus \(n=t+e+k\). With
\[
             J=t-(3k-1)=\sum_{\text{multiedge paths }C}(|C|-3)
\]
we have \(e+J=n-(4k-1)\le2\) and \(a_3\ge k-1-J\). Every multiedge path is consequently a \(P_3,P_4,\) or \(P_5\), where subscripts always give numbers of vertices.

The ordinary three-rank locality is valid throughout \(\delta<p\) here. Choosing one diameter from each of at least four components and exchanging heads at a projective angular gap of at most \(\pi/4\) yields \(D\le\sec(\pi/8)<13/12\). Hence
\[
        d^2>2-D^2>119/144,\qquad d>9/10,\qquad D^2<2d^2<1+d^2.
\]
Any active polygon side is strictly below one: with an unincident diameter from a different component, a high side would violate the strict diagonal sum, with both cross distances at most one. Use the original exterior comparison and acute flank scan of [2594 §2][local] and [2640 §1][base]. Their **local** hypotheses are the unit/diameter witnesses, the original cyclic polygon, and the just established \(D^2<1+d^2\); no strip or numerical rarity theorem is imported. In detail unit witnesses at active vertices are the original virtual seam junctions, the leaf unit step of a fork pivot, and the unit step toward the mate at either bare-edge endpoint, as checked in 2640. The cut-free active unit intersection contains all supported isolates and has interior, and its positive support arcs are in active cyclic order. The exterior comparisons at its two types of sides use a shared diameter pivot or the two different-component witnesses. Thus any unit-supported isolate has its support ray in the strict polygon angle. The same is automatically true for an active unit neighbor of a center, since active sides are below one and the active polygon is strict.

For a center \(W\), a **slot** \(W\to Y\) is a possible contact at \(d\) from a site unit to \(W\) to one of the two immediate active neighbors \(Y\) of \(W\). A true slot pays at most one actual site, active or inactive, by intersection of its unit circle and the radius-\(d\) circle at \(Y\) in the strict inner half-plane of the chord. A supported single's mixed contact is in one of its own support's two slots. A double's mixed contact beyond its ordinary side uses one support's slot toward its *other* neighbor, the one that is not its second support. These are the local flank assignments from [2594 §3][local]. Only assignments 1 and 2 (no cut exits) are used. Neither a common-support cap for isolate–isolate contacts nor a neighboring-pivot angle test for isolate–isolate contacts is needed.

## 2. Active pairs, including the narrow deficit complement

We use a true slot for each active \(d\)-pair rather than require every fallback to share a known mate. For active \(X,Y\) at \(d\), the original flank at each endpoint has adjacent high partner toward its diameter block. If both of these are diameters, the pair is an unfilled mark position by the two adjacent cells of the original diameter word, as in [2594 §3][local]. Here there is no such unfilled original switch or leg. Thus on one end, say \(X\), the indicated high partner \(W\) has \(XW=1\). The word and the opposite flank place \(Y\) immediately next to \(W\) in the active polygon, on the other side of its high interval from the mark. These are the original mark-position and flank-order statements of [1867][marks] and the start of 2594 §3; they precede the latter's use of \(D+d>2\). In this notation \(Y,W,P,X\) occur in that cyclic order, or the reversal, for every diameter mate \(P\) of \(W\). In particular the active contact is assigned to the true slot \(W\to Y\). Here is the substitute for the large-sum rule:
\[
              YP+WX>YX+WP=d+D.
\]
Since \(WX=1<D\), it follows that **every** such \(YP\) is strictly greater than \(d\), hence it is either \(1\) or \(D\), even when \(D+d\le2\). If \(W\) is a pivot and \(Y\) lies in another component, this cannot happen: \(Y\) is not at \(D\) from either mate, and the unique jump of these two blocks gives at most one cross unit from \(Y\) into \(W\)'s component. If the blocks are not cyclically adjacent it gives none. The uniqueness of that component pair holds also at the half-period wrap since \(k\ge5\). Thus a pivot cannot receive an exterior-neighbor active charge. At a \(P_3\) pivot both its polygon neighbors are exterior, so it receives no active charge at all.

Use the explicit terminal word for a path on at most five vertices, entered at \(P_1\):
\[
 (Y,R),\ (P_1,P_2),\ (P_3,P_2),\ (P_3,P_4),\
 (P_5,P_4),
\]
truncated at the last existing diameter and with the two coordinates exchanged if needed. Here \((Y,R)\) is the terminal diameter of the preceding block. The active polygon neighbors of \(P_1\) are the exterior \(Y\) and the interior \(P_3\). Its exterior leg is \(P_1R=1\), and its only possible internal unit switch is \(P_1P_4=1\) if \(P_4\) exists. A mark through the exterior leg can be charged to the interior-neighbor slot of this terminal leaf. If instead its internal switch nominates \(YP_4=d\), **move that charge** to \(P_2\to P_4\). Indeed \(YP_2=1\) is the other full incoming leg and \(P_4\) is the immediate neighbor of \(P_2\) along its own row. This is another actual capacity-one slot for the same contact, not another counted pair. The outgoing end is the same word under reversal and row exchange. This also treats the half-period roll, which replaces the initial diameter by its endpoint exchange, not by an identical oriented cell.

At a \(P_4\) or \(P_5\) terminal pivot \(P_2\), the polygon neighbors are \(R\) exterior and \(P_4\) interior. The exterior active charge is impossible by the two-mate test, and the reassigned active charge has the same interior target \(P_4\) as any remaining original active charge there. In particular the potential \(P_5\) internal switch at \(P_2\) cannot supply an exterior slot: \(R\) is unit to \(P_1\) but not to the other mate \(P_3\). The only ordinary side incident to this pivot is \(RP_2\); if selected, its double is unit to \(R,P_2\) and may use only the very same \(P_2\to P_4\) slot. At the terminal leaf \(P_1\), the only remaining slot for an active charge is \(P_1\to P_3\), the same slot a double on \(YP_1\) would use. These are genuine same-slot exclusions, not claims that the nominated contacts themselves must exist. The sole nonterminal \(P_5\) center \(P_3\) is on no active unit switch or ordinary side and receives neither type of charge. There are no further nonterminal path centers in this population. At the two \(K_2\) endpoints we leave both true slots available, even when several active/double readings nominate one of them. Choose one assignment for each active pair and make the indicated rerouting whenever required. No possible coincidence increases the capacity of a slot.

## 3. The two actual mates of a \(P_3\) pivot

We now show that a \(P_3\) pivot \(W\) with \(e_W\) singles costs at most \(e_W\), for the actual two true mixed slots in the whole \(\delta<p\) scale. Its two adjacent polygon vertices \(P,Q\) belong to the two exterior blocks, which are nonadjacent even through the cyclic boundary. Their mutual distance is therefore at most \(d\). Its two diameter mates \(V_1,V_2\) lie on the other row, with one actual full leg to \(P\) from one mate and one to \(Q\) from the other. The remaining cross pair from either mate to the other neighbor is unmarked and at most \(d\), by that jump's only two cross unit positions and the distinct components.

Suppose a single \(X\) at \(W\) has \(XP=XQ=d\). Put \(W=(0,0),\,X=(1,0)\); let the two neighbor heights be \(a,-b\) with \(a,b>0\), and let \(z_1=WP,z_2=WQ\). The two horizontal coordinates are \((z_1^2+\delta)/2,(z_2^2+\delta)/2\). For a diameter mate \(V\), the bounds \(VP,VQ\le1\) give \(2V\cdot P\ge p+z_1^2\), \(2V\cdot Q\ge p+z_2^2\), with an extra \(\delta\) on the right when the corresponding distance is at most \(d\). Multiply by \(b,a\) and add to cancel the height. Since \(V_x\le D\) and the summed horizontal coefficient is positive, the two actual mates give
\[
 M:=\frac{b z_1^2+a z_2^2}{a+b}
 \ \ge\ \frac{p-D\delta + \delta\max(a,b)/(a+b)}{D-1}
 \ \ge\ (D+1)\left[1-(D-\tfrac12)\delta/p\right]>5/6.
\]
On the other hand \(a+b\le PQ\le d\). The smaller height has absolute value at most \(d/2\), and since the formula
\[
      z^2=1+d^2-2\sqrt{d^2-(\text{height})^2}
\]
increases with the height on the admissible branch \(z\le d\), its squared span is at most \(1+d^2-\sqrt3 d\le 2-\sqrt3<3/10\). In \(M\) this smaller span carries at least half the total weight. Thus \(M<13/20\), a contradiction. The two heights are strictly positive in absolute value since the single ray is strict in the convex angle, so no collinear endpoint has been assumed away.

If a double at \(W\) charges a neighbor \(P\) at \(d\), the other neighbor \(Q\) sees it at unit distance. Choose the actual mate \(V\) with \(VP\le d\), and repeat the weighted dot product, now replacing the horizontal coordinate at \(Q\) by \(z_2^2/2\). It would require, after dividing by \(D-1>0\),
\[
          b(z_1^2-(D+1-\delta))+a(z_2^2-(D+1))\ge0.
\]
Both terms are strictly negative, because \(D+1-\delta=D+d^2>z_1^2\) and \(z_2^2\le d^2\). Thus the pivot has no double assignment. It also has no active assignment by §2. With zero singles its cost is zero, with one single it is at most one by the previous obstruction, and with two or more it is at most two by the true slots. This gives the \(e_W\) bound for every \(P_3\) pivot.

## 4. The support population pays the rest

At every other path center the budget is at most \(1+e_W\). If it has singles this follows from two-slot capacity; if it has no singles, §2 showed every active or double nomination uses at most one slot. Each \(P_3\) pivot saves one from that generic bound. The two bare-edge columns together cost at most four, so can exceed their combined budget \(2+e_A+e_B\) by at most two, with no distinctness or independence assumption on either of their nominations. Summing, the active/active and active/supported count is at most \(t+e-a_3+2\). This is an original-slot accounting, without seam deletion or a restoration correction.

Let \(E\) be all supported isolates. Its actual size is \(e+k\). For two of its sites the distance is neither \(D\) (they are inactive) nor unit (their unit pair would be a cut), so it is at most \(d\). If \(d\) occurs in \(E\), that contact graph is the ordinary planar diameter graph of \(E\) at diameter \(d\), with at most \(|E|\) edges by the planar diameter graph bound (e.g. the geometric classification in [2199 §1][forest]). If not, the count is zero. This uses neither a whole-set assertion about the third rank nor a rank-ratio or minimum premise. Adding gives
\[
       \mu(d)\le t+e-a_3+2+(e+k)=n+e-a_3+2
                                  \le n+5-k\le n.
\]
The original forest itself supplies a rare diameter. The case \(\delta\ge p\) uses only the distinct two-rare fallback cited in the statement.

Run **sha256sum -c 2657.sha256** and **python3 -IB verify.py | diff -u replay.txt -**. The checker exactly enumerates representative cyclic lists at \(k=5,6,7\), all allowed excess distributions and every row orientation, reconstructing wrap, flank order, internal-leaf reroutes and possible same-slot double nominations. Its finite counts are independent diagnostics, not an exhaustive replacement for the local geometry or the proof for all \(k\ge5\). No priority, general full-conjecture or external peer-review claim is made.

[base]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[local]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
