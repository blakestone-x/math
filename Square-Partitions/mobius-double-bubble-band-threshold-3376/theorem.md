# Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes

## Result

Consider the complete flat surface
\[
 M=\mathbb R^2/\langle(x,y)\mapsto(-x,y+1)\rangle .
\]
Its central one-sided geodesic has length 1. We study the infinite
Möbius-strip question of Corneli et al. [C, Remark 6.7], not a compact
Klein bottle. Allow arbitrary measurable chambers of finite perimeter,
modulo null sets, with areas \(0<a\le b<\infty\). The exterior has
infinite area. Count each interface once, so the cost is half the sum
of the three distributional perimeters. Write \(I(a,b)\) for the infimum.

Let \(F(a,b)\) be the standard planar double-bubble perimeter. Put
\[
 c=\sqrt{8\pi/3-2\sqrt3},\quad L(a)=2+c\sqrt a,\qquad
 K=\min\{F(a,b),L(a),4\},\quad H=1+\sqrt\pi(\sqrt a+\sqrt b).
\]

**Theorem.** For all \(a,b\) as above,
\[
                    \min(K,H)\le I(a,b)\le K.
\]
Whenever \(K\le H\), the minimum is \(K\), with exactly the following
types attaining it, including every indicated tie:

* If \(F=K\), a standard planar double bubble projected onto \(M\)
  preserving both areas and the perimeter.
* If \(L=K\), a lens of area \(a\) inserted into the boundary of a
  central Möbius band, leaving area \(b\) in that band.
* If \(4=K\), nested bands: one chamber is the central band, the other
  the next annular band. Either ordering works.

In particular, **nested bands minimize if and only if**
\[
                        a\ge a_*=\frac4{c^2}.
\]
They are the only minimizing type above \(a_*\); at equality the band
lens ties and there is no other type. This criterion holds for every
\(b\ge a\). Also, if \(a<a_*\) and
\[
       b\ge \big[1/\sqrt\pi+(c/\sqrt\pi-1)\sqrt a\big]^2 ,
\]
the minimum is the band-lens cost \(L(a)\). For small areas the planar
criterion \(F\le\min(L,H,4)\) applies, for example whenever \(F\le2\):
indeed \(F\le 2\sqrt\pi(\sqrt a+\sqrt b)\) by comparison with two disks. The remaining region \(H<K\)
is not classified here. In §6 we give a chain strictly beating \(K\)
in that region.

## 1. A lift dichotomy with no artificial seams

Let \(Z=\mathbb R_x\times(\mathbb R/2\mathbb Z)_y\) be the orientation
cover, \(\sigma(x,y)=(-x,y+1)\) its involution, and \(\widehat E\) the
full preimage of \(E\subset M\). Write \(p\) for single-set perimeter.
Say that \(E\) **admits a section** if there is a finite-perimeter
\(S\subset Z\) with
\[
 \widehat E=S\ \dot\cup\ \sigma S\quad\text{a.e.},\qquad p(S)=p(E).
 \tag{1}
\]
Thus \(S\) has the area of \(E\) and the split has no extra perimeter.

**Lemma.** If \(E\) has finite area and perimeter, then \(E\) or \(E^c\)
admits a section. Furthermore every finite-perimeter subset \(V\) of
a set admitting a section inherits one by intersection with \(\widehat V\).

**Proof.** First suppose \(E\) is a relatively compact smooth open set.
If each component has trivial orientation character (every closed loop
preserves orientation), the orientation cover is trivial over each
component. Select one sheet over each. This preserves perimeter since
the smooth boundary has disjoint collars.

Otherwise there is an embedded orientation-reversing loop in \(E\):
take a generic immersed odd loop with finitely many transverse double
points and split at a crossing, retaining an odd subloop and smoothing
corners until simple. Its lift is one embedded essential circle in \(Z\),
since the square of an odd deck power is nonzero in the translation
subgroup. It separates the two ends by the Jordan curve theorem
(compactify the cylinder by its two ends). The involution preserves
this circle and exchanges the ends, hence exchanges the two sides.
Restricting \(\widehat{E^c}\) to either side gives (1) for \(E^c\);
the cutting circle is compactly contained in \(\widehat E\).

