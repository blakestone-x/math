# Short axes and the double-bubble phase portrait of every flat two-torus

## Statement

Normalize the systole (length of a shortest closed geodesic) to 1. Let
\(0<m\le n\le l\) be the areas of the three regions on a flat torus \(X\) of area
\(m+n+l\). Use the double-bubble convention of Corneli et al. [C], Definition 5:
interfaces count once; a torus permits all relabelings, whereas on the infinite
cylinder the exterior has infinite area.

**Theorem.** Every perimeter-minimizing standard chain on \(X\) has axis-length
1 and encloses \(m,n\) in its two contractible components, up to ties. At fixed
homology its parameters are unique up to the natural symmetries and ties.
The minimum on \(X\) equals the minimum for areas \(m,n\) on the infinite
unit-circumference cylinder. Exactly the cylinder minimizing configurations give
the non-tiling torus minimizers, in the phase-portrait sense of [C, §8]:
the same types and dimensions, with the exterior cut off to area \(l\),
allowing placement, choice of shortest direction and permutations of tied
areas. A standard hexagon tiling can contribute an additional tie only on the
hexagonal torus.

This addresses [C, Conjecture 8.1] in its phase-portrait sense, not a bijection
of placements in two nonisometric spaces. It makes no assertion of uniqueness
for chains of arbitrary perimeter. We use [C]'s published classification and
comparison lemmas. We give the area ordering argument as well, rather than
assuming an ordering of the torus labels in the classification.

## 1. Comparison principles

Write \(P\) for the torus minimum. The double band gives \(P\le3\) [C,
Proposition 3.8]. By [C, Theorem 6.1], up to relabeling the only possible
minimizers are a planar standard double bubble, standard chain, band lens,
double band, or standard hexagon tiling. The last has length 3 [C,
Corollary 5.4.12], so even if it minimizes, a double band also minimizes.

We use the following bounds.

* The planar minimum \(F(u,v)\) is the standard double bubble and increases
  strictly in each area [F, Theorem 2.9 and Corollary 2.10]. If \(F(u,v)\le3\)
  its diameter is \(<3/\pi<1\) [C, Proposition 5.1.1], so it embeds on any
  such torus and on the cylinder. In particular
  \(P\le F(m,n)\), also true if this exceeds 3.
* With \(c=\sqrt{8\pi/3-2\sqrt3}\), [C, Lemma 5.4.14] gives
  \(P\le2+c\sqrt m\), **whether or not** the trial band lens fits.
* By [C, Lemma 7.2.4], any standard chain on the unit cylinder with bounded
  areas \(u,v\) satisfying \(u+v<|X|\) costs at least the torus minimum for
  those areas, and in case of equality the chain embeds and minimizes there.

## 2. The short-perimeter chain chart

We adapt the area coordinates and continuation in [R, §§4–6]. We include
the details because on a torus it is the bound \(P\le3\) that makes the
axis argument particularly short. Write \(H\ge1\) for the chain axis-length
and initially mark its complementary noncontractible region as exterior.
In [C, Propositions 7.2.1–7.2.2] put
\[
 z=C_1/H,\qquad y=C_2/H=1-z\ge\tfrac12,\qquad x=C_3/H>0,
 \qquad t=y-z .
\]
Here \(y<1\), the first two chords run along the axis, and the third is
transverse. Set
\[
 \beta=\pi/6,\quad
 \tan\delta=\frac{t}{\sqrt3+2yz/x},\quad 0\le\delta<\beta,\quad
 v_\pm=\beta\pm\delta .
\]
Indeed the exterior half-angles on chords \(C_1,C_2\) are \(v_-,v_+\)
and the separator half-angle is \(\delta\); the displayed tangent relation
is the curvature balance
\(\sin v_-/z-\sin v_+/y=\sin\delta/x\).
This includes the equal-pressure case \(y=1/2\). We use only the geometric
formulas of [C], not a converse angle-range test.

Put
\[
 J(v)=v/\sin v,\qquad M(v)=\frac{v-\sin v\cos v}{2\sin^2v}
\]
with continuous values \(1,0\) respectively at zero. Summing circular
segments and arc lengths gives physical areas \(H^2 A,H^2 B\) and length
\(2HD\), where
\[
 \begin{aligned}
 A&=xy+y^2M(v_+)-x^2M(\delta),\\
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 D&=xJ(\delta)+yJ(v_+)+zJ(v_-).
 \end{aligned} \tag{1}
\]
In particular if \(2HD\le3\), then \(D>1+x\) gives \(x<1/2\).

