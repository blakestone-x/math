# Exactly three pair factors cannot give three projective angles in the N17 five-diameter matching

**Proposition.** Suppose the diameter graph of a 17-point Erdős–Pach #132 counterexample consists of five disjoint diameter edges and seven isolated points. If its ten pairs of diameter edges give exactly three monic pair-factor types, their five projective directions have **exactly two** distinct shorter angular distances. This does not exclude the case in which one of the two projective pentagon angle classes splits between two factor types.

Use the exact pair-factor convention and midpoint invariants of the [two-type exclusion](../five-disjoint-diameters-two-pair-types/README.md). If there are three angular values, each corresponds to exactly one factor type. Thus, within each angle class, the squared midpoint distance and the projection energy
\[
 W_{ij}=(p_{ij}\cdot u_i)^2+(p_{ij}\cdot u_j)^2,\qquad p_{ij}=m_j-m_i,
\]
are constant; here \(m_i\) is the midpoint and \(u_i\) a unit direction. By the [three-type dimension theorem](../m5-three-pair-factor-dimension/README.md), the directions in the three-angle case are a five-subset of a regular projective hexagon or heptagon. Write \(P_6,P_7\) for these projective polygons. Angles lie modulo \(\pi\), so after a rotation the unit directions are represented by angles \(t_i=\pi i/q\) with \(q=6\) or \(7\) and the indicated five index choices.

Write \(x,y,z\) for squared midpoint distances at projective steps 1, 2, 3. If \(x=0\), all midpoints coincide in each of the templates below. For the consecutive-five template this follows from the step-one path; for \(P_7\) with indices \(0,1,2,3,5\), the first four coincide and hence their step-two and step-three distances are zero, connecting the last. For \(0,1,2,4,5\), step one identifies \(0,1,2\) and \(4,5\); step two is zero from \(0,2\) and then identifies \(2,4\). Ten equal-midpoint endpoints would be cocircular, forbidden in N17. We may therefore normalize midpoint shape to \(x=1\) without changing direction angles or the equality of energies.

## The projective hexagon

Up to rotation take indices \(0,1,2,3,4\). The exact doubled midpoint Gram minors give a Gröbner basis containing \(z(z-1)^2(z-4)\). At these three values the accompanying polynomials uniquely force, respectively, \(y=1,0,3\). The resulting midpoint shapes are:
* \(z=0,y=1\): three equilateral positions, repeated with period three;
* \(z=1,y=0\): two positions alternating;
* \(z=4,y=3\): five consecutive vertices of a regular hexagon.

These identifications follow by comparing the complete midpoint distance tables, including repetitions. For a nonzero midpoint difference \(p_{ij}\),
\[
 W_{ij}=|p_{ij}|^2\bigl(1+\cos(t_j-t_i)\cos(2\arg p_{ij}-t_i-t_j)\bigr).
\]
In the alternating case the four consecutive differences have the same argument modulo \(\pi\), whereas \(t_i+t_{i+1}\) increases by \(\pi/3\). Their cosines at four distinct arguments cannot all be equal.

In either rotating shape write \(m_i=R\exp(\mathrm i(\psi+i\sigma))\), where the actual rotation step \(\sigma\) is \(\pm\pi/3\) or \(\pm2\pi/3\). For gaps \(k=1,2\) the angle in the last cosine is
\[
 2\psi + (2i+k)(\sigma-\pi/6)+\pi\pmod{2\pi}.
\]
For \(\sigma=\pi/3\) or \(-2\pi/3\) the four gap-one arguments are distinct modulo \(2\pi\), again impossible. For \(\sigma=-\pi/3\) or \(2\pi/3\) each gap sequence alternates antipodal arguments, so equality requires a zero cosine. But the two gap constants differ by \(\sigma-\pi/6=\pm\pi/2\); they cannot both have zero cosine. The nonzero coefficients \(\cos(\pi/6),\cos(\pi/3)\) and nonzero differences in both gap classes justify all these deductions. This excludes \(P_6\).

## The projective heptagon: exact midpoint ratios

The three templates up to dihedral symmetry are \(W=(0,1,2,3,4),(0,1,2,3,5),(0,1,2,4,5)\). For each, the doubled Gram basis at \(x=1\) gives a quartic in \(z\) and an equation determining \(y\) uniquely given \(z\). The checker exhibits four distinct solutions in the following form: three are regular heptagon midpoint shapes, with midpoint rotation step \(\sigma=\pm2\pi r/7\) for \(r=1,2,3\), and one is the rational anomalous ratio shown below. The quartic has degree four, so this exhausts the candidates, including possible nonpositive or nonplanar solutions.

| \(W\) | Anomalous \((x,y,z)\) |
| --- | --- |
| \((0,1,2,3,4)\) | \((1,1/2,2)\) |
| \((0,1,2,3,5)\) | \((1,1/2,1/4)\) |
| \((0,1,2,4,5)\) | \((1,4,2)\) |