For general \(E\) take smooth relatively compact \(E_j\) converging in
measure with \(p(E_j)\to p(E)\). Explicitly, mollify the lifted indicator
on the plane with a compactly supported radial kernel, so it descends
to \(M\). On the cylinder convolution contracts total variation and
converges in \(L^1\), hence the same holds on \(M\) after dividing by
two. For each fixed kernel its convolution vanishes at infinity in
the limit, by finite area. If the \(L^1\) error is \(o(\epsilon_j)\)
with \(\epsilon_j\downarrow0\), choose regular superlevel sets at
levels in \((\epsilon_j,1-\epsilon_j)\) by coarea with perimeter at most
\(p(E)/(1-2\epsilon_j)+o(1)\). Lower semicontinuity finishes the
approximation.

Pass to a subsequence on which the same choice, set or complement,
has sections. Their perimeters are bounded, so local BV compactness
on an exhaustion gives a locally convergent subsequence. The disjoint
union identity in (1) passes to the limit, and the limit perimeter is
at most \(p(E)\). It is also at least \(p(E)\) by subadditivity and
\(p(\widehat E)=2p(E)\), likewise for complements.

Finally, equality of perimeters in (1) means that \(S\) and \(\sigma S\)
share no positive-length reduced interface (otherwise the union would
cancel it). The same holds for \(S\cap\widehat V\) and its mate: any
shared reduced interface is also a shared interface of the parent
pieces up to a length-null set, by the structure of finite-perimeter
partitions. Their union is \(\widehat V\), so each has perimeter \(p(V)\).
\(\square\)

We use standard BV compactness, coarea, slicing, traces, Gauss–Green
and partition structure, as in [BV], in flat charts. In particular,
almost every slicing line or circle has the indicated section as both
traces. All cuts below are chosen at such levels.

## 2. Consequences of admitting a section

A finite-area set of area \(u\) admitting a section satisfies
\[
                      p(E)\ge\min(4,2\sqrt{\pi u}).
 \tag{2}
\]
Indeed if almost every \(y\) has a positive-length \(x\)-section, each
such section costs at least two jumps on the line, hence
\(\int_{\partial^*S}|\nu_x|\ge4\). Otherwise cut at an empty typical
\(y\) and unwrap into the plane without added perimeter. Apply planar
isoperimetry. In the latter case equality in planar isoperimetry
requires a planar disk.

If the union of the two finite labels admits a section and its perimeter
is less than 4, we can likewise unwrap both simultaneously in the plane.
The lemma ensures all three perimeters are preserved. The cost is
therefore at least \(F\), with equality only for the standard planar
double bubble [F, CLM].

If \(E\) has finite area but its complement admits a section, then
\(p(E)\ge2\). In fact a finite-perimeter set on \(Z\) has mixed vertical
circles only on an \(x\)-set of finite measure, since each mixed circle
costs at least two jumps by slicing. A finite-area set also has only
a finite measure of full circles. We can therefore take arbitrarily
large \(R\) such that \(\widehat E\) is absent on both \(x=\pm R\)
and the two circles are pure for the section of \(E^c\). Exactly one
belongs to that section by (1). Horizontal slicing between them gives
the claimed lower bound.

## 3. A two-ended calibration for a chamber with sectionable complement

Suppose a finite chamber \(E\) has a complement admitting a section \(S\).
In the cylinder partition put
\[
  A=Z\setminus S,\qquad B=S\cap\widehat{\text{other chamber}},\qquad
  X=S\cap\widehat{\text{exterior}}.
\]
The area \(u=|B|\) is that of the other finite chamber. By §1 the cost
\(P\) is unchanged. We may take the pure circles in §2 also free of
\(\widehat{\text{other chamber}}\); after possibly exchanging \(S\)
with its mate and passing to a sequence, at \(x=-R\) we have pure \(A\)
and at \(x=R\) pure \(X\).

