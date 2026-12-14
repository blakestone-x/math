# Two pins, two vacant jumps and a sole retained P5 with small span (2860)

On 21 distinct planar sites normalize the two greatest realized lengths to \(D>1\) and one. A realized positive distance is *rare* if it occurs on at most 21 unordered pairs. Write \(m\) for the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate without a unit partner. A cut is an actual unit pair of diameter-isolates; a jump is occupied as in the original word [1960][cut]. A selected seam consists of an isolate unit from the two original extreme diameter mates of a pivot.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, exactly one a nonstar, and its nonstar retains a five-vertex path when the strictly intermediate original true leaves are suppressed. Suppose at least two pins, no cuts, and some selected seam whose mate span \(x\) satisfies \(x^2<D(D-1)\). Then there are two distinct rare distances.

The other component may be a single edge or a multiedge star. This is the original no-cut, narrow-span retained-five-path case with at least two pins. The proof itself forces exactly two pins and no omitted leaves in a hypothetical failure. It does not treat cuts, the span equality, larger spans, or a longer retained path.

## 1. Original saturation: exact two pins, no omissions, true unit switches

Assume failure. Public [2795][seams], [2803][span], and the original scale of [2812, §1][scale] give the original diameter forest, ten actual ranks, \(16/15<D<7/6,\ 1/13<m<w<1/5\), and a common selected seam span \(x\) with displacement \(m\). There is only one realized length at most \(w\). In particular
\[
                            m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
Every original nondiameter rank is rich, so the unit count \(N\) is at least 22.

If two consecutive retained pivots are selected, their two common extreme spans have product \(x^2\). But Ptolemy on their actual retained three-edge diameter path gives product at least \(D(D-1)\): the outer diameters cross and the end chord is at most one (an additional diameter would close a cycle). Thus selected pivots are independent along each retained path. The sole nonstar has three pivot positions and therefore at most two selected internal seams. If \(s=0\) for an edge star and \(s=1\) otherwise, the retained star has at most \(s\) such seams. Let \(j_s\) count selected internal seams, \(u\) count omitted true leaves, and \(i\) the pins. Each selected pivot corresponds to one actual isolate (the inward intersection of the two unit circles). The multiedge component count is \(\beta_0=1+s\), and \(j_s\le2+s=\beta_0+1\).

In the original **no-cut** unit ledger of [2788, §1][ledger],
\[
                 N-21=j_s+(J-M)-\beta_0-u-i-L_0,
\]
where \(J\) is the total ordinary double count in the two vacant jumps, \(M\) their total missing crossed active legs, and \(L_0\) missing actual switch marks. Each vacancy contributes at most one to \(J-M\) by the exact local eight-low obstruction in that original §1, not by its equality-minimum conclusion. Thus \(1\le N-21\le3-u-i\). Since \(i\ge2\), every inequality saturates: \(i=2,u=0,j_s=\beta_0+1,L_0=0\), and **both** vacancies contribute exactly one to \(J-M\). In particular the terminal internal P5 pivots are both selected (the only independent pair of its three positions), and if the star is multiedge, its unique pivot is selected too. Every switch is unit and \(u=0\), so the P5 three-step end chords are those actual marked pairs. In a multiedge star, the absence of any omitted leaf makes it an actual three-vertex path, and the common span \(x\) gives its two actual diameter bearings a full turn \(\alpha\) as defined below.

Let the actual path be \(P_0,\ldots,P_4\), with seam isolates \(Y,Z\) at \(P_1,P_3\). In each positive vacancy its net one is either one selected ordinary side and both crossed legs unit (F1), or both sides selected and exactly one crossed leg unit (A2). The first chosen vacancy's facing edge in the home component is either \((P_0,P_1)\) or \((P_3,P_4)\). Choose one actual ordinary double \(O\) supported by one home endpoint \(H\) and the exterior endpoint \(T\) so that the other home endpoint \(K\) has \(KT=1\): in F1 either permitted sole double uses such a leg, in A2 select the side using the marked exterior end. Write \(Q\) for the exterior endpoint opposite \(T\) in that actual facing diameter. In F1 at that first vacancy, \(HQ=1\); in A2 there is a second original ordinary double \(O'\) supported by \(K,Q\). This is an original incidence disjunction, not a choice of virtual anchors.

By [2797][mixed], a supported minimum match of an active has all its unit partners among that active's original diameter mates. Thus \(Y,Z\) are different from each other and from the cross-component doubles. The ordinary doubles have at most two support neighbors, and if both occur at the one vacancy they are distinct [2788, §1][ledger]. No mixed minimum can meet \(O\) or \(O'\), whose unit partners lie in different diameter components. Hence all their active contacts exceed \(w\). Also all \(T,Q\) contacts to the five home actives and the two seam isolates exceed \(w\) by [2787][siblings], [2797][mixed], and uniqueness of the short label. Distinct inactive contacts those doubles make with \(Y,Z\) or each other are at least \(m\) and strictly below one. The atlas allows their upper equality as an overcount.

