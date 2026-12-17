# Double bubbles on every finite flat cylinder with two free walls

## Result

Normalize the circumference to one and let
\[
       X_h=(\mathbb R/\mathbb Z)_s\times[0,h]_u,\qquad A=2h>0.
\]
The two boundary circles are free: only interfaces in \(0<u<h\)
count, once each. Minimize among measurable partitions up to null sets,
using half the sum of the three relative BV perimeters. Prescribe three
positive areas, and write their **doubles** in increasing order as
\[
                     0<\alpha\le\beta\le\gamma,\qquad
                     \alpha+\beta+\gamma=A.
\]
Let \(I_h\) denote the minimum. Define
\[
       c=\sqrt{8\pi/3-2\sqrt3},\qquad
       h_0=\pi/3+\sqrt3/2,\qquad m_0=\pi/3-\sqrt3/2.
\]
Write \(F(a,b)\) for the planar standard double-bubble perimeter and
\(C_H(a,b)\) for the symmetric chain of period \(H\), with the chart
and missing-score convention in §1 below.

**Theorem.** Put
\[
\begin{aligned}
 \Phi(a,b)&=\min\{F(a,b),\ C_1(a,b),\ 2+\sqrt2\,c\sqrt a,\ 4\},\\
 \Psi_A(a,b)&=\min\{F(a,b),\ C_A(a,b),\ 2A+c\sqrt a,\ 3A\}
                         \qquad(0<a\le b).
\end{aligned}
\]
Then
\[
 \boxed{\displaystyle 2I_h=J=
       \min\{\Phi(\alpha,\beta),\,\Psi_A(\alpha,\beta)\}.}          \tag{1}
\]
In other words, compare the free half-cylinder [Y] with the infinite
strip of width \(h\) [C, Corollary 6.5]. No further type can win even
when the two free walls are a finite distance apart. The scores use
doubled areas and doubled length.

Every score attaining (1) gives the indicated minimizers, and these
are all of them. Include cylinder isometries and all choices of tied
area labels. The horizontal direction is the circular \(s\)-direction;
vertical runs between the walls.

1. **Plane \(F\).** Half the standard planar double bubble of areas
   \(\alpha,\beta\), with its line of centers on either wall.
2. **Horizontal chain \(C_1\).** Half a unit-period symmetric chain,
   cut along its longitudinal symmetry axis and placed with that axis
   on either wall. Both enclosed labels touch the chosen wall.
3. **Vertical chain \(C_A\).** A symmetric chain of period \(A\) in
   the vertical direction, cut at the midpoints of its two successive
   axial intervals. The two cuts give the two free walls; the enclosed
   labels touch opposite walls.
4. **Horizontal lens \(2+\sqrt2\,c\sqrt\alpha\).** Insert a full lens
   of area \(\alpha/2\) on the common circle of two bands, at distance
   \((\beta+\alpha/2)/2\) from the wall of the \(\beta\)-label.
5. **Vertical lens \(2A+c\sqrt\alpha\).** Start with two vertical
   interfaces a distance \((\beta+\alpha/2)/A\) apart across the
   \(\beta\)-label. Insert half a lens of full area \(\alpha\) on
   one interface, centered at either of its wall endpoints.
6. **Horizontal bands \(4\).** Three successive bands from one wall
   to the other, in any order.
7. **Vertical bands \(3A\).** Three sectors separated by vertical
   segments between the walls, in any cyclic order.

The underlying full lens of area \(v\) on a line with unit normal \(e\)
is a translate of
\[
      r\big[B_1(e/2)\cap B_1(-e/2)\big],\qquad r=2\sqrt v/c .
\]
It removes \(v/2\) from each adjacent label, spans \(\sqrt3 r\)
along the line, and extends \(r/2\) to either side. Its excess over
the removed straight segment is \(c\sqrt v\). For the half lens,
halve these area changes and the excess.

**Sharp reflection threshold.** The property that doubling every
minimizer across the walls minimizes on the ordinary rectangular
torus of periods \(1,A\), for every choice of areas, holds if and
only if \(h\le1/2\).
This sharpens [C, Remark 6.6]. When \(h>1/2\), three equal areas already
give a strict discrepancy. In fact for equal areas at *all* heights,
\[
             2I_h=\min\{3A,\ h_0+4A/3,\ 4\}.                     \tag{2}
\]
The phases are vertical bands, horizontal chain, horizontal bands,
in that order, with just the adjacent ties at \(A=3h_0/5\) and
\(A=3(4-h_0)/4\). See §7.

