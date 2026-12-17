# The cap, paired-Y and strip phases for two exceptional areas in a rectangle

## Abstract

A height-one rectangle has free walls and prescribed label areas. If all but two areas are at least \(166\) and the remaining two are at least \(9/25\), an exact two-score test determines both the minimum and **every** minimizing partition. The number of large labels is arbitrary, at least two. The phase boundary has a strict maximum at the single-cap cutoff. For a whole interval of fixed larger exceptional areas, increasing the smaller area gives three successive geometries: a cap, a two-junction cluster, then all strips. At the peak all three tie. The lower bound allows disconnected finite-perimeter competitors.

The proof combines transverse localization with the rectangular three-label chart, the flat-torus double-bubble theorem, and a comparison that rules out mass split between distinct cuts except in the separated cap or strip geometries. All decimal bounds in the proof are rational.

## 1. Statement and exact selection rule

Let \(r\ge2\) be an integer. In \((0,W)\times(0,1)\) prescribe \(r\) ordinary areas \(b_i\ge166\) and two exceptional areas
\[
                 9/25\le a\le b,\qquad W=a+b+\sum_i b_i .
\]
Minimize \(L=\tfrac12\sum_i P(E_i;(0,W)\times(0,1))\), summing over **all** labels, up to null sets. There is no connectivity restriction. Scale lengths by the physical short side and areas by its square before applying the rule.

Write
\[
 K=\sqrt{4\pi/3-\sqrt3},\quad h=K^{-2},\quad
 \phi(v)=\min(1,K\sqrt v),\quad g=\pi/6+\sqrt3/4,\quad
 d=3/2-g .
\]
Thus \(.407<h<.408\) and \(.543<d<.544\). Let \(H(A,B)\) denote the **score of the three-wall Y**, not the minimum over all three-label geometries: it is \(D\) at the unique inverse of [3079, §4, (7)][Y] with \(A\ge B\), recalled in §2. Put
\[
 \bar v=\min(v,.85),\qquad
 J(a,b)=2H(\bar b/2,\bar a/2),\qquad
 C(a)=2+\phi(a).
\]
The clipping only simplifies the formula for very large exceptional areas; \(J>3\) whenever \(b\ge.85\).

**Theorem.** The minimum is
\[
               \boxed{\,r-2+\min\{C(a),J(a,b)\}\,}.                    \tag{1}
\]
Use every winning entry, including all ties, in the following list.

* **Paired Y, score \(J\).** Order the ordinary labels along the long axis and choose any neighboring pair. At their common cut put two three-wall Ys of areas \(b/2,a/2\), mirror images across that cut, with matching labels on its two sides. The two exceptional labels meet opposite long walls, in either order. Their common interface is curved if \(a<b\) and straight if \(a=b\). Start with the two ordinary widths increased by \((a+b)/2\) each. All other ordinary cuts remain straight.
* **Single cap, score \(C\), if \(a\le h\).** Order all labels except the area-\(a\) label in full-height strips. At any neighboring cut place the area-\(a\) label as the cap of [3079, §2][Y] against either long wall, increasing the starting widths of the two neighbors by \(a/2\) each. In particular one neighbor may be the area-\(b\) label.
* **All strips, score \(C\), if \(a\ge h\).** Use full-height strips of the prescribed widths in any order.

Every minimizer is one of these, and each listed winning placement attains (1).

**Phase boundary.** For \(.36\le a\le d\) there is a unique \(b=B_*(a)\ge a\) at which \(J=C\). Below it \(J\) wins and above it \(C\) wins. For \(a>d\) only strips win. The continuous function \(B_*\) increases strictly on \([.36,h]\) and decreases strictly on \([h,d]\), ending at \(B_*(d)=d\). Thus \(a=h,\ b=B_*(h)\) is a triple tie. For every fixed \(b\) in
\[
        \max\{B_*(.36),d\}<b<B_*(h),
\]
as \(a\) increases from \(.36\) to \(b\), the unique winning geometries away from the two ties are successively cap, paired Y and strips (up to the placements above). This is a nonempty open interval. No numerical test for exact ties is required.

