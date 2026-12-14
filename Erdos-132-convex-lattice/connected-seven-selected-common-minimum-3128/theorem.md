# A common selected minimum on a retained seven-vertex diameter path (3128)

**Abstract.** In a one-tree failure with at most 24 sites and seven retained vertices, every actual selected displacement is the minimum, strictly larger than the diameter gap. We remove the scale premise from the short-pair transfer at this path order. Below the gap, four pins and all five selectors would force a cycle of supported minimum pairs. The five selectors require that cycle to have at least fourteen vertices. This argument is separate from any numerical cover of small displacements.

Let \(S\) be \(n\) distinct planar sites, with greatest two distinct distances \(D>1\) and one. Write \(m\) for the least distance between distinct sites, \(\sigma=D-1\), and \(\mu(l)\) for the unordered-pair multiplicity of a realized length \(l\). A **failure** means fewer than two distinct lengths with \(\mu(l)\le n\). Assume that the original diameter graph apart from isolates is one tree. Suppress only the true leaves strictly intermediate in diameter fans, keeping the two extreme mates of every pivot. Assume that the retained path is \(P_0,\ldots,P_6\), in path order. This is a condition on a diameter **tree**, not on a seven-cycle or an arbitrary seven-site subpath in a larger tree.

An **actual selection** is a quadruple \(U,L,R,Y\) of distinct original sites with
\[
       UL=UR=D,\qquad YL=YR=1,\qquad Y\text{ a diameter-isolate}.
\]
Its displacement is \(q=UY\). An active site has a diameter mate. An isolate is supported if it has a unit partner anywhere, and otherwise is a pin. A cut is a unit pair of isolates. All counts and contacts below refer to original sites, including suppressed leaves.

**Theorem.** In a failure there is an actual selection, and for every such selection
\[
                      q=m\quad\text{or}\quad q\ge\sqrt2\,m.             \tag{1}
\]
If \(m\ge\sigma\), then every selection has \(q=m>\sigma\), so \(m=\sigma\) is impossible. If \(m<\sigma\), at least one of the following holds:

* There are at least nineteen distinct distances.
* All five retained pivots are selected, there are four pins and at most one suppressed leaf, and the convex hull of the supported isolates is a polygon with at least fourteen vertices, all of its sides of length \(m\).

**Corollary.** For \(n\le24\), a failure forces every actual selection to have \(q=m>\sigma\). This includes orders 23 and 24, with or without cuts and without any palette premise. In fact the second alternative above needs at least \(7+4+14=25\) sites, and the first is impossible since the diameter is rare and \(\binom n2<18(n+1)\) in this range. The common-minimum regime itself is not excluded here. Neither the whole retained-seven branch nor the full two-rare-distances problem is resolved.

## 1. Original ledgers and the gap between short ranks

Let \(u\) be the suppressed count, \(a=7+u\) the active count, \(i\) the pin count, \(N=n-a-i\) the number of supported isolates, \(s=u+i\), and \(b\) the number of selected pivots. The diameter is rare because its multiplicity is \(a-1\). Every nondiameter length is therefore rich, meaning its multiplicity is at least \(n+1\).

The order-free selection argument in [3054, §1][3054] applies since this is one tree with retained order at least six. Thus \(b\ge1\). Use [2265, §§1–2][2265] and [2946, §1][2946] before any special scale or minimum hypothesis. The selecting unit disk covers all mates of its pivot, so its two tight mates are the extreme mates. Accordingly \(U=P_j,\{L,R\}=\{P_{j-1},P_{j+1}\}\), \(1\le j\le5\). For each selected pivot the selecting site \(Y_j\) is unique (only the near intersection can lie within unit distance of the pivot), and the \(Y_j\) are distinct, since an isolate has at most two active supports. In particular
\[
          s\le b\le5,\qquad s+1\le b\ \text{if there is a cut}.         \tag{2}
\]
With no cut the number \(e\) of active unit pairs and the number \(J\) of two-support isolates satisfy
\[
        \mu(1)=e+N+J,\qquad e\le6,\quad J\le b+2,\quad e+J\ge8+s.
                                                                         \tag{3}
\]
Indeed the active candidates are four switches and the ordinary legs \(P_0P_6,P_1P_5\); the intermediate leaves do not change either row end. The two ordinary junctions account for the extra two in the bound on \(J\). With a cut, the occupied-jump argument giving (2) in [2946, §1][2946] uses the original cut graph and does not require that it be a single edge or a matching.