For circumference \(b_0\), divide the height by \(b_0\), all areas
by \(b_0^2\), and multiply the resulting length by \(b_0\).

## 1. Two comparison profiles and their slopes

For \(H>0\), take the chart of [M, §2] scaled by \(H\). Write
\[
 \lambda=\pi/6,\quad
 j(v)=v/\sin v,\qquad M(v)=(v-\sin v\cos v)/(2\sin^2v),
 \qquad j(0)=1,\ M(0)=0.
\]
Choose
\[
 0<x<1,\quad 1/2\le y<1,\quad z=1-y,\quad
 \delta=\arctan\frac{y-z}{\sqrt3+2yz/x},\qquad
 v_\pm=\lambda\pm\delta .
\]
The formulas are
\[
\begin{aligned}
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 D&=xy+y^2M(v_+)-x^2M(\delta),\\
 W&=xj(\delta)+yj(v_+)+zj(v_-),\\
 (a,b)&=H^2(B,D),\qquad C_H(a,b)=2HW.                            \tag{3}
\end{aligned}
\]
Use \(+\infty\) if there is no such inverse. The chain has transverse
separator chords \(Hx\); the larger and smaller exterior chords along
the axis have lengths \(Hy,Hz\). Each kind occurs twice. Half-angles
are \(\delta,v_+,v_-\) respectively. Its total transverse width is
\(Hw\), where \(w=x+y\tan(v_+/2)\). The embedded construction,
uniqueness and nonsingular inverse in this range are in [M, §2];
see also [K, §2]. At fixed period,
\[
  \partial_a C_H=\frac{2p}{H},\qquad
  \partial_b C_H=\frac{2q}{H},\qquad
  p=\frac{\sin v_-}{z},\quad q=\frac{\sin v_+}{y},\quad
  p-q=\frac{\sin\delta}{x}.                                     \tag{4}
\]
These are [K, (4)] and the curvature identity. They include smooth
one-sided continuation to equal areas.

By [Y], \(\Phi(a,b)\) is twice the free half-cylinder minimum at
\(a/2,b/2\). In particular [Y, §1] gives the auxiliary bound
\[
                     \Phi(a,b)\le h_0+2(a+b).                    \tag{5}
\]
The other profile \(\Psi_A\) is the ordinary infinite-cylinder
minimum at \(a,b\) and circumference \(A\), by [C, Corollary 6.3]
and [T]. Indeed a minimizing chain satisfies \(2AW\le3A\), implying
\(x<1/2\), and is in (3); any available chain on the chart is a trial.
The minimum formula, including the interpretation of the lens score
even before proving its fit, also follows by applying [T] to a long
rectangular torus of short period \(A\). The four types there return
to the infinite cylinder, as in [T]. We count the exterior as infinite
on either comparison domain.

Sort before evaluating either profile. Both are continuous and
nondecreasing in each positive mass. For \(\Phi\) this is [Y, §1];
for \(\Psi_A\) the same argument applies after division of masses by
\(A^2\) and length by \(A\). In detail, the planar and chain branches
have positive derivatives, and a winning chain cannot be lost at a
missing chart endpoint at positive limiting masses. At \(x=1\) its
normalized cost exceeds 4. At \(x=0,y<1\) the masses in (3) tend
to \(m_0(z^2,y^2)\), where two disks cost at most \(2\sqrt{\pi m_0}\),
less than the limiting \(2j(\lambda)\). At \(x=0,y=1\) the smaller
mass vanishes. At \(y=1,x>0\) the limiting smaller mass is \(m_0x^2\)
and even the larger normalized lens score
\(2+\sqrt2\,c x\sqrt{m_0}\) is below
\(2[j(2\lambda)+xj(\lambda)]\). Thus locally it suffices to consider
smooth scores extending to the point in question, allowing one-sided
sorting and all tied choices. In particular any planar or chain score
attaining a profile at a larger pair gives strict increase over a
coordinatewise smaller distinct pair: decrease the masses slightly
along that segment using the active branch, then use monotonicity.

