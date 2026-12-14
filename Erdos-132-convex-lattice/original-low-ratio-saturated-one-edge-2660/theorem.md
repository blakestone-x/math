# Original low ratio gives third-rank rarity in the saturated one-edge forest (2660)

Let \(S\) consist of \(n\) distinct planar sites with largest three lengths \(D>1>d\), minimum \(m\), and unordered multiplicity \(\mu\). Its diameter graph has \(k\ge4\) nontrivial components, one \(K_2\) and \(k-1\) actual paths of at least three vertices, with the other sites isolates. Use the original diameter word, marks and ordinary sides of [2640][base]. Assume no cuts, pins or selected seams, all switches marked, and **both unit legs and exactly one selected ordinary side at every jump**. Let \(a_3\) count the three-vertex paths and \(L\) the terminal leaves of multiedge paths with at least two singles. Put \(p=D^2-1\), \(\delta=1-d^2\).

**Theorem.** If
\[
                         D+d>2,\qquad \delta/m+m\le\sqrt3,
\]
then \(\mu(d)\le n-L-(k-1-a_3)\). The diameter is also rare. No restriction on order, palette, successive-rank ratio, or the min-to-seam threshold is used in this statement. This is not an unconditional deficit band: the original low ratio is a genuine hypothesis.

In particular, let \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The assumptions \(m\ge w\) and \(\delta\le p-2w^2\) imply the two displayed numerical hypotheses. Indeed \(p=w^2+\sqrt3\,w\), \(w>D-1\), and \(v(\sqrt3-v)\) is concave on \([w,1]\), with endpoint values \(p-2w^2\) and \(\sqrt3-1>p\) at the applicable diameter scale. This supplies the stated rarity in that portion of the weak-minimum all-\((2,1)\) case. It does not cover \(\delta>p-2w^2\) from \(m\ge w\) alone, the \(D+d\le2\) region, or arbitrary \(n=21\) configurations.

## 1. The original scale and unit-support cap

The four-component diameter exchange gives \(D\le\sec(\pi/8)<13/12\): among at least four projective diameter directions choose a gap at most \(\pi/4\), and both exchanged heads are across distinct components and within one. The strict rational comparison is \(\sqrt2>407/288\). From \(D+d>2\) it follows that \(d>11/12\) and
\[
               \delta<p-2(D-1)^2<p<\sqrt3-1,\qquad
               D^2<2d^2<1+d^2.
\]
In particular \(D<6/5\), as required by the adjacent-pivot comparison below. The original exterior/acute comparisons, visibility witnesses, two-step bound and original slot assignments in [2640 §§1–2][base] and [2594 §§2–3][many] have these local hypotheses: the strict active polygon, actual unit witnesses and \(D^2<1+d^2\), plus \(D+d>2\) for the active fallback. We use them with exactly their original sites, not a smaller recomputed rank scale. As in 2640 a bare-edge endpoint uses the unit step toward its mate as witness.

Here is a direct support cap from the **original** minimum. A point \(X\ne V\) at \(z=XV\in[m,1]\) cannot have two distinct \(d\)-targets both unit to \(V\) if those targets are strictly below one from one another. The two circle intersections, if distinct, have separation \(2\sqrt{1-\cos^2\theta}\), where \(2\cos\theta=z+\delta/z\). Concavity of \(z(\sqrt3-z)\), the original ratio at \(m\), and \(\delta<\sqrt3-1\) at \(z=1\) give \(z+\delta/z\le\sqrt3\). Thus their separation is at least one, a contradiction. In particular this holds when \(X\) and the two targets are supported isolates: each isolate sees every active center within one, and any two isolates are strictly below one because they cannot be a diameter pair or a cut. This replaces the bounded-\(\delta/p\) common-support estimate in the one-selected-side accounting.

## 2. Real path neighbors and the special columns

At a terminal pivot or a bare-edge endpoint \(U\), choose a terminal leaf mate \(V\), or the opposite bare-edge endpoint \(V\), and let \(P,Q\) be its two immediate active polygon neighbors. All these are original active sites. We have
\[
                     VP,VQ\le1,\qquad UP,UQ,PQ\le d.
\]
Every active polygon side is low by the two-diagonal test with a disjoint diameter from another component. The first two bounds hold because \(V\) is an actual leaf, with only diameter mate \(U\). For \(PQ\), at a \(P_3\) pivot or bare-edge endpoint, the two neighbors lie in its predecessor and successor blocks. These are distinct and nonadjacent in the cyclic list for \(k\ge4\), also across the wrap; only adjacent blocks can have a cross-unit leg. At a terminal pivot of a longer path, one neighbor is inside its own block on the pivot's row, distinct from both ends of its terminal diameter; the other lies across its one jump. Their cross pair is not either marked leg, and an unordered block pair meets at only one jump. This proves the stronger low bound, including at the ends of a \(P_4\).