Assign the constant vector fields \(-e_x/2,0,e_x/2\) respectively
to \(A,B,X\). The combined outward flux at the two end circles is 2.
By Gauss–Green, the negative of the internal signed flux must pay
this amount. An \(A,X\) interface pays at most its length, and a
\(B\) interface pays at most \(|\nu_x|/2\) per unit length. Passing to
the exhausting end circles gives
\[
 P\ge 2+J(B),\qquad
 J(B)=\int_{\partial^* B}(1-|\nu_x|/2)\,d\mathcal H^1.
 \tag{3}
\]
If almost every \(y\) is occupied by \(B\), slicing as before gives
\(J(B)\ge\frac12\int|\nu_x|\ge2\). Otherwise unwrap at a typical empty
\(y\). The lens
\[
 W=B_1(e_x/2)\cap B_1(-e_x/2)
\]
has area \(2\pi/3-\sqrt3/2=c^2/4\) and its support function is at most
\(1-|\nu_x|/2\) for unit \(\nu\), by the two disk inequalities.
The anisotropic isoperimetric theorem [W] thus gives
\(J(B)\ge2\sqrt{|W|u}=c\sqrt u\), with equality only for a translated
positive dilate of \(W\). In particular
\[
                       P\ge\min(4,2+c\sqrt u)\ge\min(4,L(a)).
 \tag{4}
\]

**Equality cases in (4).** Suppose \(P=\min(4,L(a))\). All inequalities
in the applicable branch, including the flux bound, must be equalities.

If almost every \(y\) is occupied, then \(|\nu_x|=1\) almost everywhere
on the reduced boundary of \(B\), and \(p(B)=4=P\). Hence there is no
\(A,X\) interface. All three labels are independent of \(y\) by zero
\(y\)-variation. The line profile has just two jumps, in order \(A,B,X\)
by the pure end circles. Thus \(S\) is a half-cylinder \(x>v\) with
\(v>0\) by (1) and positive area of \(E\). Projection gives nested bands.

Otherwise \(u=a\le a_*\), and \(B\) is a translate of \(rW\), where
\(r=2\sqrt a/c\). Its axial span \(\sqrt3 r\le4\sqrt3/c^2<2\) fits on
the circle. Say its two sides are \(x=w\pm\phi(y)\) on the open
projection of the lens, with \(\phi=0\) on the remaining arc.
The flux signs require the left lens arc to border \(A\) and the right
one \(X\), up to length-null sets. On every \(A,X\) interface the
outward normal of \(A\) is \(e_x\) almost everywhere. Consequently
\(D_x\chi_X\ge0\), and \(D_y\chi_X\) agrees with that of
\(\{x>w+\phi(y)\}\): only the right lens arc contributes. Their
indicator difference therefore depends only on \(x\). It vanishes on
almost every horizontal slice meeting the lens, by monotonicity and
the jump into \(X\) at the right arc. Thus \(X=\{x>w+\phi(y)\}\)
up to null sets. Now \(S=\{x>w-\phi(y)\}\); taking the complement of
\(S\cup\sigma S\) gives \(2b=4w-a\). This is precisely the indicated
band lens, with \(w=(b+a/2)/2\).

## 4. If neither finite label has a sectionable complement

Suppose neither finite label has a complement admitting a section, so
both labels admit sections by §1. Write their union as \(U\) and
their individual perimeters as \(p_a,p_b\).
If \(b\ge4/\pi\), (2) gives \(p_b\ge4\), and \(p(U)\ge2\) by §2 and
the dichotomy. Thus \(P\ge3+\min(2,\sqrt{\pi a})>K\):
for \(a\le a_*<1\) compare to \(L\) using \(c-\sqrt\pi<1\),
and for \(a\ge a_*\) compare to 4.

Now \(b<4/\pi\). If \(U^c\) admits a section, (2) on the labels
and \(p(U)\ge2\) give \(P\ge H\). This inequality is strict:
equality would require both labels to be projections of disks, since
their individual perimeters would be \(2\sqrt{\pi a},2\sqrt{\pi b}<4\).
Such disks cannot share a positive-length interface: all distinct
deck-translated lifts have disjoint interiors and meet at most
tangentially. Thus the boundary of \(U\) retains their circular arcs up to null sets.
But \(p(U)=2\) forces \(|\nu_x|=1\) almost everywhere on that boundary:
the section of \(U^c\) already spends at least 2 in \(x\)-variation
by the pure-circle argument in §2, and transfers normals locally up
to reflection by (1). This is impossible for circular arcs.

If instead \(U\) admits a section, then either \(p(U)\ge4\), or §2 gives
\(P\ge F\) with the stated rigidity. When \(a\ge a_*\), both label
bounds and \(p(U)\ge2\) imply \(P\ge H>4\), so a cost 4 cannot give
a further minimizer in this branch. These cases prove the lower bound
and all necessary equality conditions for \(K\le H\).