We will need a sharper slope estimate than mere monotonicity:
every active score has both partial derivatives in
\[
                              [0,\sqrt{\pi/a}]                   \tag{6}
\]
when \(a\) is the smaller mass. Moreover, for either individual
planar area \(u>0\), its partial derivative is strictly less than
\(\sqrt{\pi/u}\). To see this, the planar derivative is the curvature
of its exterior arc by first variation. With common chord \(d\) and
separator half-angle \(0\le\theta<\pi/3\), the exterior half-angles
are \(U_\pm=2\pi/3\pm\theta\). The small area is
\(d^2[M(U_-)+M(\theta)]/2\), strictly less than its full exterior
circle area since \(\theta<\pi-U_-\) and \(M\) increases. The larger
area is \(d^2[M(U_+)-M(\theta)]/2\), also strictly smaller than its
circle [C, Proposition 7.1.1]. This proves the derivative claim.
Both lens coefficients satisfy (6) directly.

For the chain, \(q\le1\) since
\(\sin v_+\le(1+\sqrt3\tan\delta)/2\le y\).
With \(u=\sin\delta\) we have \(xp=xq+u\le1+u\) and
\(\sin v_-\le(1-\sqrt3 u)/2\). Consequently
\[
\begin{aligned}
 Bp^2
 &=xp\sin v_-+\sin^2(v_-)M(v_-)+(xp)^2M(\delta)\\
 &\le (1+u)(1-\sqrt3 u)/2+m_0/4+(1+u)^2m_0\\
 &\le 1/2+5m_0/4<\pi/4 .
\end{aligned}
\]
Both nonconstant coefficients of the quadratic are negative, using
\(2m_0<(\sqrt3-1)/2\). This proves (6) by (4). We also retain the
bound \(2q\le2\) on the larger-area derivative at unit period.

All strict elementary constant comparisons below can for instance
be checked with \(3.14159<\pi<3.14160\),
\(1.73205<\sqrt3<1.73206\) and \(1.41421<\sqrt2<1.41422\).

## 2. Every tying shape fits on the finite cylinder

We first prove \(2I_h\le J\), with actual placement of all the
choices listed in (1).

For \(F(\alpha,\beta)=J\), [Y, §1] and (5) show \(F<\pi\), using
\(F\le 2+\sqrt2 c\sqrt\alpha,4,h_0+2(\alpha+\beta)\).
Also \(F\le3A\). Its diameter is less than \(F/\pi\) by
[C, Proposition 5.1.1], hence less than both periods \(1,A\).
Reflection across the line of centers shows its half reaches less
than \(A/2=h\) from the wall, and its span along the wall is below 1.

For either chain the following elementary width alternative is useful:
\[
                      w<2D+B \quad\text{or}\quad w<W/2 .          \tag{7}
\]
Indeed, put \(b_*=y\tan(v_+/2)\). Since
\(M(v)\ge(2/3)\tan(v/2)\) for \(0\le v\le\pi/3\), we have
\[
  2D+B-w\ge xy-x^2 M(\delta)+(4y/3-1)b_* .
\]
The segment inequality follows by differentiating
\(3v-(4-\cos v)\sin v\), whose derivative is \(2(1-\cos v)^2\).
The first two terms together are positive since \(M(\delta)<1/5\).
For \(y\ge3/4\) we are done. For \(x\ge1/4\) they are at least
\(x/2-x^2/5\ge9/80\), while the last term is at least
\(-1/(6\sqrt3)\) by \(b_*\le y/\sqrt3\). This too suffices.
In the remaining case \(x<1/4,y<3/4\), we have
\(v_+<\lambda+1/(2\sqrt3)<.82\), so
\(\tan(v_+/2)<.45\). Hence \(x+2b_*<1\), giving
\(2w<1+x\le W\), as claimed.

For a horizontal chain (7) gives either \(w<2\beta+\alpha\le A\)
or \(w<C_1/4\le3A/4\). The retained half fits between the walls.
For a vertical chain it gives \(Aw<(2\beta+\alpha)/A\le1\) or
\(Aw<C_A/4\le1\); there is no overlap upon projection to the
horizontal circle. Reflection reversing the vertical coordinate and preserving
both labels cuts the chain in half at opposite midpoints on its axial period.

For the horizontal lens, [Y, §1] gives horizontal span below 1 and
center distance \((\beta+\alpha/2)/2>r/2\) from the first wall,
using only its comparisons with \(4,F\). The distance to the other
wall is \((\gamma+\alpha/2)/2\), at least as large.

