# Two noncongruent standard chains with the same areas and homology on a flat torus

**Theorem.** On the rectangular flat torus \((\mathbb R/10\mathbb Z)\times(\mathbb R/\mathbb Z)\), there are two nonisometric standard chains with the same prescribed area pair and the same vertical homology class. Both enclose two chambers of equal area. One chain has equal pressures and straight separators; the other has unequal pressures and curved separators.

This answers the literal unrestricted uniqueness suggestion in Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst, [Remark 2.3.1][CH]: “We believe the standard chain is also unique up to isometries of the torus for given areas and homology class.” The definition is their Definition 15, not a minimizing hypothesis. The construction does **not** disprove their classification of minimizers or show nonuniqueness among perimeter minimizers. We claim no priority.

## 1. A family with an asymmetric pair of chord lengths

Use horizontal coordinate \(X\) of period 10 and vertical coordinate \(Y\) of period 1. Write
\[
z=2/5,\quad y=3/5,\quad \beta=\pi/6,\qquad 1\le l\le4,
\]
\[
\delta=\arctan\frac{y-z}{\sqrt3+2yz/l},\qquad
\theta_1=\beta-\delta,\qquad\theta_2=\beta+\delta.
\]
These are the parameters \(C_1=z,C_2=y,C_3=l\) of [CH, Proposition 7.2.1][P]. Here \(0<\delta<3/25\), \(0<\theta_1<\theta_2<\pi/3\). We verify the drawing and its areas directly.

On each of the lines \(X=\pm l/2\) put two junctions, at \(Y=0,z\). Draw an outer circular arc on the chord from height 0 to \(z\), bulging away from the central band, making angle \(\theta_1\) with that chord at its tips. Do the same from \(z\) to 1 with angle \(\theta_2\). Draw the horizontal-chord separators of length of chord \(l\), one at \(Y=z\) bowing upward and one at \(Y=0\) bowing downward, both with chord angle \(\delta\). All arcs are minor arcs, with central angle twice the prescribed chord angle. Call the chamber containing \((0,z/2)\) region 1 and the other chamber inside the outer arcs region 2.

The separating arcs lie inside \(|X|\le l/2\); the outer arcs lie outside that interval except at their tips, protruding at most \(\tfrac12\tan(\pi/6)<1/2\) on each side. Thus the drawing fits without horizontal wraparound. The two separators stay disjoint even after the vertical identification: the sum of their sagittas is
\[
l\tan(\delta/2)<(l/2)\tan\delta< 2/(5\sqrt3)<y,
\]
where \(\tan(\delta/2)<\tfrac12\tan\delta\). In particular each enclosed component is a disk with four sides (its two outer arms and its two separating arcs). Their closed union wraps once around the vertical direction and its exterior is an annulus. It is a minimal swath since either enclosed chamber alone is contractible. The chain is symmetric about the vertical geodesic \(X=0\).

At the upper right junction the three outgoing tangent angles relative to the positive horizontal direction are \(\theta_1-\pi/2,\ \pi/2-\theta_2,\ \pi-\delta\), spaced by \(2\pi/3\). The other junctions follow by reflection. The positive outer curvatures and positive curvature of the separator bowing into region 2 satisfy
\[
\frac{2\sin\theta_1}{z}-\frac{2\sin\theta_2}{y}
=\frac{2\sin\delta}{l}>0 .
\]
Indeed the left side is \(((y-z)\cos\delta-\sqrt3\sin\delta)/(yz)\), so this is precisely the defining relation for \(\delta\). This verifies all the geometric requirements for a standard chain, with unequal pressures.

## 2. A sign change of the area difference

Put
\[
M(v)=\frac{v-\sin v\cos v}{2\sin^2v}
=\frac{\int_0^v\sin^2 t\,dt}{\sin^2v},\qquad 0<v<\pi/2 .
\]
A circular segment of chord \(c\) and chord angle \(v\) has area \(c^2M(v)/2\), by subtracting its triangle from its sector. Since \(\sin t\ge(t/v)\sin v\) for \(0\le t\le v\) and \(\sin\) is increasing there,
\[
v/3\le M(v)\le v .
\]
Both separating segments add to region 1 and subtract from region 2. Thus
\[
A_1=zl+z^2M(\theta_1)+l^2M(\delta),\qquad
A_2=yl+y^2M(\theta_2)-l^2M(\delta),
\]
agreeing with [CH, Proposition 7.2.1][P]. Their continuous difference is
\[
\Delta(l)=A_2-A_1
=l/5+(9/25)M(\theta_2)-(4/25)M(\theta_1)-2l^2M(\delta).
\]
For the positive sign at \(l=1\), use \(M(\theta_2)\ge M(\theta_1)\): indeed \(M'(v)=(\sin v-v\cos v)/\sin^3v>0\), since the numerator vanishes at zero and has derivative \(v\sin v>0\). Also \(\delta(1)<(1/5)/(17/10+12/25)<1/10\). Therefore \(\Delta(1)\ge1/5-2\delta(1)>0\).

At \(l=4\) we have \(\delta(4)>1/10\), since
\[
\tan(1/10)\le \frac{1/10}{1-1/200}
<\frac{1/5}{7/4+3/25}<\tan\delta(4).
\]
Also \(\theta_2<\pi/6+3/25<13/20\), using \(\pi<22/7\); the uniform bound \(\delta<3/25\) follows from \(\sqrt3>17/10\). Consequently
\[
\Delta(4)<4/5+(9/25)(13/20)-32/30<0 .
\]
The intermediate value theorem gives \(l_*\in(1,4)\) with \(A_1=A_2\).

## 3. Matching the area pair with a straight-separator chain

At this root set \(T=A_1+A_2=l_*+z^2M(\theta_1)+y^2M(\theta_2)\). The preceding bounds give \(1<T<5\). Repeat the same drawing with both vertical chord lengths \(1/2\), both outer angles \(\beta\), straight separators, and horizontal chord length
\[
l_0=T-M(\beta)/2 .
\]
Here \(0<l_0<5\); again all arcs fit inside the same torus. The angles and curvature difference are the equal-pressure case of the same conditions. Its two areas are each \(l_0/2+M(\beta)/4=T/2\), as in [CH, Proposition 7.2.2][P]. The homology class of its vertical band is unchanged. It cannot be isometric to the first drawing, since its two separating arcs are geodesic segments and every arc of the first drawing has nonzero curvature.

Neither construction minimizes perimeter: the unequal-pressure chain has total length at least \(2(z+y)+2l_*>4\). For the equal-pressure chain \(l_0>1-\pi/12>1/2\), so its length is at least \(2+2l_0>3\). Three vertical unit cuts give a double band of perimeter 3 for the same prescribed areas.

[CH]: https://www.ams.org/tran/2004-356-09/S0002-9947-04-03551-2/S0002-9947-04-03551-2.pdf#page=6
[P]: https://arxiv.org/pdf/math/0308262#page=40