If \(U\) is a bare-edge endpoint, both \(VP\) and \(VQ\) are the actual full legs. At a terminal pivot of a path on at least four vertices take \(U=P_2,V=P_1\) under reversal as needed. The neighbor from the other block sees \(V\) by the full incoming leg, and the other neighbor is \(P_4\) in \(U\)'s own row, satisfying \(VP_4=1\) by the marked original switch. Thus a single at \(U\) cannot tie both neighbors by the support cap just proved at \(V\). This is independent of the angular cap used for those columns in 2640.

At a \(P_3\) pivot, the two actual mates \(V_1,V_2\) each see one neighbor by its full leg and the other at most \(d\), the unmarked cross pair from that block. For a putative single \(X\) tying both, put \(U=(0,0),X=(1,0)\) and let the two neighbor heights be \(a,-b\) with \(a,b>0\). Strictness holds because its supported ray is strictly inside the two-neighbor angle by the original exterior-side comparison. Put \(z_1=UP,z_2=UQ\); horizontal coordinates are \((z_i^2+\delta)/2\). The inequalities \(2V\cdot P\ge p+z_1^2\), \(2V\cdot Q\ge p+z_2^2\) have an extra \(\delta\) at the actual low neighbor of each chosen mate. Multiplying by the opposite heights \(b,a\), summing, and using \(V_x\le D\), gives from both mates
\[
 M=\frac{b z_1^2+a z_2^2}{a+b}
 \ \ge\ (D+1)\left(1-(D-\tfrac12)\delta/p\right)>5/6.
\]
But \(a+b\le PQ\le d\), so the smaller height is at most \(d/2\). Its squared span is at most \(1+d^2-\sqrt3 d<3/10\) by inverting \(a^2=z_1^2-(z_1^2+\delta)^2/4\) on \(z_1\le d\) (and its analogous equation for \(b\)). The smaller span has at least half the total weight. Hence \(M<13/20\), contradiction.

Finally **no double** can use an outside-neighbor slot at any of these special centers. If \(XP=d,XQ=1\) for such an assignment, the same weighted dot products with any chosen diameter mate imply
\[
                     b(z_1^2-c_*)+a(z_2^2-D-1)\ge0,\qquad
 c_*=(D+1)(1-D\delta/p).
\]
Here the horizontal coordinate of \(Q\) is \(z_2^2/2\); this is exactly the actual unit opposite-neighbor condition for a double assignment. Write \(\sigma=D-1\). The inequality \(D+d>2\) gives \((1-d)^2<\sigma^2<c_*\), the second because \(\delta<(3-D)\sigma\). A possible solution must have \(u=z_1^2-c_*>0\). But the height formula gives
\[
  a^2=\frac{\big((1+d)^2-z_1^2\big)\big(z_1^2-(1-d)^2\big)}4>u/2 .
\]
Since \(b\le d-a<1-a\), the required left side is strictly less than \(u-a(D+u)<0\), where \(a>\sqrt{u/2}>\sqrt u/2\ge u/(D+u)\). This is a contradiction. These inequalities do not use a bounded \(\delta/p\) argument beyond \(D+d>2\), and apply in every chosen terminal reading, with strict positive heights ensured by the same original slot geometry.

## 3. Transfer of the supported and column accounting

We spell out why the numerical changes above leave the local one-selected-side count of 2640 intact. Its original virtual opposite-bracket comparison [2594 §4 (7)][many] uses the two-step bound, the exterior/unit witnesses and the acute scan checked in §1. Its seam bracket comparison uses the original inward height comparison and the partner's true supports, not the retained surplus. For the only other two-single obstruction, the genuine adjacent-pivot computation in [2594 §4][many], use its indicated half-angles \(e,h\) with upper endpoint \(\omega=\arccos(D/2)\). The two cosine inequalities give \(\sin e,\sin h\ge\sqrt{\delta\sigma/D}\), then the strictly separately convex expression for the squared distance minus \(1-p\) is
\[
                2\{(D-\cos e)(D-\cos h)-\sin e\sin h\}.
\]
If \(\delta\le\sigma\), its mixed corner maximum \(D\sigma=p-\sigma\le p-\delta\) is strict for the actual positive angles. If \(\delta>\sigma\), both sines exceed \(0.9\sigma\). On the reduced square its lower diagonal is \(<2\sigma^2\) (use \(D-\sqrt{1-.81\sigma^2}<1.17\sigma\)), the mixed values are negative (use \(D<1.2,\ \sin\omega>.8\)), and the upper diagonal is negative. The needed strict inequality \(2\sigma^2<p-\delta\) is exactly the consequence of \(D+d>2\) above. This verifies all the adjacent-pivot exclusions without borrowing a stronger deficit limit. No two-selected-side leaf comparison is used. The common-support cap used by the one-selected cases is now the original-minimum cap of §1.