For the vertical lens let \(t=\sqrt\alpha/A,\ b=\beta/A^2\).
Since \(2A+c\sqrt\alpha\le3A\), the full lens span is at most
\(2\sqrt3 A/c^2<A\). We claim \(b+t^2/2>t/c\), precisely the
condition that \((\beta+\alpha/2)/A>r/2\). Otherwise \(b\ge t^2\)
gives \(t\le2/(3c)\), and the planar two-disk comparison gives
\[
 \frac{F}{A}-(2+ct)\le
    2\sqrt\pi\big(t+\sqrt{t/c-t^2/2}\big)-2-ct<0 .
\]
The right side increases on this interval to
\((8/3)(\sqrt\pi/c-1)<0\), a contradiction. The opposite clearance
is again no smaller. Both band constructions always fit.

## 3. Splitting between two free walls cannot improve the profile

We record a strict splitting principle for the free half-cylinder.
Extend \(\Phi\) symmetrically to nonnegative pairs by
\[
                        \Phi(u,0)=\min(2,2\sqrt{\pi u}).
\]
This is the doubled cost at single area \(u/2\): reflect across
the wall, then either axial slicing costs at least 2 when the
projection occupies almost every angular coordinate, or unwrap at
a typical empty angle and use planar isoperimetry. The half disk
fits whenever its score is at most 2, and a wall band gives 2.
For \(u>1/\pi\), equality forces a wall band, since all variation
in the double must be axial with exactly two jumps on almost every
axial line [Y, §§2–3]. Continuity at the coordinate axes follows
also from the positive-mass formula: the planar score tends to
the single disk score by the single-area and two-disk bounds, while
the lens tends to 2 and the chain costs more than 2.

**Splitting lemma.** If two nonnegative area vectors \(a_1,a_2\)
have sum \(a_*\) with both coordinates positive, then
\[
                     \Phi(a_1)+\Phi(a_2)\ge\Phi(a_*) .           \tag{8}
\]
At equality either one vector is zero, or each is supported on one
distinct coordinate and both half-cylinders use wall bands at
doubled cost 2 each.

**Proof.** Minimize the left side over splits of \(a_*\), a compact
rectangle. The trivial split attains \(\Phi(a_*)\le4\). At a
nontrivial minimizing split suppose first the smaller of the two
costs is less than 2, say \(\Phi(a_1)<2\).

If \(a_1\) has one positive entry \(v\), then \(v<1/\pi\) and
\(\Phi(a_1)=2\sqrt{\pi v}\). Transfer this amount of area to the
same coordinate of \(a_2\), initially \(w\ge0\). The other coordinate
of \(a_2\) is positive. At transferred amount \(0<s<v\) every
active derivative in the increasing coordinate is strictly below
\(\sqrt{\pi/s}\). For the planar score use the individual derivative
bound of §1; for the lens or chain when \(w+s\) is smaller use the
strict estimates in (6). When it is larger the chain derivative
is at most 2, whereas \(\sqrt{\pi/s}>\pi\); the lens derivative
is then zero. The constant branch is immediate. Integrate on
\([\epsilon,v]\), then let \(\epsilon\downarrow0\) by continuity.
The profile is locally Lipschitz at positive pairs by §1 and the
inequality is strict on interior intervals, so
\[
                \Phi(a_*)-\Phi(a_2)<2\sqrt{\pi v} .
\]
This contradicts the minimizing split.

If both coordinates of \(a_1\) are positive then
\(\Phi(a_1)=F(a_1)<2\). Both its area derivatives are greater than
\(\pi\): by the planar notation of §1,
\[
 F=d[j(U_-)+j(U_+)+j(\theta)]
          >\pi d/\sin U_+ ,
\]
because \(U_->\pi-U_+\) and \(j\) increases. Thus the smaller
pressure \(2\sin U_+/d\) exceeds \(\pi\). If \(a_2\) also uses the
plane, including a single disk, disjoint planar representatives
give a strict inequality \(F(a_*)<\Phi(a_1)+\Phi(a_2)\) by
uniqueness of the connected planar minimizer [F, QM]. Otherwise
take an active nonplanar branch at \(a_2\). In its larger coordinate
the derivative on increase is at most 2, including at a tie of
masses by choosing the new larger coordinate. This also holds for
a single wall band. Transfer a small positive amount of that
coordinate from \(a_1\) to \(a_2\); the sum decreases by the
two derivative bounds. Again this is impossible.

