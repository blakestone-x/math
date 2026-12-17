# Exact rectangle partitions for two independently prescribed exceptional areas

Normalize a rectangle with free walls to short side one. Prescribe \(r\ge2\) ordinary label areas at least \(166\), and two exceptional label areas
\[
.36\le a\le b\le .45.
\]
All decimal constants used as bounds are rational. Minimize internal interface length, counted once, over labeled finite-perimeter partitions without connectedness assumptions.

Write \(H(A,B)\), \(A\ge B>0\), for the three-wall score \(D\) at the inverse chart with areas \(A,B\) in [3079, §4, (7)][Y]. This is the *score of that drawing*, not the minimum over competing three-label topologies. Put
\[
J(a,b)=2H(b/2,a/2),\qquad
g=\pi/6+\sqrt3/4,\quad K=\sqrt{4\pi/3-\sqrt3}.
\]

**Theorem.** The exact minimum is
\[
r-2+J(a,b).
\]
Every minimizer, up to null sets, is obtained by ordering the ordinary labels, choosing a neighboring pair, and inserting the following cluster at their common cut. Take the three-wall Y of areas \(b/2,a/2\) against a short end and reflect it across that short end. The two halves join, putting one exceptional label against each long wall. The remaining ordinary cuts are straight transverse segments. Either long-wall assignment is allowed. Each of the two ordinary neighbors starts with width increased by \((a+b)/2\); the added width is occupied in area by its half of the cluster. For \(a<b\) the common exceptional interface is curved. For \(a=b\) it is straight and \(J(a,a)=2a+2g\).

## 1. Score bounds and admissible geometry

We record the needed consequences of [3079, §§4–5][Y]. Write \(\beta=\pi/6\), \(z=1-y\), \(1/2\le y<1\), \(0<x<1\), and
\[
\delta=\arctan\frac{2y-1}{\sqrt3+2yz/x},
\quad v_\pm=\beta\pm\delta,\quad
M(v)=\frac{v-\sin v\cos v}{2\sin^2 v},\quad M(0)=0.
\]
The inverse solves
\[
A=xy+y^2M(v_+)-x^2M(\delta),\qquad
B=xz+z^2M(v_-)+x^2M(\delta).
\]
Here \(0\le\delta<\beta\), \(M\) increases on the needed interval, \(M(\beta)<.182\), and \(M(2\beta)>.4\). Throughout
\[
.07\le B\le A,\qquad .225\le A+B\le .9,                    \tag{1}
\]
the inverse exists uniquely: at fixed sum \(T=A+B\) the allowed upper endpoint for \(B\) is \(T/2\), included, and the excluded lower endpoint is \(M(\beta)\max(0,T-M(2\beta))^2<.182\cdot .5^2<.07\). In particular \(x<T\).

By (8) of [3079][Y], \(dH=p_A\,dA+p_B\,dB\), with
\[
p_A=\sin(\beta+\delta)/y,\qquad
p_B=\sin(\beta-\delta)/z=p_A+\sin\delta/x .
\]
Since \(\delta\le(2y-1)/\sqrt3\), the tangent bound for sine at \(\beta\) gives \(p_A\le1\). On (1), either \(x>1/4\) or \(z\ge1/6\): otherwise \(B\le1/24+.182/36+.182/16<.07\). Thus \(p_B\le3\), by the difference formula in the first case and the quotient by \(z\) in the second.

At fixed sum \(T\) the score increases weakly with \(B\) since \(p_B\ge p_A\); at equality \(A=B=T/2\) the score is \(T+g\) by (7). It follows that
\[
J(a,b)\le a+b+2g<a+b+1.914.
\]
We also need a strict end comparison. For \(.36\le B\le A\le .45\) we have \(x>1/2\): otherwise \(B\le1/4+.182/2<.36\). Also \(y<.8\), since \(z\le.2,\ x\le.9\) would give \(B\le .9\cdot .2+.182(.2^2+.9^2)<.36\). Thus \(p_B-p_A<1.2/\sqrt3<.7\). Integrating at fixed sum up to equality yields
\[
H(b,a)\ge a+b+g-.7(.45-.36)/2> a+b+2g-1\ge J(a,b)-1.       \tag{2}
\]