## 2. The Y chart, the trials and the clipping

Set \(\beta=\pi/6,\ z=1-y,\ t=2y-1,\ 1/2\le y<1,\ 0<x<1\), and
\[
 \delta=\arctan\!\frac{t}{\sqrt3+2yz/x},\quad v_\pm=\beta\pm\delta,\quad
 M(v)=\frac{v-\sin v\cos v}{2\sin^2 v},\qquad Q(v)=\frac{v}{\sin v}
\]
with \(M(0)=0,\ Q(0)=1\). In [3079, §§3–6][Y],
\[
 \begin{aligned}
 A&=xy+y^2M(v_+)-x^2M(\delta),&
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 T&=A+B=x+y^2M(v_+)+z^2M(v_-),&
 H&=xQ(\delta)+yQ(v_+)+zQ(v_-).
 \end{aligned}                                                         \tag{2}
\]
Here \(0\le\delta<\beta\). We use the following results of (5), (7), (8), (10) there:
\[
 \begin{aligned}
 &.18<M(\beta)<.182,\quad .4<M(2\beta)<.41,\quad
 1/3\le M'(v)\le M'(\beta)<.38\quad(0\le v\le\beta),\\
 &M'(v)<.53\quad(0\le v\le2\beta),\qquad
 A-B\ge(x+.18-.44x^2)t,\\
 &H\ge T+g-(g-\pi/4)t^2\ge T+\pi/4,\qquad
 dH=p_A\,dA+p_B\,dB,\\
 &p_A=\sin(v_+)/y,\qquad p_B=\sin(v_-)/z=p_A+\sin\delta/x .
 \end{aligned}                                                         \tag{3}
\]
The inverse exists uniquely throughout
\[
             B\ge.10,\quad B\le A,\quad .28\le T\le.91 .               \tag{4}
\]
Indeed the upper allowed \(B\) is \(T/2\), included, and the excluded lower endpoint is \(M(\beta)\max(0,T-M(2\beta))^2<.182(.51)^2<.10\). In particular (4) covers the entire clipped score in (1). On (4) we have \(0<p_A\le p_B\le3\). The tangent bound for sine at \(\beta\) and \(\delta\le t/\sqrt3\) give \(p_A\le1\). If \(x>1/4\) use the difference formula in (3). Otherwise \(z\ge1/6\), since \(z<1/6,\ x\le1/4\) imply \(B\le1/24+.182(1/36+1/16)<.10\); use the quotient by \(z\).

At fixed sum the score increases weakly with the smaller area by (3), and strictly before equality. At equal areas \(H(T/2,T/2)=T+g\). Thus \(J\le a+b+2g\). Also \(J(.36,.85)>3\). Indeed \(T=.605,\ A-B=.245\) there, so \(x>T-.41=.195\) and (3) yields \(t<.69\). Now \(T-x<.41(y^2+z^2)=.205(1+t^2)\), so \(x>.30\), hence \(t<.56\). Using \(.9566<g<.9567,\ g-\pi/4<.172\) gives \(2H>3\). By monotonicity in each coordinate this proves the clipping assertion.

For \(b<.85\), each half of the paired Y fits by [3079, §4][Y]: apply the short-axis construction with ordinary area equal to that of its respective neighbor. The two stem tips match on the chosen cut with opposite tangents; the traces coincide so the cut itself costs nothing. Each neighbor loses exactly \((a+b)/2\) in area. Unequal areas force \(y>1/2,\delta>0\), so the separator has nonzero curvature. The single cap has depth \(\sqrt{3a}/K\le\sqrt3 h<1\) and tip offsets \(\sqrt a/K\le h\); both neighboring starting widths are at least \(.36+a/2>h\). Its score follows from replacing a unit cut by length \(1+K\sqrt a\). The all-strip trial is immediate. This proves the upper bound in (1).

