# Five disjoint diameters with at most two pair-factor types

**Proposition.** In a 17-point counterexample to Erdős–Pach #132 whose diameter graph consists of exactly five disjoint diameter edges and seven isolated vertices, the ten pairs of diameter edges yield **at least three distinct retained monic pair factors**. This excludes the entire at-most-two-factor-type subcase of this one matching branch, not its remaining charts.

Normalize diameter one and use a common set of variable names for all endpoint squared-distance labels. For two diameter edges \(AB,PQ\), let
\[
 (a,b,c,d)=(|A-P|^2,|B-P|^2,|A-Q|^2,|B-Q|^2).
\]
Use the determinant convention of the [four-diameter pair-factor audit](../four-disjoint-diameters-four-parameter/README.md):
\[
 F=-\tfrac12\det\begin{pmatrix}
2&1+a-b&1+c-d\\
1+a-b&2a&a+c-1\\
1+c-d&a+c-1&2c
\end{pmatrix}.
\]
After substituting the labels for \(a,b,c,d\), remove any affine factors of strict sign on the interior unit box. The retained monic irreducible factor is the pair's **type**, with the common label names retained, so that factors on different named supports are different types. Its existence and uniqueness are part of the 15-pattern exact audit.

## Two types synchronize midpoint and direction rotations

Write \(u,v\) for the oriented unit edge vectors and \(p\) for the difference of their midpoints. Three endpoint expressions have the geometric interpretations
\[
\begin{aligned}
(a+d-b-c)^2 &=4(u\cdot v)^2,\\
a+b+c+d&=2+4|p|^2,\\
(a-d)^2+(c-b)^2&=8\big((p\cdot u)^2+(p\cdot v)^2\big).
\end{aligned}
\]
The exact 75-assignment audit checks that each of these expressions agrees modulo the retained monic factor across all assignments with that same factor. Therefore a type fixes the shorter projective angle, midpoint distance, and projection-energy value on its class of pairs.

Distinct diameter edges have distinct unoriented directions: the direction of a unit diameter fixes its unique maximum and minimum support vertices. On the projective circle of circumference \(\pi\), a fixed positive shorter angle has at most two neighbors per direction, so it accounts for at most five of the ten pairs. If there are at most two types, there must be exactly two angular values and two types, with five pairs of each. Both angular classes are 2-regular on five vertices, hence each is a cycle. In particular the five directions are a regular projective pentagon: at the smaller angle \(\alpha\) both translates by \(\pm\alpha\) lie in the set, so translation by \(\alpha\) has order five and the smaller of the two angles is \(\pi/5\).

Label the directions in this order and put \(\zeta=e^{2\pi i/5}\). Representatives for their oriented unit vectors can be chosen as \(u_i=u_0\zeta^{3i}\), since \(6\pi/5\) is \(\pi/5\) modulo \(\pi\). The midpoint distances are constant on each of the two projective distance classes. If one class has zero midpoint distance, its five-cycle makes *all* midpoints coincide, and all ten endpoints are cocircular, which is forbidden in N17. Otherwise all midpoints are distinct. They are not collinear: five distinct collinear points already have four distances from an extreme, whereas these midpoints use at most two distances.

The index shift \(i\mapsto i+1\) is an isometry of this noncollinear midpoint set, so extends to a unique Euclidean isometry. It has order five, is orientation preserving, and is a rotation. After translating its center to zero, the midpoints are \(m_i=m_0\zeta^{si}\) for some \(s\in\{1,2,3,4\}\). For adjacent indexes the difference \(p_i=m_{i+1}-m_i\) is nonzero, of constant magnitude, and rotates by \(\zeta^s\) per index. Consequently the projection-energy invariant for these pairs is
\[
 |p_i|^2\left[1+\cos(6\pi/5)\cos\left(\gamma+4\pi(s-3)i/5\right)\right]
\]
for a fixed \(\gamma\), by \(\cos^2 t+\cos^2(t-\beta)=1+\cos\beta\cos(2t-\beta)\). This must be constant. If \(s\ne3\), the five cosine arguments are equally spaced and distinct modulo \(2\pi\); their average cosine is zero, and all five cannot be zero. Since \(\cos(6\pi/5)\ne0\), it follows that \(s=3\).

The endpoints \(m_i\pm u_i/2\) are therefore two concentric regular pentagonal orbits. Both radii are positive because the endpoints are distinct. Equal radii again give ten cocircular points, forbidden in N17.

## Non-antipodal alignment already gives nine lengths

Scale the larger pentagon radius to one and write the smaller as \(x\in(0,1)\). The partners' angle differs from the antipodal alignment by some \(\delta\in[0,\pi/5)\): the matched cross-distance is maximal among shifts by \(2\pi/5\), and equality at \(\pi/5\) would give a second diameter partner. Reflection allows the nonnegative deviation.

