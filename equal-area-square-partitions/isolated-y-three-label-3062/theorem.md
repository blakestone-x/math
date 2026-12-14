# A one-junction component must stand alone in a three-label rectangle (3062)

## 1. Statement

Let \(Q=(0,W)\times(0,1)\), \(W\ge1\), and prescribe arbitrary positive label areas \(m\le n\le l\) summing to \(W\). Minimize \(L=\frac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions modulo null sets, allowing disconnected labels. Walls cost nothing. Components below are components of the regular internal interface graph with wall tips but no wall segments.

**Theorem.** If any component of a minimizer is a Y (one interior triple with three arms to the walls), that Y is the **entire** graph. In particular every one-triple minimizer has three connected label chambers, and there is no two-Y minimizer. If there are two triples, only the five-edge tree, possibly with separate quarters, remains from [3058]. This does not settle which, if any, such two-triple trees can minimize.

Two ingredients are useful separately. For a Y on two adjacent walls, the local length as a function of its two filled areas has negative definite Hessian. For a Y spanning three walls, the pressure needed to support a second corner component is incompatible with a single area-dependent length comparison. Neither argument presumes connected labels.

Use [2673] for existence and a finite regular representative, perpendicular tips on open walls, \(120^\circ\) triples of three distinct labels, and signed curvature \(p_{\rm left}-p_{\rm right}\) for pressures common to all chambers of each label. By [3058, §§3–4][3058], if a Y occurs, every other component is a Y or a corner quarter-circle. There is at most one spanning component (one meeting opposite walls). We first handle any Y using just two adjacent walls.

## 2. The two-parameter corner Y

By a change of coordinates put the walls at \(X=0,Y=0\), with one tip on the left and two below. Write the junction as
\[
 (x,y)=r(\cos\theta,\sin\theta)=r(c,s),
 \qquad r>0,\quad 0<\theta<\pi/2 .
\]
The left-going arm and the two downward-ending arms are oriented outward from the junction. For an arm with signed turn \(v\) and positive normal displacement \(d\) to its wall, \(|v|<\pi\), curvature is \(\sin v/d\), and the endpoint displacement along the wall is given by the half-angle chord formula. Indeed a simple circular arc has turn of magnitude less than \(2\pi\), and its normal displacement is its length times \(\sin v/v\). Include zero turn by continuity.

Write \(\sigma\) for the turn to the left wall. The other turns, in counterclockwise order of the initial tangents starting at this arm, are congruent to \(\sigma-\pi/6,\sigma-5\pi/6\). The pressure differences sum to zero, giving
\[
                  \sin\sigma/x-\cos\sigma/y=0.
\]
The alternative \(\sigma=-\pi/2-\theta\) gives left tip height \(y+x\tan(\sigma/2)=-r<0\). The actual turns are therefore
\[
        \sigma=\pi/2-\theta,\qquad
        h=\pi/3-\theta,\qquad -j=-\pi/3-\theta .
\]
The first arc lies on the circle of radius \(r\) centered at the corner, ending at \((0,r)\). The bottom abscissae are \(x-y\tan(h/2)\) and \(x+y\tan(j/2)\), in that order since \(h+j=2\pi/3>0\). In particular the first bottom arm borders the corner sector. One must allow \(h=0\), \(h<0\) and \(j>\pi/2\).

Delete all other components temporarily to define the three filled chambers of the Y. Call the corner area \(A\), the one-wall area between the two bottom tips \(B\), and call the third chamber the exterior. Denote their labels by the corresponding names. They are distinct at the triple. Relative to exterior pressure zero, their pressure differences are
\[
               P_A=\frac1r,\qquad
               P_B=\frac{\sin j}{rs}
                  =\frac{1+\sqrt3\cot\theta}{2r}.                   \tag{1}
\]
These follow from the left and farther bottom arcs with the indicated orientations. Both are strictly positive.

For \(-\pi<v<\pi\) set
\[
 M(v)=\frac{v-\sin v\cos v}{2\sin^2 v},\qquad M(0)=0 .
\]
Then \(A=r^2 a(\theta),\ B=r^2 b(\theta)\) with
\[
 a(\theta)=\tfrac12(\pi/2-\theta+sc)-s^2 M(h),\qquad
 b(\theta)=s^2\big(M(j)+M(h)\big).                                  \tag{2}
\]
Indeed the corner-centered arc contributes \(r^2(\pi/2-\theta)/2\) to the oriented Green area. Going from a bottom tip back to the junction on an arm of outward turn \(v\), the chord triangle contributes \(y(x-y\tan(v/2))/2\) and the signed circular segment contributes \(-y^2(v-\sin v)/(2\sin^2 v)\). These sum to \(xy/2-y^2M(v)\). Use \(v=h\) for \(A\) and take the difference for \(v=-j,h\) to get \(B\). This calculation requires no graph over heights on the farther arm.

## 3. Strict concavity in the filled areas

Around any actual embedded corner Y the formulas give a smooth family in \(r,\theta\). The arcs are uniquely specified by the junction, normal endings and turns. Straight arms are included by smooth continuation, for example by integrating the rotating unit tangent over normalized arclength with length \(d\,v/\sin v\). Embedding and open-tip order persist under small changes: away from disjoint junction and tip neighborhoods use compact separation, and within them use the distinct outgoing rays and transverse wall contacts. Such changes can be made while leaving all other components fixed, since there are finitely many mutually disjoint compact components. They need not preserve stationarity with those other components.

We have
\[
                     a'(\theta)<0,\qquad b'(\theta)>0.             \tag{3}
\]
In fact \(M\) is odd and increasing and \(M'\) is even and strictly increasing on the positive half-interval. For \(0<v<\pi\),
\[
 M'=\frac{\sin v-v\cos v}{\sin^3v},\qquad
 M''=\frac{v(1+2\cos^2v)-3\sin v\cos v}{\sin^4v};
\]
the numerator of \(M''\) starts at zero and has derivative \(4\sin v(\sin v-v\cos v)>0\). At zero \(M'=1/3\). Thus \(j>|h|\) proves
\[
 b'=2sc(M(j)+M(h))+s^2(M'(j)-M'(h))>0.
\]
Also
\[
 a'=s^2\big(M'(h)-1-2\cot\theta\,M(h)\big).
\]
For \(h\ge0\) use \(M'(\pi/3)<.53\); for \(h<0\) use \(|h|<\pi/6,\ M'(\pi/6)<.38,\ M(\pi/6)<.182,\ \cot\theta<1/\sqrt3\). This proves (3). In particular the Jacobian of \((A,B)\) in \(r,\theta\) has positive determinant \(2r^3(ab'-ba')\), so these two filled areas are valid local coordinates. Also for given positive \(A,B\) there is **at most one** such Y in this orientation and role assignment: \(b/a\) strictly increases, since \(a\) decreases to \(M(\pi/6)>0\) and \(b\) increases from zero. Thus the ratio determines the angle and then the scale. No assertion of fit for an arbitrary input pair is needed.

Write \(F(A,B)\) for the length in the resulting local chart. The first variation gives
\[
                 dF=P_A\,dA+P_B\,dB .                              \tag{4}
\]
For clarity, an oriented arc has length variation \([V\cdot T]-\int k(V\cdot \nu)\,ds\), where \(T\) is its unit tangent, \(\nu\) the left normal and \(k\) its signed curvature. Endpoint contributions cancel by balance at the triple and perpendicular wall tips. The normal term is precisely the area variation weighted by the pressure jump, since the left side loses area for positive left-normal speed and walls have zero normal speed. This proves (4) along the family, whose curvatures are those of (1) at each point.

By (1), \(\det\partial(P_A,P_B)/\partial(r,\theta)=\sqrt3/(2r^3s^2)>0\). Hence the symmetric Hessian \(D^2 F\) has positive determinant. On the direction \((2A/r,2B/r)\) obtained by differentiating in \(r\), its quadratic form is
\(-2(P_A A+P_B B)/r^2<0\).
Thus \(D^2 F\) is **negative definite**.

These are filled, not necessarily whole-label, areas. When other components are present and held fixed, changes of the Y near its original location make exactly the changes \((dA,dB,-dA-dB)\) in total label areas, and likewise for finite differences. Indeed only a small neighborhood of this component and its wall tips changes, with the same incident labels as in the filled drawing. Equivalently subtract the oriented boundary area integrals before and after, canceling all the unchanged arcs. This remains true with nested components. Changes in disjoint such neighborhoods add.

## 4. A separate component would cost a negative second variation

Assume the corner Y of §2 occurs. For any second component choose a small smooth deformation with parameter \(\epsilon\), keeping the first Y fixed at first. Write \(D(\epsilon)\in\mathbb R^2\) for the resulting changes in whole areas of labels \(A,B\), with \(D(0)=0\), and \(C(\epsilon)\) for that second component's length. Deform the first Y in its chart to \((A,B)-D(\epsilon)\). By §3 this restores all three prescribed areas **exactly**. The combined length's second derivative at zero is
\[
 (C-P\cdot D)''(0)+D'(0)^{\mathsf T}D^2F\,D'(0),
                   \qquad P=(P_A,P_B)                               \tag{5}
\]
with the pressures at the original drawing held fixed. It suffices to make the first term strictly negative.

If the second component is a quarter, change its squared radius by \(\epsilon\). Its changes in label areas are linear, with opposite signs and magnitudes \(\pi|\epsilon|/4\), even with fixed nested interfaces; the length is strictly concave. Thus (5) is negative.

If the second component is a Y, use the following calculation. It is the constant-normal-speed test on the highest-pressure sector, here derived on flat walls; compare [Cañete and Ritoré, Lemma 2.1][disk] for related tests in the disk. Orient the three arms outward and number them counterclockwise so a sector of largest pressure lies between arms 1 and 2. With \(k_i\) the signed curvatures,
\[
              k_1\ge0,\qquad k_2\le0,\qquad k_1-k_2>0 ,
\]
because all three labels occur and (1) shows not all pressures coincide. For an arclength parameterization \(X_i\), vary it linearly as \(X_i+\epsilon V_i\) with
\[
 V_i=f_i\nu_i+g_i T_i,\quad (f_1,f_2,f_3)=(1,-1,0),\quad
 (g_1(0),g_2(0),g_3(0))=(1,1,-2)/\sqrt3 .
\]
Take \(g_i\) linear from its stated value to zero at the wall. These three velocities agree at the triple, as is seen by taking the initial tangent angles \(0,2\pi/3,4\pi/3\). Each wall endpoint moves linearly **along** its wall. Small perturbations of both signs are embedded by the same separation and transversality argument as in §3. They need not meet the walls normally after perturbation.

For each arm write \(f,g,T,\nu,k\) for its data. As \(V'=(g'-kf)T+kg\nu\) with prime here denoting arclength derivative, the length second derivative is \(\int k^2g^2\,ds\). The second derivative of \(\frac12\int\det(X,dX)\) is
\(\int\det(V,V')\,ds=\int(k(g^2+f^2)-fg')\,ds\).
Its coefficient in the pressure-weighted area is \(k\), by the directed left/right convention. Wall portions contribute no second derivative, as wall endpoint motions are linear along straight walls. Thus the first term in (5) is
\[
 \sum_i\left(-k_i^2 f_i^2\,\ell_i+[k_i f_i g_i]_{0}^{\ell_i}\right)
       =-k_1^2\ell_1-k_2^2\ell_2-(k_1-k_2)/\sqrt3<0
\]
for positive arm lengths \(\ell_i\). The ambient pressures used here are common to each label by [2673], regardless of fragmentation. This contradicts minimality by (5), without requiring that the second Y's volume derivative be nonzero. The adjacent-wall Y must stand alone.

## 5. A global cap comparison

For all three positive areas, let
\[
             K=\sqrt{4\pi/3-\sqrt3},\qquad m_0=K^{-2}.
\]
We claim
\[
                             L\le1+K\sqrt m.                       \tag{6}
\]
If \(m\ge m_0\), use the strips. Suppose \(m<m_0\) and \(n\ge m_0/2\). Draw a Y with stem from the bottom at abscissa \(n+m/2\), ending at depth \(\sqrt{3m}/K\) below the top. Two arcs of radius \(2\sqrt m/K\), turning by \(\pi/3\) in magnitude, reach the top perpendicularly at offsets \(\pm\sqrt m/K\) from the stem line. This is the cap Y of [3046, §4][3046]: by the triangle and two circular segments it has area \(m\), removing \(m/2\) from each side of the stem line, and its length including the stem is \(1+K\sqrt m\). It fits since \(\sqrt3\,m_0<1\) and
\[
 \sqrt m/K=\sqrt{m m_0}\le (m+m_0)/2\le n+m/2\le l+m/2 .
\]
Equality throughout the first two comparisons would require \(m=m_0\), excluded. If \(n<m_0/2<1/\pi\), use the two opposite-corner quarters of [3058, §2][3058]. Their cost minus \(K\sqrt m\) is at most \((2\sqrt\pi-K)\sqrt{m_0/2}<1\). This proves (6).

## 6. A spanning Y with additional quarters

By §4 and [3058], if a spanning Y occurs all other possible components are quarters. Suppose some are present. Let \(P_q>0\) be their summed length and \(C_q\) the area of the union of their corner disks. Since each quarter of length \(d\) bounds a disk of area \(d^2/\pi\) in the rectangle, \(C_q\le P_q^2/\pi\), including for nested disks. The spanning Y costs strictly more than one, hence
\[
        0<P_q<K\sqrt m,\qquad C_q<m
\]
by (6) and \(K^2<\pi\). Filling all quarter disks into their exterior hosts gives the three Y chambers with the distinct triple labels. Each filled area differs from its label's true area by at most \(C_q\), even if that label also occurs in another disk.

Write \(H\in\{1,W\}\) for the separation of the opposite contacted walls. If the Y meets only these two walls, its cost is \(H+K\sqrt a\) in terms of its cap area \(a\), by the pressure and arc calculation in [3046, §4][3046]. Use only \(a\ge m-C_q\), not any a priori connectedness. Then
\[
                L\ge H+K\sqrt{m-C_q}+\sqrt{\pi C_q}>1+K\sqrt m,
\]
a contradiction since \(C_q>0\).

If the Y meets three walls, rotate and divide **both** coordinates by \(H\) so they are \(Y=0,1\) and \(X=0\). Reflect to put the junction at \((x,y)\) with \(y\ge1/2\). Let \(z=1-y,\ \beta=\pi/6,\ t=2y-1\), and now denote the scaled upper-left filled area by \(B\). Use the local formulas of [3046, §5.1][3046] with no terminal mass assumption:
\[
 \delta=\arctan\frac{t}{\sqrt3+2yz/x}\in[0,\beta),\qquad
 B=xz+z^2 M(\beta-\delta)+x^2 M(\delta).
\]
The pressure differences of the lower and upper left chambers relative to the right one, in **scaled** units, are
\[
       p_A=\frac{\sin(\beta+\delta)}{y},\qquad
       p_B=\frac{\sin(\beta-\delta)}z,\qquad
       p_B-p_A=\frac{\sin\delta}x\ge0 .
\]
In particular \(p_B\ge p_A>0\). Thus every quarter has physical curvature magnitude at most \(p_B/H\) by the common pressures. Set
\[
            u=xp_B,\quad v=zp_B=\sin(\beta-\delta)\le1/2,\quad
            q=P_qp_B/H\ge\pi/2 .
\]
The last bound follows already from one quarter. We have
\[
  Bp_B^2\le uv+.182(v^2+u^2)
               \le u/2+.182(1/4+u^2),                              \tag{7}
\]
since \(M(\beta)<.182\). The Y arms have total length at least \(H(1+x)\), by their normal displacements. Also \(m\le H^2 B+C_q\); a detached recurrence of the upper-left label is allowed. Hence by (6),
\[
 Hx+P_q\le K\sqrt{H^2B+C_q},\qquad
 (u+q)^2\le K^2\left[\frac u2+.182(1/4+u^2)+\frac{q^2}{\pi}\right].
\]
But subtracting the right side from the left gives
\[
 (1-.182 K^2)u^2+(2q-K^2/2)u
               +(1-K^2/\pi)q^2-.182K^2/4>0 .
\]
Each displayed coefficient of \(u^2,u\) is positive, and the constant part is positive already at \(q=\pi/2\), using \(K^2<2.46,\ \pi>3.14\). This final contradiction excludes all extra quarters.

## 7. Scope and reproduction

The proof treats arbitrary positive areas, both spanning orientations (including the square) and all relative placements and label repetitions permitted by [3058]. It makes no claim of a complete classification at two triples, historical priority or external peer review. The earlier cap-area estimate is used only in its filled-area form with explicit error \(C_q\).

Run `python3 -IB verify.py | diff -u replay.txt -` for the numerical guards. This exact rational checker does not replace the analytic, regularity or topology arguments. Primary repository inputs are pinned in [sources.tsv](sources.tsv). The related disk pressure test concerns a different boundary geometry; the full flat-wall calculation used here is in §4.

[disk]: https://arxiv.org/pdf/math/0307207
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[3046]: https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md
[3058]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/equal-area-square-partitions/three-label-two-triple-bound-3058/theorem.md
