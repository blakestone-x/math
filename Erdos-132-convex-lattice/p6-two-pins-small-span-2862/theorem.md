# Strict small span, two pins and a sole retained P6 at order 21 (2862)

Let \(S\) consist of 21 distinct planar sites with its two greatest realized lengths normalized to \(D>1\) and one. A positive distance realized on at most 21 unordered pairs is **rare**. Let \(m\) be the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate without a unit neighbor. A cut is an actual unit pair of diameter-isolates; occupied jumps are those of the original word [1960][cut]. Retain both extreme original mates at every diameter fan and suppress its strictly intermediate original leaves. A selected seam consists of an isolate unit from two original extreme diameter mates of a pivot, and its span is the distance between these mates.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, exactly one a nonstar, and the nonstar retains a six-vertex path. Suppose \(S\) has at least two pins, at most one occupied jump, and a selected seam of span \(x\) satisfying \(x^2<D\sigma\). Then \(S\) has two distinct rare distances.

**Corollary.** The same conclusion holds with no restriction on cut occupancy. The case of two occupied jumps is the independently established [2829][both], not part of the verifier below.

The exterior component in the theorem may be a single edge or a multiedge star. The span equality, larger spans, other retained orders, and unrestricted order 21 are not assertions of this packet.

## 1. Saturation gives an actual cross unit and four alternating turns