For the regular ratios use \(\xi=e^{2\pi i/7}\) and the consecutive-square normalization of \(2-\xi^{rk}-\xi^{-rk}\) for each gap \(k\). The quartics and the linear-in-\(y\) equations evaluate exactly modulo \(\Phi_7\), where the checker also verifies distinctness of the four \(z\) entries.

To exclude the rational anomalies, translate and rotate a representative so \(m_0=0,m_1=1\). From the squares \(d_{ij}\), the real component of \(m_i\) is \(r_i=(d_{0i}+1-d_{1i})/2\). Choose a noncollinear reference \(v\), put \(D=d_{0v}-r_v^2>0\), and set \(s_i=((d_{0i}+d_{0v}-d_{iv})/2-r_i r_v)/D\). The two reflected midpoint embeddings are \(m_i=r_i\pm i\sqrt D\,s_i\). The checker verifies their full distance tables.

Their coordinates belong to the cyclotomic field \(\mathbb Q(\xi)\): in all three cases \(\sqrt{D/7}\) is rational, and \(\tau=\xi+\xi^2+\xi^4-\xi^3-\xi^5-\xi^6\) has square \(-7\). Either sign of \(\tau\) is handled. For any orientation angle \(\theta\) of this reference shape relative to the actual directions, energy equalities within a class require vanishing of the real parts of \(e^{2i\theta}\) times the within-class differences of
\[
 (m_i-m_j)^2(\xi^{-i}+\xi^{-j}).
\]
The constant terms \(|m_i-m_j|^2\) cancel within each class. By exact reduction modulo \(\Phi_7\), every anomalous embedding has two such differences \(A,B\) with \(A\overline B-\overline A B\ne0\). Their two real linear conditions have rank two in \((\cos2\theta,\sin2\theta)\), impossible.

## The projective heptagon: the regular ratios

For a regular midpoint ratio write \(m_i=R\exp(\mathrm i(\psi+i\sigma))\) with \(\sigma=2\pi r/7\), \(r\in\{\pm1,\pm2,\pm3\}\). There are at least three step-one pairs with no wrap in every template. For these the doubled relative phases are \(2\psi+(2i+1)(\sigma-\pi/7)+\pi\). If \(2r-1\) is nonzero modulo seven they are distinct for distinct starts, so their cosines cannot all be equal. Thus \(r=4\) modulo seven, and the midpoints and a choice of unit direction representatives co-rotate by \(\xi^4\) per index. The endpoints are two concentric regular-heptagon orbits sampled at the same five indices. Since the five-index set shows all three circular difference classes, and both signs of every cross offset are attained by its two cross pairs, its distance **support** equals that of the complete two heptagon orbits. The equal-radius case gives ten cocircular endpoints and is excluded.

Scale the larger radius to one and write \(0<t<1\) for the other, \(w=t^2\), and \(c=\cos(\pi/7)>7/8\). The matching diameter is the maximal cross value. Its relative deviation from the antipodal angle is therefore \(0\le\delta<\pi/7\); equality at \(\pi/7\) would give a second diameter partner. Let \(A_k=2-2\cos(2k\pi/7)\) for \(k=1,2,3\), and \(B=A_3=2+2c\). The squared diameter \(1+w+2t\cos\delta\) exceeds \(B\). In particular \(t>93/100\). With \(a=\sin(\pi/14)\in(1/5,1/4)\), one has \(A_1<1,\ 12/5<A_2=2+2a<5/2,\ A_3>15/4\). Hence the six squares \(wA_k,A_k\) are all distinct, with \(A_1<wA_2\) and \(A_2<wA_3\).

Put \(K=1+2c\), \(\delta_0=\arccos((K-w)/(2t))\), so \(\delta<\delta_0\le\pi/7\). The smallest cross-ring squares are \(L_\pm=1+w-2t\cos(\pi/7\pm\delta)\). Both are below \(wA_1\). Indeed evaluate the larger at \(\delta_0\); put \(Y=\sqrt{4w-(K-w)^2}\) and \(E=c(K-w)-1+(A_1-1)w\). This affine \(E\) is positive, as its minimum for \(w\le1\) is \(2(1-c^2)>0\). The exact identity
\[
 E^2-(1-c^2)Y^2=
 2(c+1)(w-1)\bigl((8c^3-4c^2-8c+5)w-1\bigr)
\]
has positive right-hand side: the cubic in \(c\) is increasing on \([7/8,1]\) and equals one at 1. Thus \(L_\pm<wA_1\). If \(\delta>0\) these two cross values are distinct. If \(\delta=0\), they coincide, but the next cross value \(1+w-2ta\) lies strictly between \(A_1\) and \(wA_2\), using \(t>93/100\) and the bounds just given. In either case there are two cross nondiameters distinct from all six same-ring values, plus the diameter: at least nine distances. This excludes the remaining \(P_7\) shapes.

Run the companion checker with SymPy 1.14. It checks the midpoint polynomial identities and roots, both reflected orientations of each anomalous midpoint shape, and the stated cross-ring separation identity. Only the two-projective-angle split-color pentagon remains in the exactly-three-factor-type branch.