Thus both costs must be 2, with \(\Phi(a_*)=4\). Its smaller
coordinate is at least \(2/c^2>1/\pi\) by the lens bound. A pair
of positive coordinates with cost 2 must use \(F\), whence their
sum is at most \(1/\pi\) by planar isoperimetry on the union.
If one vector has both coordinates positive, the other therefore
has both positive as well, impossible since \(a_*\) has sum
greater than \(2/\pi\). Each vector is supported on just one
coordinate, necessarily different, with the band equality already
described. This proves (8) and its equality conditions. \(\square\)

## 4. Regularity and the two cuts

The minimum exists and is lower semicontinuous in positive areas by
BV compactness on this bounded cylinder. Doubling by reflection
across both walls gives a partition of the torus of periods \(1,A\)
with doubled areas and exactly doubled cost, because traces match.
It need not minimize among all torus partitions.

We use the local regularity argument of [Y, §2]. To recall why it
applies, two compactly supported smooth interior fields correcting
the two independent areas can be chosen off any given point. If
the area derivatives failed to span, a nontrivial linear combination
of the two indicators would be distributionally constant on the
punctured interior, impossible since it is connected and all three
labels occur. Correcting small errors by their flows costs at most
a constant times the area errors. This gives local perimeter
almost-minimality in the double: at a wall apply the comparison
separately in each reflected half, since a new seam cannot lower
the competitor's cost. By [CLM, Theorem 5.2] we get a finite network
of regular arcs, with only triple vertices at \(120^\circ\).
At each vertex the three sectors have distinct labels. Hence no
vertex is fixed by wall reflection, and a regular edge crossing
a wall is orthogonal to it since the labels are preserved. Interior
first variation gives three pressures \(p_i\), defined up to a
common additive constant, with signed curvature \(p_i-p_j\) on
an arc oriented with \(i\) to the left and \(j\) to the right.
Indeed, the two flows can correct any first-order area-preserving
deformation to an exact one without changing its velocity. The
arcs are straight or circular and continue by reflection with the
same pressure law. We use open chamber representatives, including
their relatively open portions at a wall.

When one chamber is chosen to cut, call it \(D_*\) and let \(a,b\)
be the ordered doubled areas of the two other labels. Then
\(a\ge\alpha,\ b\ge\beta\).

### 4.1. A chamber joins the walls

If a component meets both free walls in its relative interior, take
a simple properly embedded arc in it between those walls. Such an
arc is obtained from a path by removing crossings and smoothing.
It has a collar in the same label. Lift to the infinite strip and
retain a fundamental region between one lift of the arc and its
next horizontal translate. These disjoint proper arcs bound a
compact strip region by separation; the translates tile the strip.
Extend on either side by \(D_*\). No new perimeter is incurred,
even for a curved cut. Reflecting across the walls now gives
bounded non-cut labels of areas \(a,b\) on the full infinite cylinder
of circumference \(A\). Thus
\[
                     2I_h\ge\Psi_A(a,b)\ge\Psi_A(\alpha,\beta)
                                 \ge J .
\]
At equality the reflected cluster is a cylinder minimizer and
preserves each label under \(u\mapsto-u\) modulo \(A\).

For a plane or chain winner equality requires \(a=\alpha,b=\beta\)
by §1. A plane winner's connected filled union lifts to a bounded
planar bubble. A lift of the reflection preserving that bubble fixes
its line of centers since the two labels are preserved; thus the
line projects to either wall. For a chain the two axial intervals
are preserved individually as each carries its own label. A
reflection of the axial circle preserving a proper interval fixes
its midpoint and that of the complementary interval. This is the
vertical chain cut of (1). For the lens, its area must be \(a=\alpha\);
its center is fixed on either wall and the other finite area determines
the spacing of the two interfaces. Choosing the other band as exterior
only interchanges the two complementary spacings. The double band
gives three successive vertical sectors after projection. These are
exactly the placements listed, because projection just identifies
the two sides filled by \(D_*\) after restricting back to the strip.

### 4.2. A chamber contains an essential loop