Let \(x=LR\) at an actual selection. By [2265], \(0<x<1\), and the near intersection gives
\[
 \begin{split}
 q&=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},&
 D^2&=1+q^2+2q\sqrt{1-x^2/4},\\
 \sigma&<q<w:=\sqrt{D^2-1/4}-\sqrt3/2
                  <2\sigma/\sqrt3.
 \end{split}                                                           \tag{4}
\]
The last strict inequality follows by comparing \(D^2-1=\sigma^2+2\sigma=w^2+\sqrt3w\) with its value at \(w=2\sigma/\sqrt3\). Our retained path is induced and the actual \(Y_j\) are diameter-isolates. Thus [3119, Theorem and §1][3119] supplies
\[
                      D<1.192511,\qquad q<.198799.                     \tag{5}
\]

To prove (1), suppose \(m<q<\sqrt2m\). Call a pair short if its length is at most \(q\). The original estimates of [2946, §§3–4][2946] have the following scale-free parts.

* There are at most \(u\) short active pairs. By [2787, Theorem A][2787] they join true sibling leaves since \(q<w\). A pair skipping an intermediate leaf would have length at least \(2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m\) by the fan chord formula. There is at most one retained true leaf per pivot.
* Write \(I=N+i\). There are at most \(2I-3+i\) short isolate pairs. Their straight graph is planar: at a crossing an angle of the quadrilateral is at least a right angle, giving a diagonal at least \(\sqrt2m\); an edge with a site in its interior has length at least \(2m\). Every supported isolate is strictly exposed among isolates by a unit disk about a support, so the planar bound follows by triangulating with at least \(I-i\) hull vertices. For collinear sites \(I-1\) suffices: \(I\ge2\) by a cut or by (3), which forces \(J\ge2\).
* Each active site has at most two short isolate partners. Their directions are within \(\rho=\arcsin(1/(2D))\) of **each** actual diameter mate ray. Indeed for short mixed distance \(z\) the directional cosine against a mate ray is at least \((D^2-1+z^2)/(2Dz)\), decreasing up to \(w\) since \(w^2<D^2-1\); at \(w\) it is \(\cos\rho\). Distinct short partner directions are more than \(.719\) radians apart since their cosine is at most \(1-m^2/(2q^2)<3/4<\cos(.719)\). For the maximum, \((z^2+z'^2-m^2)/(2zz')\) is increasing in both radii on \([m,q]^2\) as \(q<\sqrt2m\). The full cone width is \(2\rho<\pi/3\).

These bounds sum to \(2n-3+s\). Only \(s=5\) needs a further debit. It forces no cut by (2) and \(e=6\) by (3), so \(P_1P_5=1\). At least one of \(P_1P_3,P_3P_5\) is at least \(1/2\). Its pivot has two true mate rays making an angle at least \((1/2)/D>.41\). Their cone intersection, if nonempty, has width at most \(2\rho-.41<.719\), costing one partner. Hence there are at most \(2n+1\) short pairs in every case, contradicting \(\mu(m)+\mu(q)\ge2n+2\). This proves (1) without a lower guard on the displacements.

When \(m\ge\sigma\), (4) gives \(q<\sqrt2m\), hence \(q=m>\sigma\). For the remainder suppose \(m<\sigma\). Equations (1), (4) and (5) give
\[
                \sqrt2m\le q\quad\text{for each selection},\qquad
                m<.1406 .                                              \tag{6}
\]

## 2. When the active path is saturated

By [2956, strict case][2956], \(i\ge4\); its hypothesis \(2i\le7\) would give a rare minimum. If \(i=5\), (2) gives \(u=0,\ b=5\) and no cut. If \(i=4,\ b=4\), we likewise have \(u=0\) and no cut. In both cases (3) forces \(e=6\). Thus all four three-edge chords and both ordinary legs of the bare path are unit.

