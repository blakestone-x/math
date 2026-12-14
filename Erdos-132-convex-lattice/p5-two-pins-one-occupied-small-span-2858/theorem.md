# Two pins and one occupied jump at a sole retained P5 with small span (2858)

On 21 distinct planar sites normalize the two greatest realized lengths to \(D>1\) and one. A realized positive distance is *rare* if it occurs on at most 21 unordered pairs. Write \(m\) for the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). A pin is a diameter-isolate without a unit partner. A cut is an actual unit pair of diameter-isolates; a jump is occupied as in the original word [1960][cut]. A selected seam consists of an isolate unit from the two original extreme diameter mates of a pivot.

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, exactly one a nonstar, and its nonstar retains a five-vertex path when the strictly intermediate original true leaves are suppressed. Suppose at least two pins, exactly one occupied jump, and some selected seam whose mate span \(x\) satisfies \(x^2<D(D-1)\). Then there are two distinct rare distances.

The other component may be a single edge or a multiedge star. This is the original one-occupied, narrow-span retained-five-path case with at least two pins. The proof itself forces exactly two pins and no omitted leaves in a hypothetical failure. It does not settle the corresponding no-cut branch or the span equality.

## 1. Original saturation: exact two pins, no omissions, true unit switches

Assume failure. Public [2795][seams], [2803][span], and the original scale of [2812, §1][scale] give the original diameter forest, ten actual ranks, \(16/15<D<7/6,\ 1/13<m<w<1/5\), and a common selected seam span \(x\) with displacement \(m\). There is only one realized length at most \(w\). In particular
\[
                            m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
Every original nondiameter rank is rich, so the unit count \(N\) is at least 22.

If two consecutive retained pivots are selected, their two common extreme spans have product \(x^2\). But Ptolemy on their actual retained three-edge diameter path gives product at least \(D(D-1)\): the outer diameters cross and the end chord is at most one (an additional diameter would close a cycle). Thus selected pivots are independent along each retained path. The sole nonstar has three pivot positions and therefore at most two selected internal seams. If \(s=0\) for an edge star and \(s=1\) otherwise, the retained star has at most \(s\) such seams. Let \(j_s\) count selected internal seams, \(u\) count omitted true leaves, and \(i\) the pins. Each selected pivot corresponds to one actual isolate (the inward intersection of the two unit circles). The multiedge component count is \(\beta_0=1+s\), and \(j_s\le2+s=\beta_0+1\).

The original unit ledger of [2788, §1][ledger] has, at exactly one occupied jump,
\[
                   N-21=j_s+(J-M)+1-K_0-\beta_0-u-i-L_0-(g-1).
\]
Here \(J\) counts noncut ordinary doubles of the vacant jump, \(M\) missing crossed active legs there, \(K_0\) missing arms of the occupied jump, \(L_0\) missing internal switches, and \(g\ge1\) original cut components. The vacant contribution \(J-M\le1\) uses only the local eight-low obstruction as in the same §1, not the equality-minimum conclusion of that antecedent. Thus \(1\le N-21\le3-u-i\). Since \(i\ge2\), every inequality saturates: \(i=2,u=0,j_s=\beta_0+1,J-M=1\), and \(K_0=L_0=g-1=0\). In particular there are two actual selected seams at the two terminal internal P5 pivots (the only independent pair of its three positions); **every switch is unit**, and with \(u=0\) these are the actual retained three-step end chords. No equality of a retained pair with a hidden original switch is assumed.

Let the actual path be \(P_0,\ldots,P_4\), with seam isolates \(Y,Z\) at \(P_1,P_3\). The positive vacancy \(J-M=1\) is either one selected ordinary side and both crossed legs unit (F1), or both sides selected and exactly one crossed leg unit (A2). Its facing edge in the home component is either \((P_0,P_1)\) or \((P_3,P_4)\). Choose one actual ordinary double \(O\) supported by one home endpoint \(H\) and the exterior endpoint \(T\) so that the other home endpoint \(K\) has \(KT=1\): in F1 either permitted sole double uses such a leg, in A2 select the side using the marked exterior end. Write \(Q\) for the exterior endpoint opposite \(T\) in that actual facing diameter. In F1, \(HQ=1\); in A2 there is a second original ordinary double \(O'\) supported by \(K,Q\). This is an original incidence disjunction, not a choice of virtual anchors.

By [2797][mixed], a supported minimum match of an active has all its unit partners among that active's original diameter mates. Thus \(Y,Z\) are different from each other and from the cross-component doubles. The ordinary doubles have at most two support neighbors, and if both occur at the one vacancy they are distinct [2788, §1][ledger]. No mixed minimum can meet \(O\) or \(O'\), whose unit partners lie in different diameter components. Hence all their active contacts exceed \(w\). Also all \(T,Q\) contacts to the five home actives and the two seam isolates exceed \(w\) by [2787][siblings], [2797][mixed], and uniqueness of the short label. Distinct inactive contacts those doubles make with \(Y,Z\) or each other are at least \(m\) and at most one. The original atlas below allows their upper equality as an overcount even though each ordinary double is not a cut endpoint.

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

## 3. The occupied direction gap and actual witness masks

Let \(u_0=\alpha+v/2\), \(\psi=\arccos(1/D)\), and \(\gamma=\arccos[(3-D^2)/(2D)]\). In the original projective half-turn [1964][word] the exterior diameter direction of \(Q\to T\) lies between the last home diameter at \(u_0\) and the reverse of the first home direction at \(\pi-u_0\). Each original intercomponent gap consumes at least \(2\psi\) by exchanged heads. At the occupied one an actual cut direction is inserted between the facing diameter directions, consuming at least \(2\gamma\) instead, by the local actual insertion argument of [2718, §1][turn] (it does not require the exterior component to be nonstar). There is no stationarity or no-cut assumption here. If \(H\) belongs to the first home edge, the chosen vacant jump is the one just before the reverse of that first edge in the next half-period. Then \(TQ\) is the facing exterior edge there, and its angle \(\theta\ge u_0+2\gamma\) because the earlier gap is occupied. If \(H\) belongs to the last home edge, it is the later gap that is occupied, giving \(\theta\le\pi-u_0-2\gamma\). In either case
\[
             \theta\in[u_0+2\psi,\ \pi-u_0-2\psi].
\]
Thus the remaining sign-specific interval for the cosine satisfies \(\cos\theta\le\cos(u_0+2\gamma)\) in the first case, \(\cos\theta\ge-\cos(u_0+2\gamma)\) in the second. Only physical configurations need obey these bounds, for which the corresponding angular endpoints lie in \([0,\pi]\). The code uses exact addition formulas, \(\cos\psi=1/D\), \(\cos\gamma=(3-D^2)/(2D)\), and positive sines. There is no approximate angle selection. Both actual occupied-jump sides have therefore been covered by the two home-edge roles.

The code encloses \(Q=T-D(\cos\theta,\sin\theta)\) using the original angle band and \(TQ\)'s sign. It tightens the common direction interval using \(QG\le1\) for each home point or seam isolate \(G\):
\[
             (T_x-G_x)\cos\theta+(T_y-G_y)\sin\theta
                      \ge \frac{D^2-1+|T-G|^2}{2D}.
\]
Subtract an upper bound for its second term and divide only when the first coefficient has fixed strict sign. This cannot remove an actual \(Q\). Both \(T,Q\) have coordinates in the unit disk about \(P_2=0\) (across components), so their simple rectangular bounds are valid. It also compares original exchanged-leg midpoint budgets: for either oriented home end vector \(e_0=P_0-P_1\) or \(e_1=P_3-P_4\), home midpoint \(M_i\), exterior midpoint \(M_Q\), \(\Delta_i=M_Q-M_i\), and \(b_i=(D(\cos\theta,\sin\theta)+e_i)/2\), both \(b_i\pm\Delta_i\) have length at most one. Hence
\[
               |b_i|^2+|\Delta_i|^2+2|b_i\cdot\Delta_i|\le1.
\]
The sum of the two midpoint squared displacements is at least half the square of their separation. The home midpoints have opposite ordinates and the same abscissa, so also \(2M_{1,y}^2\le2-D^2-D^2\sin u_0\sin\theta\). These constraints use actual cross-component distances only. No equality of exchanged legs is asserted by interval propagation.

The actual ordinary side \(HT\) cannot split the known retained home actives into two sides of its line: it joins consecutive visible active centers across its vacancy. Its length is at most one and greater than \(w\). To obtain \(O\) keep both circle intersections
\[
        O=(H+T)/2\ \pm\ \sqrt{1/|H-T|^2-1/4}\ J_0(T-H),\qquad J_0(a,b)=(-b,a).
\]
Its active masks use the lower short-band bound, and isolate masks use the original minimum. If \(HQ=1\) remains possible, the F1 branch is retained; otherwise A2 requires an actual second double \(O'\) with the same unit-circle formula on side \(KQ\). That side is also cross-component and its length exceeds \(w\). The chart considers both signs of \(O'\), with all supported inactive distances and actual active contacts satisfying the original squared masks, not revising those roles on a point-deleted set.

## 4. Strict rank credit and exact reproduction

The 5 retained home points and actual \(Y,Z\) realize the squared entries
\[
 m^2,\ 1,\ D^2,\ x^2,\ L^2,\ P_0P_3^2=1,\ P_0P_4^2,\ YZ^2,\ YP_3^2,\ YP_4^2 .
\]
The code then adds actual squared entries from the exterior \(T,Q\), ordinary double \(O\), and conditional \(O'\) in A2. All tested distances other than the original diameter lie in \([m^2,1]\), with stronger lower \(w^2\) only for the actual contacts proved short-excluded in §1. A greedy collection of strictly disjoint closed squared intervals certifies that many different lengths. The checker also counts using (1): replace the enclosures of \(x^2,L^2\) by their hull, give it weight two because the actual lengths are strictly different, and count only other intervals disjoint from that entire hull and from each other. Thus no overlapping unweighted rank is ever assumed different, and the strict inequality is an original mathematical premise, not a precision convention. Where ten home entries would certify ten different original lengths, only then may their exact original palette be used for lookups; no padded length participates in the chart. The repeated unit switch does not consume a second rank.

The verifier covers original \((D,x,\xi)\) by \([16/15,7/6]\times[3/40,9/20]\times[-1,1]\), all four home flags and both exterior support circle signs. It implements closed directed arithmetic on a \(2^{-24}\) grid, using exact safe integer products and BigInt when necessary, with directed correction of the division and square-root seeds. There is no floating angle computation. Intervals derived for \(L\), \(Q\) and the ordinary doubles deliberately overcount varying coordinates. Each split repeats its boundary; an unresolved depth or precision limit produces an open leaf, never an exclusion.

Reproduce with stdlib Node 20 or later:
```sh
env -u NODE_OPTIONS -u NODE_PATH node verify.js | diff -u replay.txt -
```
The cold exact run gives 97,303 nodes, depth 26, 33,308 metric leaves, 242 angular leaves, 12,647 rank leaves and 2,455 vacancy-witness leaves, with zero open. A contradiction in this chart therefore excludes the original one-occupied role. Nothing about the corresponding no-cut run is inferred: its second ordinary vacancy is a different constraint system.

[cut]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[turn]: https://github.com/blakestone-x/math/blob/a41603d00c45b98761376a92a9e11f37ec85265f/Erdos-132-convex-lattice/two-nonstar-both-cuts-analytic-seam-2718/theorem.md