## 2. Only three original continuous coordinates

The common terminal turn is \(\alpha=2\arcsin(x/(2D))\), and the central turn is \(v=2\arcsin(L/(2D))\), \(L=P_1P_3\). Each mate span in this path is \(<2-D\), since that span and a diameter in the other component are opposite sides of a strict quadrilateral with cross-component diagonals at most one. Hence all turns are below \(\pi/3\). The three-edge Ptolemy comparison also gives \(xL\ge D\sigma\), so
\[
                   x<L,\qquad 1/13\le x<9/20,\qquad  L<2-D.                     \tag{1}
\]
This strict difference of actual ranks will be credited without rounding.

Put \(a=x/(2D)\), \(c=\sqrt{1-a^2}\), \(p=D^2-1\). The actual unit switch \(P_0P_3=1\) gives
\[
      D^2-1=2xL\cos((\alpha+v)/2),\qquad
                \sin(v+\alpha/2)=a+\frac{p}{2Dx}.
\]
The first identity follows by expanding the alternating sum of the three original oriented diameter vectors. The second uses \(L=2D\sin(v/2)\) and the product-to-sum identity. Since \(0<v+\alpha/2<\pi/2\), set
\[
 V=a+p/(2Dx),\qquad W=\sqrt{1-V^2},\qquad L=2D\sqrt{(1-Wc-Va)/2}.
\]
In the atlas \(L\) is therefore *derived* as an outward interval, not split as an independent variable. The second switch is also unit by original saturation and is identically equal to the first on symmetric retained geometry. This use of equality would not be valid if an omitted fan leaf remained.

Let \(b=L/(2D)\), \(d=\sqrt{1-b^2}\), \(s_0=ad+cb,\ c_0=cd-ab\). In original coordinates with \(P_2=0\), the positively lifted oriented diameters have bearings \(-\alpha-v/2,-v/2,+v/2,+\alpha+v/2\). Traversing the path alternates their signs. The positions are
\[
 \begin{array}{ll}
 P_0=(xs_0,xc_0), & P_4=(xs_0,-xc_0),\\
 P_1=(Dd,-L/2), & P_3=(Dd,L/2),\\
 Y=(Dd-mc_0,-L/2+ms_0), & Z=(Dd-mc_0,L/2-ms_0).
 \end{array}
\]
The last row is the actual inward unit-circle intersection for each selected pivot. Because \(KT=1\) holds for the specific chosen vacancy, \(T=K+(\xi,\pm\sqrt{1-\xi^2})\) with \(-1\le\xi\le1\). Reflection of the symmetric home picture lets us take \(T_y\ge0,\ Q_y\le0\) (its exterior diameter crosses both opposed spokes from \(P_2\)); both signs relative to \(K\) are tested. The independent continuous coordinates are \(D,x,\xi\).

## 3. Exterior directions and the second actual vacancy

Let \(u_0=\alpha+v/2\) and \(\psi=\arccos(1/D)\). The exterior direction of \(Q\to T\) in the original lifted half-turn of [1964, §§1, 3][word] lies between the last home diameter at \(u_0\) and the reverse of the first at \(\pi-u_0\). Each original intercomponent gap consumes at least \(2\psi\) by the original exchanged-head bound (both cross contacts at most one). Thus
\[
                       \theta\in[u_0+2\psi,\pi-u_0-2\psi] .
\]
The angular contractor uses exact addition formulas, \(\cos\psi=1/D\) and the positive sine. It encloses \(Q=T-D(\cos\theta,\sin\theta)\) and tightens its direction using each original constraint \(QG\le1\), where \(G\) is any of the five home actives or either seam isolate:
\[
 (T_x-G_x)\cos\theta+(T_y-G_y)\sin\theta
                         \ge (D^2-1+|T-G|^2)/(2D).
\]
Subtract an upper bound for the second term and divide only when the first coefficient has fixed strict sign. These are outward necessary conditions. For either oriented home end vector \(e_0=P_0-P_1\) or \(e_1=P_3-P_4\), home midpoint \(M_i\), exterior midpoint \(M_Q\), \(\Delta_i=M_Q-M_i\), and \(b_i=(D(\cos\theta,\sin\theta)+e_i)/2\), the exchanged legs \(b_i\pm\Delta_i\) have lengths at most one. Hence
\[
 |b_i|^2+|\Delta_i|^2+2|b_i\cdot\Delta_i|\le1,\qquad
 2M_{1,y}^2\le 2-D^2-D^2\sin u_0\sin\theta .
\]
The latter follows by summing the mean-square inequalities, using opposite home midpoint ordinates and the squared midpoint-separation bound.

For the first vacancy the atlas tests the actual circle intersections
\[
        O=(H+T)/2\ \pm \sqrt{1/|T-H|^2-1/4}\ J_0(T-H),
        \qquad J_0(a,b)=(-b,a).
\]
The consecutive visible center side \(HT\) cannot split the known retained home actives. Its distance is at most one and greater than \(w\). If \(HQ=1\) remains possible this is a candidate F1; otherwise actual A2 requires an additional double at side \(KQ\), tested by its two outward circle intersections. The code may test the two branches even when it cannot know which is actual, and uses only necessary ranks.