If an open chamber contains a loop winding nontrivially around the
cylinder, it contains a simple such loop in the interior: push off
the wall, split a generic loop at crossings retaining nonzero winding,
then smooth. A simple essential loop separates the two walls and
is primitive, for instance by capping the ends and using the Jordan
curve theorem. In each cut piece fill the other side by \(D_*\)
and extend to a half-cylinder with the original free wall, reversing
the transverse coordinate for the top piece. The cut again has a
collar of \(D_*\), so costs add. Let \(a_1,a_2\) record the doubled
areas of the non-cut labels in these two pieces, retaining the same
label order. By (8),
\[
     2I_h\ge\Phi(a_1)+\Phi(a_2)\ge\Phi(a,b)
                         \ge\Phi(\alpha,\beta)\ge J .
\]
If equality has two nonempty vectors, §3 gives two wall bands with
the cut chamber between them. Otherwise the empty side is pure
\(D_*\), and the other extended piece minimizes on the half-cylinder.
By [Y] these are the horizontal configurations or the plane. As
before a plane or chain requires \(a=\alpha,b=\beta\), a lens
requires \(a=\alpha\) and allows either order of the two larger
labels, and bands allow all orders. The extensions are by the
cut label only, so returning to \(X_h\) introduces no other placements.

## 5. A universal budget for the no-cut case

The room left by the two comparison profiles above planar
isoperimetry is uniformly small. Put
\[
                     P_0=\sqrt\pi(\sqrt\alpha+\sqrt\beta+\sqrt\gamma).
\]
We claim
\[
                            J<P_0+.26\sqrt\alpha.                 \tag{9}
\]
Let \(r=\sqrt\alpha,\ x=\sqrt{\beta/\alpha},\
y=\sqrt{\gamma/\alpha},\ T=1+x^2,\ S=T+y^2\), so \(A=Sr^2\).
These are auxiliary variables, not the chain parameters. The
two-disk bound \(J/r\le2\sqrt\pi(1+x)\) suffices if \(y\ge x+1\).
We can thus assume \(1\le x\le y\le x+1\).

**For \(1\le x\le2\)** use (5) and both band costs:
\[
             J/r\le\min\{3Sr,\ h_0/r+2Tr,\ 4/r\}.
\]
The middle function is convex in \(r\). Its intersections with
the first and last occur at
\[
          r_1^2=h_0/(T+3y^2),\qquad r_2^2=(4-h_0)/(2T),
\]
respectively, with \(r_1<r_2\) since \(T\le2y^2\).
Below \(r_1\) use the first bound and above \(r_2\) the last;
between them use convexity. It suffices to bound
\[
      E_1=3\sqrt{h_0}\frac{T+y^2}{\sqrt{T+3y^2}},\qquad
      E_2=4\sqrt{\frac{2T}{4-h_0}}
\]
after subtracting \(p=\sqrt\pi(1+x+y)\).

For \(E_2-p\) take \(y=x\), then use convexity in \(x\).
For \(E_1-p\) the second derivative of
\((T+y^2)/\sqrt{T+3y^2}\) in \(y\) is
\(T(15y^2-T)/(T+3y^2)^{5/2}>0\), so take \(y=x\) or \(y=x+1\).
On \(y=x\) the fraction is \((1+2x^2)/\sqrt{1+4x^2}\)
with second derivative \(24x^2/(1+4x^2)^{5/2}>0\).
At the two endpoints on this diagonal, the four required upper
bounds, all strictly below \(.26\), are
\[
 9\sqrt{h_0/5}-3\sqrt\pi,\quad
 27\sqrt{h_0/17}-5\sqrt\pi,\quad
 8/\sqrt{4-h_0}-3\sqrt\pi,\quad
 4\sqrt{10/(4-h_0)}-5\sqrt\pi .
\]
On \(y=x+1\),
\[
 \frac{E_1}{1+x+y}
    =3\sqrt{h_0}\frac{x^2+x+1}{(x+1)\sqrt{4x^2+6x+4}}
    \le 7\sqrt{h_0/32}<\sqrt\pi ;
\]
the derivative has the sign of \((x-1)(3x^2+5x+3)\).

**For \(x\ge2\)** intersect the decreasing horizontal lens bound
\(2/r+\sqrt2 c\) with the increasing vertical lens bound \(2Sr+c\).
This gives
\[
           J/r\le E_3=\frac{(1+\sqrt2)c}{2}
                  +\sqrt{(1-\sqrt2)^2c^2/4+4S}.
\]
Along \((x,y)\mapsto(x+t,y+t)\) the derivative of \(E_3-p\)
is at most \(2\sqrt2-2\sqrt\pi<0\) by Cauchy–Schwarz.
Hence reduce to \(x=2\); by convexity in \(y\) only \(y=2,3\)
remain, and \(E_3-p<0\) in both cases. This proves (9).