Assume failure. The original forest, ten actual ranks, and common selected span are [2795][seams] and [2803][span]. All nine nondiameter ranks are rich, and the sole realized length at most \(w\) is \(m\). Apply only the original scale derivation of [2812, §1][scale], independent of any pin restriction, to obtain
\[
 16/15<D<7/6,\qquad 1/13<m<w<x<1,\qquad
 m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
For two adjacent retained pivots, their actual spans \(a,b\) satisfy \(ab\ge D(D-1)\). In fact the outer diameters cross in their three-edge path, and Ptolemy gives \(D^2\le ab+D\,E\) where its end chord \(E\) is at most one: a further diameter would close a cycle in the original forest. Thus two adjacent retained pivots cannot both be selected. The four nonstar pivot positions permit at most two selected pivots. If \(s=0\) for a single-edge exterior star and \(s=1\) otherwise, that star contributes at most \(s\); the number of multiedge components is \(\beta_0=1+s\).

Use the actual population identity of [2788, §1][ledger], not its equality-minimum theorem. With \(N=\mu(1)\), \(j_s\) selected internal seams, \(r\le1\) occupied jumps, \(u\) omitted leaves, \(i\) pins, \(J\) vacant ordinary doubles, \(M\) missing vacant crossed legs, \(K_0\) missing occupied arms, \(g\) original nontrivial cut components, and \(L_0\) missing original switch marks, it reads
\[
 N-21=j_s+J-M+r-K_0-\beta_0-u-i-L_0-(g-r).
\]
Each vacant jump has contribution at most one to \(J-M\) by the exact eight-low local argument there. Also \(g\ge r\), \(K_0,L_0\ge0\), and \(j_s\le2+s\). Consequently \(1\le N-21\le3-u-i\). The assumption \(i\ge2\) forces \(i=2,u=0,L_0=0,j_s=2+s\), exactly two selected home pivots, and positive net one at every vacant jump. In particular a vacant jump exists, and has an actual **unit crossed active leg** from one of its facing home endpoints \(K\) to an exterior endpoint \(T\). Indeed a net-one vacancy has one selected ordinary double and both legs marked, or two selected doubles and one marked leg, since there are precisely two possible ordinary doubles and two leg slots. This proof needs only that one actual crossed unit and the actual exterior facing diameter \(TQ=D\); none of those double sites will be reconstructed.

Write the original bare path as \(P_0,\ldots,P_5\). With no omitted leaf, the three original switch marks are precisely \(P_jP_{j+3}=1\), \(j=0,1,2\). To see the correspondence, the two consecutive unlike steps between successive home pivots of [1964, §§1,3][word] have three actual diameter cells, whose unused corner joins the two extreme ends of that three-edge path. There are no internal same-pivot intervening cells because every internal degree is two.

Let \(A,B\) be any two consecutive lifted turn angles in this path. Both are strictly below \(\pi/3\): the mate span and any exterior diameter are opposite sides of a strict quadrilateral and its cross-component diagonals are at most one, so the span is less than \(2-D<D\). Expanding the alternating sum of the three oriented diameter vectors gives the unit-switch identity
\[
 \begin{aligned}
 p:=D^2-1
  &=2ab\cos((A+B)/2),\\
 \sin(B+A/2)&=\sin(A/2)+\frac{p}{2Da},
 \qquad a=2D\sin(A/2),\quad b=2D\sin(B/2).
 \end{aligned}
\]
For fixed \(A\), the left side is strictly increasing in \(B\) on the actual domain \(0<B+A/2<\pi/2\); the same uniqueness holds after swapping \(A,B\) by the symmetric first line. Applying this successively to the overlapping pairs of turns gives an alternating four-turn word. If selected pivots use opposite parities, then both turn spans equal \(x\), contradicting the adjacent product lower bound. The only two same-parity pairs of positions are \(\{1,3\},\{2,4\}\). Reversing \(P_j\mapsto P_{5-j}\) takes the second pair to the first and interchanges the two end flags; the chart tests all four possible \(K\).

Hence the turns are \(\alpha,v,\alpha,v\) with \(\alpha=2\arcsin(x/(2D))\), \(v=2\arcsin(L/(2D))\), \(L=P_1P_3\). In particular \(xL\ge D\sigma>x^2\) and the actual labels \(x,L\) are **strictly different**.

## 2. The original exterior pair and exact geometry

Put \(a=x/(2D)\), \(c=\sqrt{1-a^2}\), \(V=a+p/(2Dx)\), and \(W=\sqrt{1-V^2}\). The actual switch equation fixes the other span:
\[
               L=2D\sqrt{(1-Wc-Va)/2}.
\]
Let \(b=L/(2D), d=\sqrt{1-b^2}, s_0=ad+cb, c_0=cd-ab\). With \(P_2=0\), choose the lifted directions of the five diameters to be
\[
 -\alpha-v/2,\ -v/2,\ v/2,\ \alpha+v/2,\ \alpha+3v/2 .
\]
Consecutive active path edges alternate signs along these bearings. Write \(u_L=\alpha+v/2\), \(u_R=\alpha+3v/2\), and \(e(t)=(\cos t,\sin t)\). The actual path and its selected inward intersections \(Y,Z\) are
\[
\begin{array}{lll}
 P_0=(xs_0,xc_0), & P_1=(Dd,-L/2), & P_2=(0,0),\\
 P_3=(Dd,L/2), & P_4=(xs_0,-xc_0), & P_5=P_4+D e(u_R),\\
 Y=(Dd-mc_0,-L/2+ms_0), & Z=(Dd-mc_0,L/2-ms_0).
\end{array}
\]
Here \(P_1Y=P_3Z=m\). The two seam sites are distinct by the original mixed matching [2797][mixed], and are actual original isolates.

Every exterior diameter properly crosses both \(P_2P_1,P_2P_3\), so its upper endpoint has positive ordinate and its lower endpoint negative ordinate. The exterior endpoint \(T\) of the known unit \(KT=1\) could be either. The atlas explicitly covers either role; no home reflection is used. Set \(\psi=\arccos(1/D)\). The direction of the exterior diameter lifted toward its upper endpoint has angle
\[
                \theta\in[u_R+2\psi,\ \pi-u_L-2\psi].
\]
This is the original half-turn direction word [1964][word], with at least \(2\psi\) in each intercomponent gap by the exchanged-head bound from [2812, §1][scale]; it also holds with one occupied jump. If the exterior component is a multiedge star, intermediate exterior edges can only increase the gap between the chosen facing diameter and the other home end. No stronger occupied-turn estimate is used.

The direction components are enclosed by cosine monotonicity and sine concavity on this actual interval inside \((0,\pi)\). Because \(KT=1\), \(T=K+(\xi,\pm\sqrt{1-\xi^2})\), where \(K\) runs over \(P_0,P_1,P_4,P_5\). For each of the two upper/lower roles for \(T\), set \(\varepsilon=+1\) if it is upper and \(\varepsilon=-1\) otherwise; the opposite endpoint is \(Q=T-\varepsilon D e(\theta)\). The bounding square \([-1,1]^2\) of both endpoints is valid because \(P_2=0\) and each cross-component distance to \(P_2\) is at most one. For each home anchor \(G\) the necessary constraint \(QG\le1\) gives
\[
 \varepsilon (T-G)\cdot e(\theta)\ge (D^2-1+|T-G|^2)/(2D).
\]
An interval bound for the sine term may be subtracted, and division by the cosine coefficient is used only when its sign is fixed. In either branch, for the two actual home end vectors \(e_0=P_0-P_1,\ e_1=P_5-P_4\), home midpoints \(M_j\) and exterior midpoint \(M_Q\), put \(b_j=(D e(\theta)+e_j)/2,\ \Delta_j=M_Q-M_j\). The vectors \(b_j\pm\Delta_j\) are cross-component distances up to sign, so
\[
                   |b_j|^2+|\Delta_j|^2+2|b_j\cdot\Delta_j|\le1 .
\]

## 3. Exact rank audit

The ten actual ranks constrain only original distances. In the eight home anchors, the known diameter edges, \(Y\)'s unit partners \(P_0,P_2\), \(Z\)'s unit partners \(P_2,P_4\), and their minimum matches can be omitted from the distance roster after recording representative \(D,1,m\). No other home active pair is a diameter, since it would close a cycle. Nor can it be short: a chord at most \(w\) between actives must join two original true leaves with the same mate by [2787][siblings], and the original bare P6 has no such pair. Each other mixed home contact to a seam also exceeds \(w\): if it were \(m\), its active site would have both of the isolate's unit partners as diameter mates by [2797][mixed], creating a diameter four-cycle or being the known match. The same two local results make all \(T,Q\) contacts to home anchors exceed \(w\), since their active component is different. The remaining \(YZ\) is bounded only by \([m,1]\). The verifier uses weak interval endpoints for those metric bounds.

A greedy collection of pairwise disjoint closed squared distance intervals supplies a lower bound on distinct actual labels. Separately the hull of the two span-square intervals carries weight two by \(x<L\); only other intervals disjoint from that whole hull and each other enter that bound. Thus no overlapping enclosure is silently counted as a new rank. Values larger than ten reject a box. The verifier starts on \([16/15,7/6]\times[3/40,9/20]\times[-1,1]\) in \(D,x,\xi\); the bounds on the middle coordinate follow from \(x>w>1/13\) and \(x^2<D(D-1)<7/36\). It uses closed outward \(2^{-24}\)-grid arithmetic, safe-integer products with BigInt fallback, and exact directed correction of division and square-root seeds. Every subdivision repeats the boundary; a depth/precision limit yields an open leaf, never rejection.

Reproduce using stdlib Node 20 or later:

~~~sh
env -u NODE_OPTIONS -u NODE_PATH node verify.js | diff -u replay.txt -
~~~

The exact replay has 67,083 nodes, depth 23, 11,929 metric leaves, 602 angular leaves and 21,011 rank leaves, with zero open. Only the cross-unit/exterior-diameter roster above is necessary in this chart; neither ordinary double positions nor an occupied-cut angular bonus are used.

## Exact antecedents

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[both]: https://github.com/blakestone-x/math/blob/a75853964ea912525c042731c2f7deeb6df83a84/Erdos-132-convex-lattice/two-components-both-occupied-2829/theorem.md