In the column sum, all active marks are present and a remaining active fallback is only at an actual multiedge terminal leaf without single or selected side, by the same marked-flank diagonal sum with \(D+d>2\). There is no such fallback at a pivot or a \(K_2\) endpoint. At a nonspecial center its active/mixed column costs at most \(1+e_U\), with the \(L\) leaf savings. At a special center the two true slots cost at most \(e_U\): §2 excluded a double preset or one single paying both slots, and two actual singles can already pay two slots. This yields \(t+e-(2k-a_3)-L\) for the active and mixed contacts, where \(t\) counts actives and \(e\) singles.

For supported pairs, use the original **one-selected-side** cases of [2640 §3][base]. At a jump not incident to the \(K_2\), each unselected-side support nominates at most one expense: its actual extreme can have the selected double or one locally matched single as partner, and the common support excludes a second; a leaf's possible partners have the corresponding common-support restriction. A selected-shore single counted as a matched partner is not separately charged. Thus these jumps cost at most \(2(k-2)\). At the two jumps incident to \(K_2\), at most two path singles are charged across the two missing sides. From the bare endpoints themselves each missing side nominates one actual extreme, with duplicates counted only once; every partner of such a single has the opposite bare endpoint as support, so together these charge at most two. A different-component single pair spanning a jump would require both opposite ordinary slots absent in the same jump, impossible here. The two actual doubles there can supply at most one further cross-jump contact. This is the exact pooled count of five, not a separate bonus at each jump. Hence all supported pairs cost at most \(2k+1\). There are exactly \(k\) distinct doubles, so \(n=t+e+k\); the displayed bound follows.

## 4. Exact control beyond the earlier numerical bands

The following original geometry has \(21\) sites and \(k=4\), and its deficit ratio is strictly above \(839/1000\). It is a geometry control, **not** a ten-distance model or conjecture counterexample. Put \(p=61/2000\), \(D=\sqrt{1+p}\), \(u=\sqrt p/D\), and let \(\rho(x,y)=(x,D-y)\). Use
\[
 W=(0,0),\quad R=(0,D),\quad A=(-u,p/D),\quad N=(u,p/D),
 \quad B=(u,1/D),\quad S=(-u,1/D).
\]
Put \(V=(\sqrt{1-((1-p)/(2D))^2}-u,D/2)\), \(g=97/1000\), and
\(L'=(V_x-\sqrt{D^2-g^2},D/2+g)\), \(M'=\rho(L')\).
Let \(E_0=(L'-S)/|L'-S|\), \(a=(D^2+|L'-S|^2-1)/(2|L'-S|)\), and \(T=S+aE_0+\sqrt{D^2-a^2}JE_0,\ P=\rho(T)\), with \(J\) a counterclockwise quarter-turn. The diameter pairs \(WR,AB,NS,ST,AP,VL',VM'\) and active units \(WB,WS,RA,RN,TL',VA,VS,PM'\) follow by squared distance and the two real circle equalities defining \(T\). These are identities, not interval inclusions.

The active polygon order is \(W,N,T,V,P,B,R,S,L',M',A\), so select the four inward unit junctions on \(AW,WN,TV,VP\). The actual half-list is \((A,P),(A,B),(W,R),(N,S),(T,S),(V,L'),(V,M'),(P,A)\), with the last the half-period exchange, placing one selection at every jump. Add six singles on the unit circles at \(A,S,A,S,A,S\), by displacements \(((1-r^2)/(1+r^2),2r/(1+r^2))\) at \(r=.48,-.48,.59,-.59,.38,-.38\). The [exact control](controls.py) checks 165 strict ordered triples, all remaining rank bounds, and hence no cuts, pins or seams. There are seven diameters, 22 units, 181 lows with 104 rigorously separated, and precisely the two reflected pairs \(TM',PL'\) at \(d\). It gives \(0.98601<d<0.98603\), \(0.909<\delta/p<0.912\), \(D+d>2\), \(m>w\) and strict original low ratio. An explicit ratio-two ladder is checked as well, solely as a diagnostic; the geometry fails the small-palette condition.

Run **sha256sum -c 2660.sha256**, **python3 -IB verify.py | diff -u replay.txt -**, and **python3 -IB controls.py | diff -u controls-replay.txt -**. The numeric checker verifies only scalar guards. The proof supplies the structural neighbor and counting claims. No priority or unrestricted conjecture claim is made.

[base]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