## 6. Excluding all remaining minimizers

If neither cut is possible, every component in the doubled torus
lifts to a bounded planar region. Indeed its angular winding vanishes
because folding back to \(X_h\) preserves that winding. Its vertical
winding vanishes as well: it folds into one chamber component, which
misses at least one wall, so it avoids the corresponding circle in
the double. Since each incident label has just one sector at each
vertex, every component closure is an embedded compact surface with
boundary and corners. Its loops push into the interior, so the
covering-space lifting criterion also applies to the closure.
The lift is embedded because its projection is the original inclusion.
Planar isoperimetry on all components, summing square roots within
labels, now gives \(2I_h\ge P_0\).

Hold \(A\) fixed and vary the positive doubled areas of sum \(A\).
The gap \(J-2I_h\) is nonnegative and upper semicontinuous.
If its supremum is positive, a sequence approaching it eventually
has positive gap, hence no cut by §4. Therefore
\[
           J-2I_h\le2\sqrt\pi(\sqrt\alpha+\sqrt\beta)-P_0
                            \le\sqrt{\pi\alpha},
\]
so the sequence stays away from the boundary of the simplex.
A positive maximum is then attained at an interior triple. If the
supremum is zero, every interior triple is a maximizer. As in
[K, §6], it is therefore enough to exclude **any no-cut minimizer
at a gap maximizer**, first to prove the formula, then to exclude
additional ties.