To realize \(J(a,b)\), the right half is the embedded Y from [3079, §4][Y], with its stem perpendicular to the left short end, and the left half is its reflection. That construction applies with the half-rectangle of width equal to the right ordinary area plus \((a+b)/2\), and likewise on the left. The two stem tips match with opposite tangents and the wall segment between the two drawings is not an interface: the corresponding traces coincide. Each half therefore contributes \(H(b/2,a/2)\). Its exterior on the respective side remains connected and meets the ordinary strip beyond the drawing. At unequal areas \(y>1/2\) and \(\delta>0\), so the stem arms have nonzero curvature. The complete competitor has length \(r-2+J(a,b)\).

## 2. A dominant block and the end exclusion

Take any global minimizer, in the regular representative of [2673][R]. By [3357][S] choose a generic pure transverse cut for each ordinary label. As in [3352, §§1–2][C], the \(r-1\) interior and two end blocks cost in total at least \(r-1+\sum_j\phi(t_j)\), where \(t_j\) is the combined exceptional mass in a block and \(\phi(t)=\min(1,K\sqrt t)\). Indeed merge both exceptional colors and use the block collar inequalities. With \(s=a+b\), this gives
\[
\sum_j\phi(t_j)\le J(a,b)-1<s+.914<2 .
\]
If every \(t_j\le K^{-2}\), the sum is at least \(K^2s>s+.914\) since \(s\ge.72\). Exactly one block therefore has combined exceptional mass at least \(K^{-2}\). Write \(u\) for the total outside mass and \(m\le n\) for the two masses inside in increasing order. Subadditivity and \(K^2>2.456\) give
\[
\phi(u)\le J(a,b)-2<s-.086,\qquad
u<(s-.086)^2/2.456\le .814^2/2.456<.27.
\]
The sorted inside masses satisfy \(m\le a,\ n\le b\), and
\[
m\ge a-u>a-(a+b-.086)^2/2.456\ge .36-.724^2/2.456>.14.      \tag{3}
\]
The last minimized expression increases with \(a\) and decreases with \(b\) on the specified box. In particular both colors occur. We will use \(K\sqrt u\ge3u\), strictly for \(u>0\), since \(9\cdot.27<K^2\), and
\[
\sqrt a+\sqrt b-\sqrt m-\sqrt n
\le u/(\sqrt{.36}+\sqrt{.14})<1.1u                            \tag{4}
\]
for \(u>0\), with zero difference at \(u=0\).

If the dominant block were at an end, merge its ordinary labels and adjoin an ordinary collar so the ordinary area exceeds one. By [3079, §1][Y] the block costs at least the minimum of its three stated scores at \(m,n\). The remaining blocks cost at least \(r-1+K\sqrt u\). Each possible score plus \(K\sqrt u\) exceeds \(J(a,b)-1\):

* The strip score is \(2\); the cap score after adding the outside contribution is at least \(1+K\sqrt a\), since \(m+u\ge a\). Both are above \(s+.914\).
* The corner entry, when available, uses two quarters because \(m/n>.14/.45>.293\) exceeds the crossover. By \(K<\sqrt\pi\) and (4), its score plus \(K\sqrt u\) is at least \(K(\sqrt a+\sqrt b)>s+.914\); here \(1.1K<3\).
* The three-wall entry is \(H(n,m)\). The straight mass path from \((n,m)\) to \((b,a)\) stays in (1) because \(m+n=s-u>.45\). The total mass increase is \(u\), so \(H(n,m)\ge H(b,a)-3u\); now use (2).

Thus the dominant block is interior.

## 3. A planar comparison for unequal areas

Let \(P(t,n)\) denote the optimal planar perimeter for two areas \(t/2,n/2\), where \(0<t\le n\). Put \(G=2\pi/3+\sqrt3/4,\ R_0=\sqrt{2G}\). We need
\[
P(t,n)\ge R_0(\sqrt t+\sqrt n).                                \tag{5}
\]
The unique planar minimizer is standard by [Foisy et al.][F]. Its smaller chamber has pressure at most \(\sqrt{G/(t/2)}\) relative to the exterior by [Paolini–Tamagnini, Lemma 3.7][PT]. Vary a compactly supported part of its external arc outward to increase \(t\) by \(h\) while leaving the other area fixed. The smooth bump has positive area derivative and first length variation equal to curvature times area variation. Therefore
\[
\limsup_{h\downarrow0}\frac{P(t+h,n)-P(t,n)}h
\le\sqrt{G/(2t)}\qquad(0<t<n).
\]
The profile is continuous at positive masses: for two nearby area vectors, scale the first minimizer down by the largest factor at most one making both scaled areas no larger than their targets, then fill the deficits with remote disjoint disks. That factor tends to one and the added length tends to zero; exchange the vectors to get continuity. Hence \(P(t,n)-R_0\sqrt t\) is nonincreasing. Indeed if it increased over an interval, subtract a line of positive slope smaller than the secant slope; the resulting function has negative upper right derivative everywhere before the right endpoint, yet attains its minimum somewhere before that endpoint. At equal masses the two outer arcs and the straight chord give \(P(n,n)=4\sqrt{Gn/2}=2R_0\sqrt n\), proving (5).