Here are details of the inverse in this range. On \(0<v\le2\beta\),
\(M'=(\sin v-v\cos v)/\sin^3v>0\) is increasing: the numerator of \(M''\)
over \(\sin^4v\) is \(v(1+2\cos^2v)-3\sin v\cos v\), vanishing at 0
with derivative \(4\sin v(\sin v-v\cos v)>0\). Thus on \([0,\beta]\),
\(M'\le4-2\pi\sqrt3/3<1/2\). Consequently
\[
 A-B\ge xt-2x^2M(\delta)\ge t(x-x^2/\sqrt3),
\]
so \(A\ge B\) with equality exactly at \(y=1/2\).
Let \(T=A+B\). Since \(\delta_x\ge0,\ \delta_y>0\) and
\(y^2M'(v_+)\ge z^2M'(v_-)\), one has \(T_x\ge1,\ T_y\ge0\);
\(T_y>0\) for \(y>1/2\). Also
\[
 \begin{aligned}
 B_x&=z+2xM(\delta)+(x^2M'(\delta)-z^2M'(v_-))\delta_x>0,\\
 B_y&=-x-2zM(v_-)+(x^2M'(\delta)-z^2M'(v_-))\delta_y<0 .
 \end{aligned}
\]
Indeed the tangent formula gives
\(z^2\delta_x\le tz/(2y)\le z/2\) and
\(x\delta_y\le2x/\sqrt3+2t^2/3<2\).
Hence \(B\) decreases strictly as \(y\) increases along \(T=\text{constant}\).
The inverse is nonsingular, including at \(y=1/2\) by smooth extension.
It is single-valued: for fixed \(T\), the permitted \(y\)'s form an interval
since both \(T(0+,y)=(y^2+z^2)M(\beta)\) and \(T(1/2,y)\) are increasing
in \(y\); each permitted \(y\) determines exactly one \(x\). At a tied pair,
one can continue along \(y=1/2\), or into \(y>1/2\) for a strictly ordered
pair. This proves the stated uniqueness of minimizing parameters once the
enclosed labels are fixed.

## 3. Decreasing the axis and the enclosed pair

Define \(p_A=\sin v_+/y,\ p_B=\sin v_-/z\), both positive. On the chart,
\[
 dD=p_A\,dA+p_B\,dB.
\]
To check, use \(J'=\sin v\,M'\) and \(J-2\sin v\,M=\cos v\); the
\(\delta\) terms cancel by \(p_B-p_A=\sin\delta/x\), the \(x\) terms by
\(\sin v_++\sin v_-=\cos\delta\), and the \(y\) terms by
\(\cos v_+-\cos v_-=-\sin\delta\). With physical masses
\(a=H^2B,\ b=H^2A\), this says
\[
 d(HD)=\frac{p_A\,db+p_B\,da}{H}
   +\left[(\sqrt3/2-x)\cos\delta-\tfrac t2\sin\delta\right]dH . \tag{2}
\]
Indeed the bracket is \(D-2Ap_A-2Bp_B\). It is strictly positive:
divide by \(\cos\delta>0\) to obtain a quantity at least
\(\sqrt3/2-1/2-1/(2\sqrt3)>0\).

Start with any minimizing torus chain. We have \(a\ge m,\ b\ge n\) by
sorting; this does not assume the complement is largest. Decrease \(H\)
to 1 at fixed \(a,b\), then linearly decrease \((a,b)\) to \((m,n)\) at
\(H=1\). Follow the local inverse of (1). By (2), every nonconstant leg
strictly decreases the formal cost \(2HD\), so \(2HD\le P\le3\) throughout.
No intermediate embedding or intermediate homology is required.

We verify continuation through both endpoints. At a first failure, take
a subsequential limit in the closed parameter rectangle. Values with
\(x=1/2\) are excluded by \(D>1+x\), also at \(y=1,\ x=1/2\) by the
limiting angles. At \(x=0,\ y=1\) one would have \(B=0\). Any interior
limit, including the allowed edge \(y=1/2\), continues by the inverse
already proved. There remain two possibilities (letters in limits denote
their limiting values).

* If \(x\to0,\ y<1\), then \(\delta\to0\), so the physical masses tend
  to \(H^2M(\beta)(z^2,y^2)\) in increasing order. By comparison with
  two disjoint planar disks,
  \[
     P\le F(m,n)\le 2\sqrt{\pi}(\sqrt m+\sqrt n)
      \le2H\sqrt{\pi M(\beta)}<2H J(\beta)=\lim 2HD .
  \]
* If \(y\to1,\ x>0\), then \(\delta\to\beta\) and
  \(a\to H^2x^2M(\beta)\). Thus
  \[
    P\le 2+c\sqrt m\le 2+cHx\sqrt{M(\beta)}
       < 2H[J(2\beta)+xJ(\beta)]=\lim 2HD .
  \]

Both contradict \(2HD\le P\). The strict numerical comparisons need no
floating point: \(M(\beta)=\pi/3-\sqrt3/2<1/5\), \(\pi<22/7\),
\(c^2<5\), and \(J(\beta),J(2\beta)>1\).

At the endpoint \(H=1\) the parameters give an embedded standard chain on
the unit cylinder. For clarity, take the unit axial coordinate modulo 1,
draw the two transverse chords of length \(x\) at heights 0 and \(y\),
and bow both separators into the \(y\)-interval, each by at most
\((x/2)\tan(\delta/2)\). Their combined excursion is less than \(y\).
The outer arcs are graphs over their own height intervals outside the
two lines of endpoints, since both half-angles are below \(\pi/2\).
They do not intersect the separators except at shared endpoints, and
the stated angles and curvature balance give a standard chain.
By [C, Lemma 7.2.4] its length is at least \(P\), so neither leg could
have been nonconstant. This proves \(H=1\) and \((a,b)=(m,n)\).

## 4. Both directions and ties

Every non-tiling torus minimizer now gives a unit-cylinder configuration
of the same length for \(m,n\):

* For a planar standard bubble its two contractible areas must be \(m,n\)
  by strict monotonicity of \(F\) and \(P\le F(m,n)\). It fits by §1.
* For a chain use §3, unwrapping the transverse direction.
* A minimizing band lens has shortest homology [C, Lemma 5.3.6].
  If its lens area is \(u\), its perimeter is \(2+c\sqrt u\)
  [C, §7.3]. By §1, \(u=m\). Open up the band of area \(l\) to be
  the cylinder exterior, retaining the band of area \(n\).
* A minimizing double band has three parallel closed interfaces, all
  of length 1 by \(P\le3\). Open up the largest band as exterior.

Thus the cylinder infimum is at most \(P\). Conversely each of the four
possible cylinder minimizing types [C, Corollary 6.3] has length at least
\(P\), with embedding at equality: §1 deals with planar and chain types,
and a double band fits directly. A band lens with lens area \(u\ge m\)
costs \(2+c\sqrt u\ge P\); equality forces \(u=m\). In that case the
cylinder band of area \(n\) occupies width \(n+m/2\) between straight
support lines (the symmetric lens removes half its area from the band).
The complementary width on the torus is \(l+m/2\ge n+m/2\). Thus the
same lens, already embedded and clear of the opposite line on the band
side, also clears it on the new exterior side. The identification with
any torus shear is harmless because the seam is straight. The cylinder
configuration itself therefore fits at equality.

For completeness this comparison of minima does not need an assumption
of cylinder attainment. Were any cylinder competitor strictly cheaper than
\(P\), we could take a bounded one. Indeed, truncate at transverse circles
far out at both ends with arbitrarily small combined occupied trace length
(by finite area and slicing, choosing regular levels), and replace the
discarded areas by disjoint disks far from the retained part, at cost
tending to zero. Place this competitor on a sufficiently long rectangular
unit-systole torus, with exterior area at least \(n\). A minimizer there
is non-tiling; by the torus-to-cylinder argument above applied to that
torus, it yields one of the four cylinder types for \(m,n\) of length
strictly less than \(P\), contradicting the same comparisons, which only
use the type and cost bound, not cylinder minimality. Thus the infimum is
\(P\) and is attained by the transferred torus minimizer. The classification
on the cylinder and the equality checks give the claimed correspondence.

Consequently the non-tiling portrait depends just on the two smaller areas,
so restriction from a larger torus or the cylinder works as in [C, Figure
38]. The sole possible additional tiling tie is governed by [C, Corollary
5.4.12, Theorem 6.1 and Lemma 7.4.4]. Among systole-one tori the hexagonal
torus alone has its area \(\sqrt3/2\) [C, Remark 2.1.1], so equal-area tori
have identical phase portraits including this exception.

## References and scope

* [C] J. Corneli, P. Holt, G. Lee, N. Leger, E. Schoenfeld and B. Steinhurst,
  [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  numbering of this version, especially [§8, Conjecture 8.1](https://arxiv.org/pdf/math/0308262#page=50).
  The authors identify the unit-axis lemma as sufficient; the proof above
  includes the remaining comparisons explicitly.
* [F] J. Foisy, M. Alfaro, J. Brock, N. Hodges and J. Zimba,
  [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf),
  Pacific J. Math. 159 (1993), 47–59.
* [R] [Three-label rectangle value, §§4–6](https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md),
  for the underlying chart and continuation method. No rectangle
  classification is needed in this argument.

This is a proof argument for the indicated statement in [C]. No priority,
external peer review, or formal verification is asserted.
