# The double-bubble problem on the infinite flat Möbius strip

## Abstract

We determine the minimum and all minimizing types for every pair of
positive finite areas on the complete flat surface obtained by identifying
two parallel lines with a flip. The four types are a planar double bubble,
a single symmetric pair on the one-sided core, a band lens, and two nested
bands. The chain score, when relevant, is single-valued. The proof first
reduces arbitrary finite-perimeter minimizers to these types or a wrapping
cycle of two or four disks. A conserved vector on the lifted annulus then
excludes both flexible linkages and repeated pairs. No minimality of a
lift in the unrestricted cylinder problem is assumed.

This answers the **infinite-strip part** of Corneli et al. [C, Remark 6.7]
in the sense of the proposed list of minimizing forms. The winning types
at given areas need not coincide with those on the cylinder. We do not
classify compact Klein bottles.

## 1. Minimum and all minimizers

Let
\[
 M=\mathbb R^2/\langle (u,s)\mapsto(-u,s+1)\rangle .
\]
The core \(u=0\) has length 1. Prescribe \(0<a\le b<\infty\). The two
chambers may be disconnected. Use measurable partitions modulo null
sets, with perimeter equal to half the sum of the distributional
perimeters of both chambers and their infinite exterior. Set
\[
 c=\sqrt{8\pi/3-2\sqrt3},\qquad L(a)=2+c\sqrt a,\qquad
 K=\min\{F(a,b),L(a),4\},
\]
where \(F\) is the standard planar double-bubble perimeter.

**Theorem.** Define \(C(a,b)\) by §2 below, with value \(+\infty\)
if its parameter pair does not exist. Then
\[
                  \boxed{\,I_M(a,b)=\min\{F(a,b),C(a,b),L(a),4\}\,}.
\]
Each score attaining this minimum contributes precisely the corresponding
type below. All ties are included. There are no other minimizers.

1. **\(F\):** a planar standard double bubble placed so its projection to
   \(M\) preserves both areas and perimeter. Such placements always exist
   when this score wins, for example far out in the cylindrical end.
2. **\(C\):** the two-disk chain of §2, centered on the one-sided core.
   Its parameters are unique, and all placements are congruent by axial
   translations and reflections.
3. **\(L\):** a lens of area \(a\) inserted in the boundary of a central
   Möbius band, leaving area \(b\) in the band. In the orientation cover,
   the supports are the lines \(u=\pm(b+a/2)/2\), with the two lifted
   lenses exchanged by \((u,s)\mapsto(-u,s+1)\). Each lens is a translate
   of \(r[B_1(e_u/2)\cap B_1(-e_u/2)]\) with \(r=2\sqrt a/c\), where
   \(B_1(v)\) is the unit disk centered at \(v\).
4. **\(4\):** two nested bands in either order. In the orientation cover
   use \(|u|<d/2\) for the chamber of area \(d\in\{a,b\}\) and
   \(d/2<|u|<(a+b)/2\) for the other.

Permutations of tied finite labels are allowed. The exterior is never
interchanged with a finite label. In particular the nested bands win
exactly for \(a\ge4/c^2\), with a lens tie only at equality [3376].
For a core of length \(h>0\), multiply the value at
\((a/h^2,b/h^2)\) by \(h\) and rescale the configurations accordingly.

## 2. The chain score

Set \(\beta=\pi/6\) and use
\[
 J(v)=v/\sin v,\qquad
 M_0(v)=\frac{v-\sin v\cos v}{2\sin^2 v},\qquad J(0)=1,\ M_0(0)=0.
\]
In the rectangle \(0<x<1,\ 1/2\le y<1\), put
\[
 z=1-y,\quad t=y-z,\quad
 \delta=\arctan\frac{t}{\sqrt3+2yz/x},\qquad
 v_\pm=\beta\pm\delta.
\]
Solve
\[
 \begin{aligned}
 a=B(x,y)&=xz+z^2M_0(v_-)+x^2M_0(\delta),\\
 b=A(x,y)&=xy+y^2M_0(v_+)-x^2M_0(\delta).
 \end{aligned}                                                     \tag{1}
\]
If a solution exists, use
\[
 C=2[xJ(\delta)+yJ(v_+)+zJ(v_-)] .                                \tag{2}
\]