## 4. The dominant interior block and its equality cases

The remaining blocks cost at least \(r-2+K\sqrt u\). Append matching pure collars to the dominant block, merge all ordinary colors there, and extend the exterior to the infinite strip. Merging cannot increase length. Reflect across the long walls to obtain a circumference-two cylinder, then scale lengths by \(1/2\). The result has cylinder circumference one, exceptional masses \(m/2,n/2\), and perimeter equal to the merged block cost: reflection doubles length, scaling halves it and the reflected traces match. The four possible minimizing cylinder types are those in [Corneli et al., Corollary 6.3][T]. Let \(D\) be the minimum on that cylinder. We have \(D+K\sqrt u\le J(a,b)\).

* **Planar standard.** Unrolling gives a planar double bubble. By (4)–(5), \(D+K\sqrt u\ge R_0(\sqrt a+\sqrt b)>s+1.914\). Indeed \(2.24<R_0<2.25\), \(1.1R_0<3\), and \(R_0\sqrt v-v\) is increasing on \([.36,.45]\) with value above \(.984\) at \(.36\).
* **Band lens, double band.** The band lens has score \(2+K\sqrt v\) with \(v\in\{m,n\}\) by [T, Proposition 7.3.1][T]. Including the spill gives at least \(2+K\sqrt a>s+1.914\). The double band costs \(3>s+1.914\).
* **Standard chain.** In [T, Propositions 7.2.1–7.2.2][T] take \(z=C_1,\ y=C_2=1-z,\ x=C_3,\ \theta_1=\pi/6-\delta,\ \theta_2=\pi/6+\delta\). With unequal pressures \(z<1/2\); the chord formula yields \(\tan\delta=(2y-1)/(\sqrt3+2yz/x)\). Equal pressure gives \(y=z=1/2,\delta=0\). The segment area function in [3079][Y] is twice the unit-chord one in [T]. Substitution gives exactly the chart of §1 with \(A=n/2,\ B=m/2,\ D=2H(A,B)\): the sum of the chamber areas exceeds \(x\), hence \(x<1\), and the ordering follows from [3079, §4][Y]. The path to \((b/2,a/2)\) lies in (1), by (3) and \((s-u)/2>.225\). Its total mass increase is \(u/2\). The pressure bound then gives \(D\ge J(a,b)-3u\).

These inequalities exclude the first three types and force \(u=0\) in the chain case. The minimum is consequently \(r-2+J(a,b)\), and the merged cylinder competitor itself minimizes. The inverse chart gives a unique chain in the stated parameters. Its four junctions are the corners of the rectangle of chords in [T, Figure 29][T], with their two heights modulo the circumference. The reflection used to double the strip fixes the axial coordinate and preserves labels separately. It must interchange the two junction heights, since fixing a triple would exchange distinct label sectors. Thus its fixed lines bisect the two complementary circumferential intervals between these heights. The quotient is exactly the reflected Y construction of §1, after undoing the scaling: the two exterior arcs on either side halve at their wall tips, and the separating arcs give the common curved or straight stem. This is the chain quotient in [T, Figure 28][T].

No length was lost in merging. Each connected open exterior component in the dominant block with its collars must therefore have one constant original label up to null sets: the original label indicators have zero relative variation there. These two components carry the two distinct trace colors. Away from this block no exceptional mass remains. Each end has zero length and each other interior block has length one, so the pure and straight-cut equality cases of [3352, §3][C] restore the other ordinary labels. This proves the full classification.

This is a prescribed-area range theorem and not an assertion of the maximal parameter domain. It relies on the cited planar and cylinder classifications and the pinned rectangle proofs. No historical priority or external review is claimed.

[T]: https://arxiv.org/abs/math/0308262
[F]: https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf
[PT]: https://www.numdam.org/item/10.1051/cocv/2017066.pdf
[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