## 5. Competitors and the band threshold

Nested bands always cost 4. A central band \(|x|<v\) on the cover has
area \(2v\) downstairs. Thus successive widths realize either order.
If \(F\le4\), the planar bubble has diameter \(<4/\pi<2\) by
[C, Proposition 5.1.1]. It fits far out in the cylindrical end.

If \(L\le4\) and \(L\le F\), place \(rW\) on \(x=w\) in the cover
with \(r=2\sqrt a/c,\ w=(b+a/2)/2\), and the reflected translate on
\(x=-w\). Remove the lens interiors from the central band and from
the exterior. The remaining central area downstairs is \(b\), and
replacing chord by lens boundary costs an extra
\((4\pi/3-\sqrt3)r=c\sqrt a\) above the original geodesic length 2.

Here are the fit checks. The span \(\sqrt3r<2\) was noted in §3.
If \(w>r/2\), the lenses stay on opposite sides of the core.
If \(r/4<w\le r/2\), then \(b+a/2\le r\) and \(b\ge a\) imply
\(\sqrt a\le4/(3c)\); hence \(\sqrt3r\le8\sqrt3/(3c^2)<1\).
The two lens projections on the axial circle are disjoint, and
\(2w>r/2\) keeps each clear of the opposite support line.
Lastly \(w\le r/4\) would give \(b\le\sqrt a/c-a/2\) and therefore
\(a\le4/(9c^2)\). The latter upper bound on \(b\) is increasing in
\(a\) on this range, so \(b\le4/(9c^2)\). By monotonicity of the
planar profile [F, Corollary 2.10],
\[
 F(a,b)\le F(b,b)=k\sqrt b\le2k/(3c)<2,\qquad
 k=4\sqrt{2\pi/3+\sqrt3/4}<3c ,
\]
contradicting \(L\le F\). This proves \(I\le K\).

For \(a\ge a_*\), \(F(a,b)\ge k\sqrt a>4\) and
\(H\ge1+2\sqrt{\pi a}>4\). Hence \(K=4\le H\) and (4) gives the
asserted sharp classification. For \(a<a_*\) the upper bound is
at most \(L<4\), excluding nested bands. Finally the explicit
outer-region condition is just \(H\ge L\); in this region \(F\ge L\)
by the following elementary estimate. Planar isoperimetry for both
chambers and their union gives
\[
 F\ge\sqrt\pi(\sqrt a+\sqrt b+\sqrt{a+b}).
\]
Here \(H\ge L\) forces \(b>1/\pi\), so \(F>H\ge L\).
All elementary constant comparisons used above follow from
\(3.14159<\pi<3.14160\) and \(1.73205<\sqrt3<1.73206\).

## 6. What remains

A competitor strictly below \(K\) must have sections for both finite
labels but **no** section for their union. Such examples exist.
Take \(a=b=1/5,\ \beta=\pi/6,\ m=\pi/3-\sqrt3/2\).
Use the equal-pressure standard cylinder chain [C, Proposition 7.2.2]
of unit axis with transverse separator length \(x=2/5-m/2>0\).
Center it on the core. It is symmetric under \(x_{\rm coord}\mapsto
-x_{\rm coord}\), so the unit-period pattern descends also under the
flipped identification, with each label preserved. It costs
\[
  2\pi/3+2x=4/5+\pi/3+\sqrt3/2
  <\min\{k/\sqrt5,2+c/\sqrt5,4\}=K .
\]
This example is not an assertion of its global optimality. The main
remaining task is to control the wrapping union when the individual
chambers still admit sections. No full Möbius or Klein-bottle
classification is claimed.

## References

* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially Remark 6.7 and §§5, 7.
* [F] J. Foisy et al., [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf).
* [CLM] M. Cicalese, G. P. Leonardi, F. Maggi,
  [Sharp stability inequalities for planar double bubbles](https://arxiv.org/pdf/1211.3698),
  §1 and Theorem 1.1 for the finite-perimeter formulation.
* [W] A. Figalli, F. Maggi, A. Pratelli,
  [A mass transportation approach to quantitative isoperimetric inequalities](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf),
  §1.2, (1.4)–(1.6), and Appendix A.
* [BV] L. Ambrosio, N. Fusco, D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000.

No priority, external peer review or formal verification is asserted.