**Construction.** In the developed plane put transverse chords from
\(u=-x/2\) to \(u=x/2\) at \(s=0,y\), repeating with period 1 in \(s\).
Each separator bows into the interval of length \(y\) by half-angle
\(\delta\), or is straight at \(\delta=0\). The outer arcs bulge
outward from the columns of endpoints with half-angles \(v_+\) on the
length-\(y\) interval and \(v_-\) on the length-\(z\) interval.
Here half-angle means half the central angle. Since \(0\le\delta<\beta\),
the outer arcs are graphs over their intervals, outside the columns.
The combined separator excursion is \(x\tan(\delta/2)<1/2\le y\);
the separators are graphs between the columns and do not meet one
another. Thus this is an embedded periodic partition. Reflection in
\(u=0\) preserves each label, so it descends under the glide as well.
Counting one period gives (1)–(2) by circular segments. The junction
angles are \(120^\circ\), and the curvature condition is
\[
                 \sin v_-/z-\sin v_+/y=\sin\delta/x,
\]
equivalent to the stated tangent formula. Thus each finite score \(C\)
is actually feasible.

**Uniqueness and evaluation.** We give the inverse argument here for the
whole range \(x<1\), since the Möbius perimeter bound is 4 rather than 3.
On \(0<v\le\pi/3\), \(M_0'=(\sin v-v\cos v)/\sin^3v\) is positive and
increasing: the numerator of \(M_0''\) over \(\sin^4v\) vanishes at
zero and has derivative \(4\sin v(\sin v-v\cos v)>0\).
In particular for \(0\le v\le\beta\),
\(M_0'\le4-2\pi\sqrt3/3<1/2\). Hence
\[
 A-B\ge xt-2x^2M_0(\delta)\ge t(x-x^2/\sqrt3),
\]
using \(\delta\le t/\sqrt3\). Equality of areas holds exactly at \(y=1/2\).

Write \(T=A+B\). From \(\delta_x\ge0,\delta_y>0\) and
\(y^2 M_0'(v_+)\ge z^2 M_0'(v_-)\), differentiation gives
\(T_x\ge1,\ T_y\ge0\). Also
\[
 \begin{split}
 B_x&=z+2xM_0(\delta)+[x^2M_0'(\delta)-z^2M_0'(v_-)]\delta_x>0,\\
 B_y&=-x-2zM_0(v_-)+[x^2M_0'(\delta)-z^2M_0'(v_-)]\delta_y<0.
 \end{split}
\]
Indeed the tangent formula gives
\(z^2\delta_x\le tz/(2y)\le z/2\) and
\(x\delta_y\le2x/\sqrt3+2t^2/3<2\).

For prescribed \(T=a+b\), keep just the \(y\)'s satisfying
\[
          (y^2+z^2)M_0(\beta)<T<T(1,y).
\]
These form an interval, possibly empty, because both bounds are
nondecreasing. At each such \(y\) there is a unique \(x\in(0,1)\)
with that total, since the bounds are the endpoint totals. This \(x\)
is nonincreasing in \(y\), so \(B\) decreases strictly along the interval.
This proves uniqueness and gives two monotone one-variable tests for (1),
with no inclusion of excluded endpoints.

For completeness \(F\) can likewise be evaluated by the standard
formulas [C, §7.1]. With \(0\le\theta<\pi/3\),
\(U=2\pi/3-\theta,\ V=2\pi/3+\theta\), and chord \(d>0\), use
\[
 \begin{aligned}
 a&=d^2[M_0(U)+M_0(\theta)]/2,\qquad
 b=d^2[M_0(V)-M_0(\theta)]/2,\\
 F&=d[J(U)+J(V)+J(\theta)] .
 \end{aligned}
\]
The same \(M_0'\) monotonicity holds up to \(\pi\), so at fixed chord
the smaller area decreases and the larger increases with \(\theta\);
the ratio \(b/a\) goes from 1 to infinity. Then the chord fixes scale.

## 3. Why the list is exhaustive

The proof uses the following two local appendices:

* [A. Compactness and the wrapping-chain reduction](wrapping-reduction.md)
* [B. Conserved vector and stationary annular chains](stationary-linkage.md)

By [3376] the value is at most \(K\). Each of \(F,L,4\) that equals
\(K\) is realized by the corresponding construction in [3376, §5].
In particular the formal lens comparison creates no fit assumption.
By Appendix A the infimum is attained. If a minimizing cluster has any
of the three indicated non-chain types, its cost is the corresponding
score. Otherwise Appendix A gives \(P\le K<4\), a compact Möbius band
filled by an alternating disk cycle, and constant positive finite-label
pressures relative to the exterior. Its generator has winding one up to
sign in the glide group, not a higher odd winding.

Pass to the orientation cover \(Z=\mathbb R\times(\mathbb R/2\mathbb Z)\).
The lifted band is an embedded annulus of primitive circumference-two
winding. Its cycle has twice the downstairs number of disks, four or
eight. Each lifted separator joins the two boundary circles: cutting it
leaves a connected path of glued disks, whereas an arc from a boundary
circle of an annulus back to itself separates the annulus. Each disk
therefore has one exterior edge on each side. The pressure and angle
conditions lift locally, so all the hypotheses of Appendix B hold.

Divide lengths by 2. On this circumference-one cylinder the finite areas
are \(a/2,b/2\), since lifting doubled the areas before rescaling.
The total perimeter is exactly the original \(P\), and the involution
acts by \((u,s)\mapsto(-u,s+1/2)\) in normalized coordinates,
preserving labels. Appendix B, §6 applies to this **stationary** lift.
Its zero-vector branch costs more than \(2+c\sqrt a\), hence more
than \(K\). In the nonzero-vector branch the four-pair possibility
costs more than \(F\). Only two identical symmetric pairs remain
upstairs. Their common midline must be \(u=0\) because the glide
permutes the two columns of endpoints. Restoring the original scale
gives a unit-period symmetric pair downstairs.

In this pair let \(x\) be the transverse chord length, \(z,y\) the
respective axial chords of the higher- and lower-pressure cells, and
\(\delta\) the separator half-angle. By the rectangle calculation in
Appendix B, §2, the outer half-angles are \(\beta-\delta,\beta+\delta\)
with \(0\le\delta<\beta\). Hence \(z\le y\) by the chord formula and
the pressure order, and \(y+z=1\). Pressure balance gives the tangent
formula of §2. The perimeter exceeds \(2(1+x)\), so \(P<4\) implies
\(x<1\). By the ordering already proved in §2 the areas are in the
order (1). Thus the remaining minimizer has cost exactly \(C\).
The chords, angles and midline determine the whole pair up to the
stated symmetries.

It follows that no minimizer is cheaper than \(\min(K,C)\). Conversely
the constructions attain that minimum, and every tying score is
attained. The equality descriptions in [3376, §§2–5], Appendix A and
the preceding pair argument give precisely the claimed list.

## 4. Which meaning of “carry over”?

All four types occur. On the diagonal \(a=b=t\) write
\(k=4\sqrt{2\pi/3+\sqrt3/4}\), \(h_0=\pi/3+\sqrt3/2\). The scores are
\[
 F=k\sqrt t,\qquad C=4t+h_0,\qquad L=2+c\sqrt t,\qquad 4,
\]
where \(C\) is used only for \(0<2t-M_0(\beta)/2<1\).
Taking \(t=1/100,1/5,2/3,1\), respectively, gives strict wins for
the plane, chain, band lens and nested bands. These comparisons follow
already from \(3.14159<\pi<3.14160\) and \(1.73205<\sqrt3<1.73206\).

Thus the cylinder's list of forms carries over with the changed placement
and band cost discussed in [C, Remark 6.7]. A stronger reading as an
identical phase diagram would be false. For example at \(t=2/3\)
on the unit cylinder the double band costs 3, and both the planar and
lens costs exceed 3. A cylinder chain costing at most 3 would have
\(x<1/2\) and the same symmetric-pair equations [C, §§6–7]; equality of
areas then forces \(x=2t-M_0(\beta)/2>1/2\), impossible. By [C,
Corollary 6.3] only the double band minimizes there, whereas the band
lens alone minimizes on the infinite Möbius strip.

## References and audit manifest

* [C] J. Corneli, P. Holt, G. Lee, N. Leger, E. Schoenfeld and B. Steinhurst,
  [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially [Remark 6.7](https://arxiv.org/pdf/math/0308262#page=39).
* [3376] [Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes](https://github.com/blakestone-x/math/blob/5939a4f3303acb9f6304015e9968c2cbcd2015de/Square-Partitions/mobius-double-bubble-band-threshold-3376/theorem.md).
* Appendix A, SHA-256:
  `232d11736aa61b306d17c68cbef0e1695745b1dfde525975e3e3306a91bbf735`.
* Appendix B, SHA-256:
  `df8fd016cfa8f87d785d8a2a261db25d9e4522677395bdf9c2f9f25ec52a31f1`.

No priority, external peer review or formal verification is asserted.