## 3. Localization and the possibility of two separate blocks

Use the regular representative of any minimizer from [2673][R]. Take one trace-good pure transverse cut per ordinary label by [3357, §1][S] (\(B_2=166\)), avoiding the finitely many junctions, arc tangencies and transverse interface segments. The cuts divide the rectangle into two ends and \(r-1\) interior blocks, with lengths adding exactly. Merge the two exceptional colors for a block lower bound. If \(w_j\) is their combined area in block \(j\), [3352, §2][C] gives at least \(\phi(w_j)\) at an end and \(1+\phi(w_j)\) in an interior block. In the latter case the two distinct ordinary trace colors are kept and every other ordinary color is absorbed into one of them before adding pure collars.

Write
\[
 s=a+b,\qquad q=\min(a,h),\quad p=K\sqrt q=\phi(a),\quad
 s_*=2-2g+p,\qquad V=\min\{C(a),J(a,b)\}.
\]
Then
\[
 \sum_j\phi(w_j)\le V-1\le\min\{1+p,s+2g-1\}.
\]
If all \(w_j\le h\), the sum is at least \(K^2s>s+2g-1\), since \(s\ge.72\). Hence one block has \(w_j>h\). Call it dominant and put \(u=s-w_j\).

By subadditivity \(\phi(u)\le p\). If \(u\ge h\), we must have \(p=1\) and \(\sum_{i\ne j}\phi(w_i)=1=\phi(u)\). Only one other block has positive mass by strict subadditivity on positive summands. If \(u<h\), then \(u\le q\); equality \(u=q\) likewise implies \(V=2+p\) and equality for all block comparisons, with just one positive block outside the dominant block. In both equality situations the two positive blocks each contain just one exceptional label. Indeed the combined exceptional carrier in each equality block is connected by [3352, §§2–3][C], and no length was lost upon merging. Two distinct colors there would give positive relative interface inside that carrier. The two exceptional labels therefore lie in separate blocks. The same equality rule gives the all-strip or single-cap drawings of §1, with the cap allowed only for area at most \(h\). Conversely those placements have already been constructed.

It remains to treat \(0\le u<q\). The sorted masses \(m\le n\) inside the dominant block obey
\[
 m+n=s-u=:S,\quad a-u\le m\le a,\quad n\le b,\qquad
 s\ge \ell(u):=2-2g+K\sqrt u.                                        \tag{5}
\]
Both masses are positive. The other blocks cost at least their total number of interior blocks plus \(K\sqrt u\).

## 4. The dominant block at a short end

Merge its ordinary labels, appending a pure ordinary collar large enough to make the ordinary area greater than \(1+b\). By [3079, §1][Y], the lower bound is the minimum over the baseline, corner and three-wall scores for \(m,n\). The rest costs at least \(r-1+K\sqrt u\). We compare each end score plus \(K\sqrt u\) with \(V-1\).

**Baseline.** The strip score \(2\) suffices, with equality only at \(u=0,\ V=3\). The cap score \(1+K\sqrt m\) gives at least \(1+K\sqrt a\ge1+p\) after including \(K\sqrt u\), strictly if \(u>0\). Thus baseline equality gives exactly the eligible strips or cap at the end, including their tie.

**Corner.** If available, \(n<1/\pi<.319\). Also \(S>.51\): for \(u\le.2\) use \(s\ge.72\); otherwise use \(S\ge\ell(u)-u\), increasing for \(.2\le u\le h\). Thus \(m/n>.293\), above the crossover in [3079, §3][Y]. Only the two-quarter score applies. By concavity, \(\sqrt m+\sqrt n\ge\sqrt{a-u}+\sqrt b\) since the sorted pair lies between that endpoint and equality. Consequently
\[
 \sqrt\pi(\sqrt m+\sqrt n)+K\sqrt u>K(\sqrt a+\sqrt b).
\]
For \(b\ge h\) the latter is at least \(1+p\). For \(b<h\) it exceeds \(1.2\cdot1.567>s+2g-1\).