Put \(z=x^2\), \(\phi=(1+\sqrt5)/2\), and define \(A=3-\phi,\ B=2+\phi,\ K=B-1,\ c=\phi/2,\ p=(\phi-1)/2\). The within-ring squared lengths are \(Az,A,Bz,B\); the squared diameter is \(\Delta=1+z+2x\cos\delta>B\), since no same-ring pair is a diameter. In particular \(x>9/10\) because \(B>(19/10)^2\), and
\[
 \delta<\delta_0=\arccos((K-z)/(2x))\le\pi/5,\qquad
 Y=2x\sin\delta_0=\sqrt{4z-(K-z)^2}.
\]
The other four cross-ring squared lengths are
\[
 L_\pm=1+z+2x\cos(4\pi/5\mp\delta),\qquad
 H_\pm=1+z+2x\cos(2\pi/5\mp\delta).
\]
With \(\delta>0\), one has \(L_-<L_+\) and \(H_-<H_+\). The upper bounds on \(L_+\) and \(H_+\), and the lower bound on \(H_-\), can be evaluated at \(\delta_0\) by monotonicity. Set
\[
 E_1=c(K-z)-1+(A-1)z,\quad
 E_2=1+z+p(K-z)-A,\quad E_3=Kz-1-p(K-z).
\]
All are positive for \(4/5<z<1\), by their affine expressions. The verifier checks the exact factorizations
\[
\begin{aligned}
 E_1^2-(1-c^2)Y^2&=(5-2\sqrt5)(z-1)\bigl(z-(7+3\sqrt5)/2\bigr),\\
 E_2^2-(1-p^2)Y^2&=(5-\sqrt5)(z-1)\bigl(z-(7+\sqrt5)/2\bigr)/2,\\
 E_3^2-(1-p^2)Y^2&=(5+2\sqrt5)(z-1)^2.
\end{aligned}
\]
All are strictly positive. The first yields \(L_+<Az\), the second \(H_->A\), the third \(H_+<Bz\). For \(\delta>0\) we obtain nine distinct squared lengths in the order
\[
 L_-<L_+<Az<A<H_-<H_+<Bz<B<\Delta.
\]
This is incompatible with the ambient eight distances.

## Antipodal alignment admits no isolated extension point

The remaining endpoints can be written \(E=\{\zeta^i,-x\zeta^i:0\le i<5\}\), with \(9/10<x<1\). There are precisely six distinct known nonunit squared levels
\[
 Az,\quad A,\quad Bz,\quad B,\quad L=1+z-\phi x,\quad H=1+z+(\phi-1)x
\]
and the diameter \((1+x)^2\). Their distinctness follows from the same strict separation inequalities at \(\delta=0\), with \(L_-=L_+\) and \(H_-=H_+\). Thus there is only one hidden nonunit level in the full N17 palette. The center would require the two missing, distinct levels \(z\) and 1, since \(L<z<1<Az\). It cannot be added.

Any isolated point different from the center has three known radii to the outer pentagon: otherwise at least three outer radii equal the one hidden level, whose circle center would be the circumcenter of three outer anchors, the origin. The dihedral symmetry of the whole endpoint set reduces the outer anchor triples to the two representatives \((0,1,2)\) and \((0,1,3)\). The verifier enumerates all \(2\cdot6^3=432\) assignments of the three known squared radii. Subtracting the first radius equation from the other two gives an invertible linear system in the point's two coordinates. Use the basis \((1,\zeta)\) with Gram off-diagonal \(p=\cos(2\pi/5)\); the \(\zeta^i\) are obtained by the recurrence with coefficient \(2p\). Thus candidate coordinates are exact quadratic polynomials in \(x\) over \(\mathbb Q(\sqrt5)\).

Substitute the resulting candidate into the first radius equation. All eight identically satisfied cases give a point identically equal to a known endpoint (and with its diameter radius); the remaining equations are nonzero. Discard constants and factor every nonconstant equation over \(\mathbb Q(\sqrt5)\). On each irreducible factor, equality of the ten candidate radii, or equality to a known level, is determined exactly by polynomial remainders. Reject if a zero or diameter radius occurs, or if at least two additional distinct radii are needed. This rejects 798 of the 806 factor occurrences. The other eight have zero real roots in the wider interval \((9/10,1)\), by exact Sturm variations with exact signs in the chosen field embedding.

Hence there is no possible isolated point over the remaining endpoints, ruling out this entire two-factor-type branch of the five-diameter matching. Run the companion checker with SymPy 1.14 and compare the exact receipt.