We show that this forces the first alternative in the theorem. As in [2265, §3][2265], the alternating diameter vectors rotate strictly in one sense with each turn in \((0,\pi/3)\). The squared three-edge chord for successive turns \(\alpha,\gamma\) equals
\[
 D^2-8D^2\sin(\alpha/2)\sin(\gamma/2)\cos((\alpha+\gamma)/2).
\]
It is strictly decreasing in either turn, so the turns alternate. With \(2\theta\) the sum of two consecutive turns, the rotation by \(2\theta\) sending \(P_0\) to \(P_2\) advances both rows. As in that reference, up to isometry
\[
 P_{2k}=r e^{2ik\theta},\qquad P_{2k+1}=-R e^{(2k+1)i\theta},
 \qquad r=\frac1{2\sin3\theta},\qquad R=\frac1{2\sin2\theta}.
\]
Here \(i\) in the exponent is the imaginary unit. The radii use the ordinary legs. Since \(P_0P_4<1\) by the active unit list and inducedness, \(\sin2\theta<\sin3\theta\), whence \(0<\theta<\pi/5\). The three-edge chord gives
\[
                    1=r^2+R^2+2rR\cos3\theta .
\]
For \(\pi/6\le\theta<\pi/5\) the right side is at most \(1/(4\sin^2(3\pi/5))+1/(4\sin^2(\pi/3))<1\). Below \(\pi/6\) it decreases strictly. The reference path of [3119, §1][3119] satisfies this equation there, so it is precisely the present path.