**Three-wall.** For any available chart \(H(n,m)\), (3) gives \(H\ge S+\pi/4\). If \(.01\le u<h\), then \(\pi/4+K\sqrt u-u>2g-1\) by monotonicity on that interval. This is strict as required. Suppose henceforth \(u<.01\), so \(m>.35,\ S>.71\). If \(S\ge1.215\), already \(H>2\).

For \(.71<S\le.95\), we have \(x>S-.41\), so (3) gives
\[
 t\le \frac{S-.70}{S-.23-.44(S-.41)^2}<.43 .
\]
For the last inequality the denominator is positive and \(.43\) times that denominator minus \(S-.70\) decreases to a positive value at \(.95\). Thus \(H>S+2g-1\), and \(K\sqrt u\ge u\) pays for the difference \(s-S\).

For \(.95\le S<1.215\), \(x>.54\). Refine (3) by inserting the bounds on \(M'\) into (2):
\[
 n-m\ge (x+.18)t+\big((1+t^2)/6-.76x^2\big)\delta\ge .68t .
\]
Indeed \(y^2+z^2=(1+t^2)/2\) and \(M(\delta)\le.38\delta\); the last inequality uses \(\delta\le t/\sqrt3\) with the negative coefficient \(1/6-.76x^2\), and the resulting quadratic \(x+.18+(1/6-.76x^2)/\sqrt3\) is increasing on \([.54,1]\).

Here \(n-m\le S-2q+.02\). Since \(.36\le q\le h\),
\[
 1.02<s_*<1.09,\qquad s_*-2q+.02<.328;
\]
the latter expression decreases with \(q\). For \(S\le s_*\), (3) therefore gives
\[
 H\ge S+g-.172(.328/.68)^2>S+2g-1.
\]
For \(S\ge s_*\), the lower bound
\[
 S+g-.172((S-2q+.02)/.68)^2
\]
increases on \([s_*,1.215]\), so is greater than \(s_*+2g-1=1+p\). This excludes three-wall equality and completes the end analysis.

## 5. Large spill from an interior block is impossible

Let the dominant block now be interior. Append two matching pure collars and merge all its ordinary labels into a single exterior. Write \(D_0\) for the merged length. By (5) and the other block bounds,
\[
                  D_0+K\sqrt u\le V\le\min\{2+p,s+2g\}.              \tag{6}
\]
Put \(f(v)=\min(1,\sqrt{\pi v/2})\). The merged length is half the sum of the relative perimeters of the two exceptional sets and their union. Each of these sets is absent near both short ends. By [3360, §1][E] and concavity of \(f\),
\[
 D_0\ge f(m)+f(n)+f(s-u)
     \ge f(q-u)+f(s-q)+f(s-u).
\]
The final bound uses \(m\ge q-u,\ n\le s-q\) at fixed sum.

Suppose \(.15\le u<q\). For fixed \(q,u\), the expression
\[
 f(q-u)+f(s-q)+f(s-u)+K\sqrt u-\min\{2+p,s+2g\}                    \tag{7}
\]
is concave in \(s\) on \([\ell(u),s_*]\) and nondecreasing above \(s_*\). The interval is nonempty by \(u<q\); all square roots are defined even at its left endpoint. We show (7) is strictly positive at both endpoints, contradicting (6).

At \(s=s_*\) the middle two \(f\)'s are one: \(s_*-q>2/\pi\) since \(2-2g+K\sqrt q-q\) increases on \([.36,h]\) and its initial value exceeds \(.66\). Thus (7) is
\[
                f(q-u)+K\sqrt u-p .
\]
It is concave in \(u\), zero at \(q\), and strictly positive at \(.15\) since \(f(.21)+K\sqrt{.15}>1\ge p\).

At \(s=\ell(u)\), (7) becomes
\[
            f(q-u)+f(\ell(u)-q)+f(\ell(u)-u)-2 .
\]
This also is concave in \(u\), since \(f\) is increasing weakly and concave, and the three arguments are concave. At \(q\) it is zero. At \(.15\), \(\ell(.15)>.69\), and it is at least
\[
                 f(.21)+f(.282)+f(.54)-2>0.
\]
The strict endpoint conclusions follow by interpolation to \(q\) from below. We have proved
\[
              0\le u<.15,\qquad m\ge a-u>.21,\qquad
              K\sqrt u\ge4u,                                         \tag{8}
\]
with strictness in the last inequality at positive \(u\).

## 6. A planar comparison

Let \(P(t,n)\) denote the optimal planar perimeter for two areas \(t/2,n/2\), where \(0<t\le n\). Put \(G=2\pi/3+\sqrt3/4,\ R_0=\sqrt{2G}\). We need
\[
P(t,n)\ge R_0(\sqrt t+\sqrt n).                                \tag{9}
\]
The unique planar minimizer is standard by [Foisy et al.][F]. Its smaller chamber has pressure at most \(\sqrt{G/(t/2)}\) relative to the exterior by [Paolini–Tamagnini, Lemma 3.7][PT]. Vary a compactly supported part of its external arc outward to increase \(t\) by \(\eta\) while leaving the other area fixed. The smooth bump has positive area derivative and first length variation equal to curvature times area variation. Therefore
\[
\limsup_{\eta\downarrow0}\frac{P(t+\eta,n)-P(t,n)}\eta
\le\sqrt{G/(2t)}\qquad(0<t<n).
\]
The profile is continuous at positive masses: for two nearby area vectors, scale the first minimizer down by the largest factor at most one making both scaled areas no larger than their targets, then fill the deficits with remote disjoint disks. That factor tends to one and the added length tends to zero; exchange the vectors to get continuity. Hence \(P(t,n)-R_0\sqrt t\) is nonincreasing. Indeed if it increased over an interval, subtract a line of positive slope smaller than the secant slope; the resulting function has negative upper right derivative everywhere before the right endpoint, yet attains its minimum somewhere before that endpoint. At equal masses the two outer arcs and the straight chord give \(P(n,n)=4\sqrt{Gn/2}=2R_0\sqrt n\), proving (9).

## 7. Four compact comparison types and zero spill

Reflect the collared, merged block across its long walls, identifying the two reflected ends in the short direction. Scale lengths by \(1/2\): the result has circumference one, enclosed areas \(m/2,n/2\), and length \(D_0\), since reflection doubles length, scaling halves it, and matching traces add no seam. Extend the exterior in the long direction and close up in a rectangular torus long enough that the exterior area exceeds ten. This is a piecewise smooth competitor, with possible disconnected regions.

Take a minimizing double bubble on this torus, of length \(D\le D_0\). By [Corneli et al., Main Theorem 6.1][T] there are just four types, since the torus is not hexagonal. The exterior can be kept as the designated exterior when cutting back open: mixed transverse fibers have total parameter measure at most \(D\le3\) by slicing, whereas the exterior area exceeds ten. There is a pure transverse exterior circle disjoint from the minimizing interface, by regularity and a generic choice. Cut there, extending both ends by the exterior. The resulting types are precisely the planar standard bubble, standard chain, band lens and double band of [T, Corollary 6.3][T]. Indeed the exterior contains the cut circle, so cannot be a contractible chamber, and any wrapping interfaces or chain axis must follow the circumference direction. The band lens has one contractible lens and the other finite label forms the band. We can use the same reasoning on the actual closed competitor in equality, cutting in its added exterior.

By (6), \(D+K\sqrt u\le V\).

* **Planar standard.** Unroll the standard bubble to the plane. By (8),
\[
 \sqrt a+\sqrt b-\sqrt m-\sqrt n\le
            \frac{u}{\sqrt{.36}+\sqrt{.21}}<u
\]
for positive \(u\), with difference zero at zero. By (9), \(D+K\sqrt u\ge R_0(\sqrt a+\sqrt b)>V\). Indeed \(2.24<R_0<2.25\); if \(b\ge.85\), the right-hand planar bound exceeds 3. Otherwise \(R_0\sqrt v-v\) increases on \([.36,.85]\) with value above \(.984\) at \(.36\), so the planar bound exceeds \(s+2g\).
* **Double band.** It costs \(3\), so equality requires \(u=0,\ V=3\).
* **Band lens.** Its cost is \(2+K\sqrt v\), where \(v\) is either \(m\) or \(n\), by [T, Proposition 7.3.1][T] with lens area \(v/2\). Including the spill gives at least \(2+K\sqrt a\ge C(a)\), strictly if \(u>0\). Equality requires \(u=0,\ v=a\le h,\ V=C(a)\).
* **Standard chain.** In [T, Propositions 7.2.1–7.2.2][T], use \(z=C_1,\ y=C_2=1-z,\ x=C_3,\ \theta_1=\beta-\delta,\ \theta_2=\beta+\delta\). For unequal pressures \(z<1/2\) and the chord formula gives the arctangent in (2); for equal pressures use \(z=y=1/2,\ \delta=0\). The unit-chord segment function in [Corneli et al., (7.1)][T] is \(M/2\). Thus those formulas give \(D=2H\) in (2). Since \(2H\ge2(x+1)\) and \(D\le3\), \(x\le1/2\); consequently the ordering in (3) applies and \(A=n/2,\ B=m/2\). Moreover \(T<.5+.41=.91\), while (8) gives \(T>.285,\ B>.105\).

For this last case let \(m'=\min(m,.85),\ n'=\min(n,.85)\). Decrease \((n/2,m/2)\) linearly to \((n'/2,m'/2)\), then increase to \((\bar b/2,\bar a/2)\). Both segments lie in (4): if any clipping occurs the clipped sum divided by two is at least \((.85+.21)/2\), and the ordering persists. The second total increase is at most \(u/2\). Integrating (3) with the bounds from (4) gives
\[
                   D\ge J(a,b)-3u .
\]
By (8), positive spill is impossible. Thus equality requires \(u=0,\ J(a,b)=V\), in particular \(b<.85\).

## 8. Restoring the original label geometry

Each possible lower comparison has now reached or exceeded the trial. In the remaining interior equalities the actual closed competitor itself minimizes and merging lost zero length. The reflection used in doubling is across the long walls and preserves the two exceptional labels separately.

For a double band its quotient gives consecutive exceptional strips. For a band lens the two lens junctions lie on one circumferential interface of the band. Reflection interchanges them: it cannot fix a triple junction while preserving three different label sectors. Its fixed lines bisect the complementary circumferential intervals, so one passes through the lens midpoint. The quotient is exactly a wall cap on one of the two band cuts, by [T, Figure 28 and Proposition 7.3.1][T] and the cap dimensions of §2 after undoing the scaling.

For a standard chain the four junctions form the rectangle of chords in [T, Figure 29][T]. The reflection preserves the axial coordinate. Again it cannot fix a triple, so it interchanges the two junction heights on the circumference. Its fixed lines bisect the two complementary intervals between them. Each exterior arc therefore halves at its wall tip, with the two separator arcs producing the common stem of the reflected Ys after rescaling. This is exactly the paired-Y geometry in §1; the parameters are unique by (4).

In all three quotients the open exterior in the collared block has two connected components, meeting the respective ordinary collars. Since no length was lost in merging, the original ordinary labels have zero relative variation inside each component and hence are constant there, fixed by the trace colors. For an end equality the one ordinary carrier is likewise fixed by its collar, and [3079, §§1–2][Y] gives precisely the baseline cap or strips. With no exceptional mass left outside this block, every other interior block costs one and each other end zero. These restore the single straight transverse cut or the monochromatic end by [3352, §3][C]. The same argument there restores all ordinary labels in the two-block equality of §3. Gluing along the chosen pure cuts now gives exactly §1.

## 9. The phase boundary and its peak

First \(J(a,a)=2a+2g<C(a)\) for \(.36\le a\le h\): the left side is less than \(2.730\), the right side greater than \(2.940\). For \(h<a\le.85\), \(J(a,a)-C(a)=2(a-d)\). By §2, \(J\) increases strictly with \(b\) before clipping and exceeds 3 at clipping. This proves the asserted existence, uniqueness and continuity of the tie graph and all comparisons on either side. For \(h<a<d\), implicit differentiation in (3) gives \(B_*'(a)=-p_B/p_A<0\), with the pressures evaluated at \((A,B)=(B_*(a)/2,a/2)\).

For \(.36<a<h\) the derivative is
\[
                B_*'(a)=\frac{K/(2\sqrt a)-p_B}{p_A}.                 \tag{10}
\]
We prove it is strictly positive. At the tie, \(H\le1.5,\ T\ge (2+K\sqrt{.36}-2g)/2>.513\), and \(B\ge.18\). Also \(x<.453\): \(Q\) is increasing and convex on \([0,2\beta]\) since \(Q'=\sin(v) M'(v)\) is increasing there, so
\[
 H\ge x+Q(yv_++zv_-)\ge x+Q(\beta)=x+\pi/3 .
\]
We claim \(y<2/3\). The chart coordinate \(B(x,y)\) increases with \(x\) and decreases with \(y\) by [3079, §4][Y]. At \(x=.453,\ y=2/3\) one has \(\delta<.123\). Using \(M(\beta-\delta)\le .182-\delta/3\) and \(M(\delta)\le.38\delta\) gives
\[
 B(.453,2/3)\le .453/3+.182/9+(.38\cdot.453^2-1/27)\cdot.123<.18 .
\]
This proves the claim. Hence \(\delta<.123\) also at the tie. It follows that
\[
 x>T-(.182+.53\cdot.123)(5/9)>.375 .
\]
The formula for \(\tan\delta\) yields
\[
 p_B=\cos\delta\left(1+\frac{yt}{\sqrt3 x+2yz}\right)
 \le 1+\frac{2/9}{\sqrt3\cdot.375+4/9}<1.21< K^2/2\le K/(2\sqrt a).
\]
This proves (10) has positive sign. The two strict monotonicities give the peak, the triple tie and the interval in §1.

**An explicit cross-section.** The fixed larger area \(b=.688\) lies strictly in that interval. Two direct evaluations of (2), with rational enclosures in the checker, suffice:

| \(x\) | \(y\) | \(A\) | \(B\) | \(2H\) |
|---:|---:|---:|---:|---:|
| .4173 | .6305 | \((.343,.344)\) | \((.179,.18)\) | \((2.942,2.943)\) |
| .447 | .608 | \((.344,.345)\) | \((.2038,.204)\) | \((2.997,2.998)\) |

The first row lies coordinatewise below \((.344,.18)\), with \(2H>C(.36)\); the second lies above \((.344,h/2)\), with \(2H<3=C(h)\). By (3)–(4), \(B_*(.36)<.688<B_*(h)\). Thus this cross-section realizes the three successive phases.

## Reproduction and scope

Run `node verify.js` for rational guards and the two chart witnesses. The checker uses Machin's identity with alternating arctangent bounds for \(\pi\), and alternating Taylor bounds for sine and cosine at rational arguments. It does not replace the geometric, analytic or topology arguments. The earlier rectangle, planar and torus classifications are inputs. No maximality of the area range, historical priority or external review is claimed.

[T]: https://arxiv.org/abs/math/0308262
[F]: https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf
[PT]: https://www.numdam.org/item/10.1051/cocv/2017066.pdf
[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[E]: https://github.com/blakestone-x/math/blob/12b1236b01efa046e8c0b6cfb8fc9950c631fbca/Square-Partitions/rectangle-two-exception-interface-3360/theorem.md