**Exterior facing edge at the other vacancy.** If the exterior component is a single diameter edge, its same \(TQ\) faces the other vacancy. Otherwise the original exterior star has exactly three vertices because \(u=0\). Call \(V=D(\cos\theta,\sin\theta)=T-Q\) the oriented direction of its first chosen facing edge. Its other original diameter vector in the same half-turn is \(V'=\operatorname{Rot}(\pm\alpha)V\), since its selected seam has actual span \(x\) and both leaves are the two retained extremes. There is no free tilt between these two actual exterior edges. The sign is determined by the first home flag:
* If the chosen home edge is \(P_0P_1\), the first vacancy is the one immediately before the reversed first home edge in the lifted word. Its exterior facing edge \(TQ\) is the **last** exterior edge, so the other is earlier by \(\alpha\), giving \(-\alpha\).
* If the chosen home edge is \(P_3P_4\), that vacancy is immediately after the last home edge. The exterior facing edge \(TQ\) is the **first** exterior edge, so the other is later by \(\alpha\), giving \(+\alpha\).

Both \(V,V'\) are oriented toward the upper exterior side: every exterior diameter crosses the home spokes \(P_2P_1,P_2P_3\) properly, and its forward bearing in the complementary half-period is in \((0,\pi)\). Thus if the shared star center is the upper \(T\), the other exterior leaf is \(R_0=T-V'\) and the other facing pair is \(T,R_0\). If the center is the lower \(Q\), that other leaf is \(R_1=Q+V'\) and the facing pair is \(R_1,Q\). These are the two possible original degree-two-center roles; neither is assumed in the edge case. The verifier uses both and tests the added actual leaf's contacts to the home vertices and their matched isolates.

The second vacancy uses the **opposite** home terminal edge from the first. Its positive net again supplies at least one actual double \(O_2\) with a known crossed leg of length one, so choose its home support \(H_2\), the other end \(K_2\), and an exterior support \(T_2\) among the two just derived facing endpoints, with \(K_2T_2=1\). Both possible choices of which home endpoint supports the double and which exterior endpoint is marked are explicitly tested. The vectors and sign formula for its unit intersections are the same as above. This \(O_2\) is different from \(Y,Z\) and from each of the first vacancy's actual doubles because these are different originally selected junctions [2788, §1][ledger]. All its tested contacts use their original isolate versus active short-band status; any actual second double on this second vacancy need not be reconstructed. The necessary second-vacancy conditions restrict both exterior **shape** and **orientation**, without assuming that surrounding equalities are unique.

## 4. Strict rank credit and exact reproduction

The 5 retained home points and actual \(Y,Z\) realize the squared entries
\[
 m^2,\ 1,\ D^2,\ x^2,\ L^2,\ P_0P_3^2=1,\ P_0P_4^2,\ YZ^2,\ YP_3^2,\ YP_4^2 .
\]
The code then adds actual squared entries from the exterior \(T,Q\), ordinary double \(O\), and conditional \(O'\) in A2. All tested distances other than the original diameter lie in \([m^2,1]\), with stronger lower \(w^2\) only for the actual contacts proved short-excluded in §1. A greedy collection of strictly disjoint closed squared intervals certifies that many different lengths. The checker also counts using (1): replace the enclosures of \(x^2,L^2\) by their hull, give it weight two because the actual lengths are strictly different, and count only other intervals disjoint from that entire hull and from each other. Thus no overlapping unweighted rank is ever assumed different, and the strict inequality is an original mathematical premise, not a precision convention. The home list includes a repeated unit switch, so its ten entries never by themselves supply ten different intervals. No padded length participates in the chart.

The verifier covers original \((D,x,\xi)\) by \([16/15,7/6]\times[3/40,9/20]\times[-1,1]\), all four home flags and both exterior support circle signs. It implements closed directed arithmetic on a \(2^{-24}\) grid, using exact safe integer products and BigInt when necessary, with directed correction of the division and square-root seeds. There is no floating angle computation. Intervals derived for \(L\), \(Q\) and the ordinary doubles deliberately overcount varying coordinates. Each split repeats its boundary; an unresolved depth or precision limit produces an open leaf, never an exclusion.

Reproduce with stdlib Node 20 or later:
```sh
env -u NODE_OPTIONS -u NODE_PATH node verify.js | diff -u replay.txt -
```
The cold exact run gives 157,967 nodes, depth 28, 55,674 metric leaves, 365 angular leaves, 17,813 rank leaves and 5,132 vacancy-witness leaves, with zero open. A contradiction in this chart therefore excludes the original two-vacant role. Neither the one-occupied role nor any larger-span or longer-path assertion is inferred from these chart outputs.

## Exact antecedents

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