For such a partition, transfer a small doubled area \(\epsilon>0\)
from label \(i\) to label \(j\) by the interior corrections of §4,
that is, transfer \(\epsilon/2\) downstairs. Write primes for the
new data. Maximality, followed by the varied competitor, gives
\[
           J'-J\le2I_h'-2I_h\le(p_j-p_i)\epsilon+o(\epsilon).
\]
On the other hand \(J'-J\ge-\sqrt{\pi/\alpha}\,\epsilon+o(\epsilon)\)
by (6). Indeed any nearby active branch has, after extraction,
a fixed sorting of the labels and a smooth continuation to an
active branch at the original point by the endpoint exclusions in
§1. Its transfer derivative is a difference of two numbers in (6),
including zero for the omitted label. This proves the lower bound
even at ties. Exchanging \(i,j\) yields
\[
                           |p_i-p_j|\le\sqrt{\pi/\alpha}.          \tag{10}
\]

An inner boundary curve of a planar component, oriented with the
label on the left, has total turning \(-2\pi\), including a positive
\(\pi/3\) at each vertex. By (10) its length is at least
\(2\sqrt{\pi\alpha}\). The outer boundary of every component alone
already pays planar isoperimetry for its area. Therefore just this
one inner boundary would give \(2I_h-P_0\ge\sqrt{\pi\alpha}\),
impossible by (9). Every component is a disk.

There are no vertex-free interface circles, since such a circle
would be the entire boundary of a disk on each side, giving the
whole connected torus as two disks glued along a circle. If there
are \(f\) disks then Euler characteristic zero and trivalence give
\(2f\ge6\) vertices. Each label has precisely one sector at every
vertex, so each label's total number of corners is \(2f\).

Suppose the pressures are not all equal. Choose a label of highest
pressure, allowing a tie at the top. The other two labels alternate
around each of its disks; its even number \(n\) of corners satisfies
\[
                       \int\kappa=2\pi-n\pi/3>0 ,
\]
since curvature is nonnegative and positive on an edge adjacent
to a strictly lower pressure. Thus \(n\le4\), the integral is
at least \(2\pi/3\), and there must be at least two such disks.
Choose one of area \(v\) at most half this label's total area \(B_*\).
Its perimeter \(p_*\) satisfies
\(p_*\ge2\sqrt{\pi\alpha}/3\) by (10). On the remaining components
use planar isoperimetry, and note
\[
 \sqrt{B_*}-\sqrt{B_*-v}\le(\sqrt2-1)\sqrt v
                          \le(\sqrt2-1)p_*/(2\sqrt\pi).
\]
Hence
\[
 \begin{aligned}
  2I_h-P_0
    &\ge p_*/2-\sqrt\pi(\sqrt{B_*}-\sqrt{B_*-v})\\
    &\ge (2-\sqrt2)p_*/2
     \ge(2-\sqrt2)\sqrt{\pi\alpha}/3>.26\sqrt\alpha ,
 \end{aligned}
\]
contradicting (9).

If all pressures agree, every disk has straight edges and exactly
six corners by turning. A planar hexagon of area \(v\) has
half-perimeter at least \(12^{1/4}\sqrt v\) by polygonal
isoperimetry [C, proof of Lemma 5.4.3]. Summing gives
\[
             2I_h-P_0\ge3(12^{1/4}-\sqrt\pi)\sqrt\alpha
                                >.26\sqrt\alpha .
\]
This last contradiction completes (1), including the equality cases.

## 7. Equal areas and the exact range of torus doubling

At \(A\le1\) the ordinary doubled torus has systole \(A\).
Its profile is \(\Psi_A(\alpha,\beta)\) by [T] after rescaling.
Since doubling always gives a competitor there, (1) forces equality
and every doubled minimizer minimizes without symmetry restrictions.

For equal areas \(\alpha=\beta=\gamma=A/3\) the two ordinary
band scores are \(3A,4\). In an equal-area chain, (3) gives
\(y=1/2,\delta=0,\ x=2A/(3H^2)-m_0/2\), hence the two chain
scores, whenever available, are
\[
                  C_1=h_0+4A/3,\qquad C_A=h_0 A+4/3 .
\]
The planar score is \(k\sqrt{A/3}\), where
\(k=4\sqrt{2\pi/3+\sqrt3/4}\).

If \(A\le1\), both chain expressions exceed \(3A\), and so do the
planar and lens scores. For the vertical lens this follows from
\(c/\sqrt3>1\); for the horizontal lens use
\(2+\sqrt2 c\sqrt{A/3}>2A+A\).
If \(A\ge1\), the vertical chain expression is at least the horizontal
one, strictly so for \(A>1\). The vertical lens also exceeds the
horizontal chain expression since
\[
                2A/3+c\sqrt{A/3}-h_0>0
\]
already at 1 and increasingly thereafter. Write
\(A_1=3h_0/5,\ A_2=3(4-h_0)/4\), so \(1<A_1<A_2\).
The planar and horizontal lens scores exceed \(h_0+4A/3\) on
\([1,A_2]\) by concavity of each difference and the two endpoint
checks, and exceed 4 above \(A_2\) by monotonicity. The horizontal
chain is available throughout \([A_1,A_2]\): its \(x\) is positive
and at \(A_2\) equals \(2-\pi/3<1\). These comparisons give
(2) and exactly the two asserted transitions.

Finally when \(A>1\), every term of (2) exceeds 3, but three parallel
bands on the doubled torus cost 3 at these same doubled areas.
Thus the uniform reflection principle fails at every height above
one half of the circumference. \(\square\)

## References and scope

* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially [Corollary 6.5 and Remark 6.6](https://arxiv.org/pdf/math/0308262#page=38)
  and Propositions 5.1.1, 7.1.1.
* [F] J. Foisy et al., [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf).
* [QM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Sharp stability inequalities for planar double bubbles](https://arxiv.org/pdf/1211.3698), §1.
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652),
  Definition 5.1 and Theorem 5.2.
* [T] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
* [M] [The double-bubble problem on the infinite flat Möbius strip](https://github.com/blakestone-x/math/blob/2da281b572d1ff821f6cacc63ed1f1974ffeaf7b/Square-Partitions/flat-mobius-double-bubble-classification-3380/theorem.md), §2.
* [K] [The double-bubble problem on every flat Klein bottle](https://github.com/blakestone-x/math/blob/8db01241b02540ecb101ed4e474271d47cb45830/Square-Partitions/flat-klein-bottle-all-double-bubbles-3390/theorem.md),
  in particular the gap method of §6.
* [Y] [Double bubbles on the flat half-cylinder with a free circular wall](https://github.com/blakestone-x/math/blob/a54340ad477f6be88eadbf0216057a974d14dedd/Square-Partitions/flat-half-cylinder-all-double-bubbles-3398/theorem.md).

The scope is the intrinsic flat finite cylinder, with zero wall cost.
It does not include a solid cylinder in three dimensions or prescribed
non-right contact angles. A literature screen on December 17, 2026
covered finite cylinders, free-boundary planar double bubbles and
flat-torus reflection quotients. No historical priority, external
peer review or formal verification is asserted.