For transparency, [verify.py](verify.py) checks all five choices of four selectors. Put \(z=\cos\theta\), enclosed in \((.917769770570,.917769770571)\) by [3119]. Each \(Y_j\) is on the radial line of \(P_j\), since the mate chord is perpendicular to this line. The near intersection shifts inward by (4), with \(x=1/(4z^2-1)\) at odd pivots and \(x=1/(2z)\) at even ones, from the row radii. Its radius remains positive. A site of index \(j\) and radius \(v\) and one of index \(k\) and radius \(v'\) have squared distance
\[
          v^2+v'^2-2(-1)^{|j-k|}vv'T_{|j-k|}(z),\qquad
                 T_l(\cos\theta)=\cos(l\theta).
\]
For each of the five subsets there are at least nineteen pairwise disjoint positive intervals among the squared distances, proving the required lower bound. This is not an assertion that only nineteen distances occur.

It remains to treat \(i=4,\ b=5,\ u\le1\).

## 3. Four pins cost at most twelve minimum pairs

Call pairs at distance \(m\) contacts. Let \(B\) be the set of \(N\) supported isolates and let \(L\) count isolate contacts involving a pin, with pin–pin pairs counted once. We prove \(L\le12\) using (5)–(6). The proof adapts the four-pin argument of [2956, §§2–3][2956] to a larger diameter at small minimum.

For each \(Z\in B\) choose one actual unit partner \(A_Z\) and write \(n_Z=Z-A_Z\). Every isolate lies in its closed unit disk; hence for other isolates \(W\),
\[
 n_Z\cdot(Z-W)\ge|Z-W|^2/2,\qquad
          |Z-W|\le |n_Z-n_W|\le |Z-W|+D\quad(W\in B).
                                                                         \tag{7}
\]
The first inequality is strict if \(W\) is a pin. The lower chord bound follows by adding the two disk inequalities. The normals strictly expose their sites among isolates; distinct ones are separated by at least \(\beta=2\arcsin(m/2)\). In angular comparisons below the degree sign indicates conversion; in particular \(\beta\ge m\) in radians.

Use the margin lemma [2956, §2][2956]: for a connected set of pins \(Q\) in the contact graph, if all normals at their supported contacts fit in an arc of width strictly less than \(120^\circ+\beta\), the contacts inside \(Q\) and those from \(Q\) to \(B\) number at most \(3|Q|\) together. Its proof requires only (7), strictness against pins and minimum separation; it charges no contact to an outside pin. It applies also to each component of an induced pin subgraph.

For a pin set of contact-graph diameter at most two, its supported contacts are pairwise at distance at most \(4m\). If \(m\le.13\), then \(D+4m<\sqrt3\), so (7) puts their normals in one arc narrower than \(120^\circ\): lift about any one, and spread below \(240^\circ\) forces spread below \(120^\circ\). Otherwise the pair angles are below \(123^\circ\) since \(D+4m<2\sin61.5^\circ\). They fit in an arc narrower than \(123^\circ\). Indeed, if not, lifting about any one would put the extremes more than \(237^\circ\) apart. The reference and extremes give three circular gaps less than \(123^\circ\), hence each greater than \(114^\circ\). All three unit partners would be pairwise at distance greater than \(2\sin57^\circ-4m>1\), forming a forbidden diameter triangle. Since here \(\beta>.13\) radians \(>3^\circ\), the margin lemma applies again.

The only remaining connected component type is a four-vertex pin path \(X_1X_2X_3X_4\). For each \(j\) let \(C_j\) consist of supported contacts of \(X_j\), with \(k_j=|C_j|\). Applying the preceding bound to singletons, edges and three consecutive pins gives \(k_j\le3\), consecutive sums at most five and consecutive triple sums at most seven. If \(L>12\), then \(\sum k_j\ge10\), since the pin graph has three edges. This forces \((k_1,k_2,k_3,k_4)=(3,2,2,3)\).

The pair angles between normals in groups at index difference at most \(1,2,3\) are respectively below \(108^\circ,123^\circ,143^\circ\), since
\[
 D+3m<2\sin54^\circ,\quad
 D+4m<2\sin61.5^\circ,\quad
 D+5m<2\sin71.5^\circ .
\]
In a single group the angle is below \(104^\circ\) from \(D+2m<2\sin52^\circ\). Lift about a normal from \(C_2\); groups 1–3 lie within \(108^\circ\), group 4 within \(123^\circ\). Every pair except a possible pair from groups 1 and 4 already realizes its smaller angle on this lift: the difference is below \(231^\circ<360^\circ-123^\circ\) if not both in group 4, and below \(246^\circ<360^\circ-104^\circ\) if both are there.

Suppose a pair from groups 1 and 4 wraps. Together with the reference, it gives successive circular gaps (reversing sense if needed) below \(108^\circ,123^\circ,143^\circ\), thus above \(94^\circ,109^\circ,129^\circ\), respectively. Indeed a wrapped lift difference must exceed \(217^\circ\), so the reference lies strictly between the pair on the lift. Their three unit-partner distances are greater than
\[
             2\sin47^\circ-3m,\quad
             2\sin54.5^\circ-4m,\quad
             2\sin64.5^\circ-5m
\]
respectively, all greater than one, again impossible. The whole lift therefore has width below \(143^\circ\).

A spread less than \(120^\circ+\beta\) finishes by the margin lemma. Otherwise the extremes belong to the two endpoint groups, because for \(m\le.13\) the angle at index difference at most two is below \(120^\circ\), and for \(m>.13\) it is below \(123^\circ<120^\circ+\beta\). In both regimes the extreme normal chord exceeds \(D+4m\). By (7) their supported sites are more than \(4m\) apart, giving \(X_1X_4>2m\). Hence the two endpoint groups lie in strictly separated radius-\(m\) disks. The intervals spanned by their normals on this lift are disjoint: otherwise, since they furnish the outer extremes and cannot share a normal, their four interval endpoints alternate. Strictly exposing normals follow the vertex order on the convex hull, so chords joining the two extreme sites of each group would cross, contradicting separation. The gap between the intervals is therefore at least \(\beta\).

Each endpoint group has width at least \(60^\circ+\beta\), by the three-contact argument of [2956, §3, order eight][2956]. To recall it, center its interval of width below \(104^\circ\) at zero. Its three pin-to-contact rays lift to \((-150^\circ,150^\circ)\), in order \(d_1<d_2<d_3\), with gaps at least \(60^\circ\). For the first ray's normal angle \(\alpha\), put \(z=(d_1+d_2)/2\). Applying (7) against the second contact gives \(\sin(z-\alpha)\ge m\sin((d_2-d_1)/2)\ge m/2\). Here \(z-\alpha>-90^\circ\) by strict pin exposure, and \(z<60^\circ,\ |\alpha|<52^\circ\); thus \(\alpha\le z-\beta/2\). Reflection gives the last normal angle at least \((d_2+d_3)/2+\beta/2\). This proves the asserted width.

The full spread is then at least \(120^\circ+3\beta\), so the extreme chord is at least \(2\sin(\pi/3+3m/2)\). But
\[
                        D+5m<2\sin(\pi/3+3m/2).
\]
Indeed the right side minus \(5m\) decreases, and at \(m=.1406\) one has \(\sqrt3\cos(.2109)+\sin(.2109)>1.192511+5(.1406)\). This contradicts (7) since the four-pin path puts the extreme sites at most \(5m\) apart. We have proved \(L\le12\).

## 4. The supported minimum cycle

For \(m<\sigma\) no mixed contact is possible since a diameter mate would be more than one away from the isolate. At most \(u\) active contacts occur, as in §1. The contacts within \(B\) are hull sides by [2956, §4][2956], since (7) holds and \(D+m<\sqrt3\); all \(N\ge5\) supported sites are strictly exposed. Thus
\[
           u+N+12=n+1\le\mu(m)\le u+N+L\le u+N+12 .
\]
In particular the polygon on \(B\) has all \(N\) sides equal to \(m\). This **contact cycle** is on supported isolates; it is not a diameter cycle.

For consecutive selectors \(Y_j,Y_{j+1}\), one has \(Y_jP_{j+1}=1\) and \(Y_{j+1}P_{j+1}<.198799\), so
\[
                         Y_jY_{j+1}>.801>5m .
\]
Their cyclic distance is at least six steps. For \(N\le12\) this is impossible since \(Y_2\) needs two distinct such vertices. If \(N=13\), the allowable steps are \(+6,-6\) modulo 13. Distinctness of the five sites prohibits reversal, so \(Y_1,Y_5\) differ by \(24\) or \(-24\), hence are two steps apart and \(Y_1Y_5\le2m\). Moreover \(6m>.801\), so \(m>.1335\), every \(q\ge\sqrt2m>.188\), and (4) gives \(D^2>1+.188^2+\sqrt3(.188)>1.16^2\).

Let \(T\) be the total turn of the alternating diameter vectors on the retained path. The five-turn product bound of [2956, §1][2956] gives
\[
       \pi>T\ge 2\sqrt6\,\arccos((D+1)/(2D))
          \ge 2\sqrt6\,\sqrt{1-1/D}>2(.9).
\]
The first and last vectors differ by a vector of norm \(2D\sin(T/2)\), bounded above by \(P_0P_6+P_1P_5\). As \(P_0P_6\le1\), we have
\[
  P_1P_5\ge2D\sin(T/2)-1>
       2(1.16)(.9-.9^3/6)-1>.8 .
\]
Consequently \(Y_1Y_5>.8-2(.198799)>2m\), a contradiction. Thus \(N\ge14\), proving the second alternative. \(\square\)

## Verification

Run `python3 -IB verify.py | cmp - replay.txt` against the [transcript](replay.txt). Only the standard library is needed. The six [pinned antecedents](antecedents.tsv) give exact text hashes. In §2 the checker uses intervals with integer endpoints scaled by \(10^{70}\), outward rounding in products and reciprocals of sign-definite intervals, and floor integer square root with one extra upper unit. It sorts all squared-distance intervals by upper endpoint and accepts one only if its lower endpoint strictly exceeds the previous accepted upper endpoint (initially zero). Thus an accepted count certifies a lower bound even without proving equalities between nonseparated intervals. For the scalar estimates the checker uses rational Taylor lower bounds for sine through degree seven and cosine through degree six; degree arguments use \(3.14<\pi\) for lower sine bounds on the first quadrant. It also checks all \(4^4\) pin rosters and enumerates allowed paths up to translation on the short cycles. No floating-point comparisons are used.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3119]: https://github.com/blakestone-x/math/blob/3dd7f12dc3ee8b02fb8ef893c669a9957fccb9ed/Erdos-132-convex-lattice/sharp-selected-displacement-seven-path-3119/theorem.md
