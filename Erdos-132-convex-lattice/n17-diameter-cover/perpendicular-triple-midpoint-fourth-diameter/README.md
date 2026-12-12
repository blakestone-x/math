# Three co-centered diameters with a perpendicular pair leave no displaced fourth diameter

**Proposition.** Suppose a finite planar set of diameter 2 determines at most eight distances and contains the six endpoints of three diameters with common midpoint, two of them perpendicular. Suppose the third diameter is not a bisector of the perpendicular axes. Then no fourth diameter can have a different midpoint if it is disjoint from the six anchors and neither of its endpoints is at diameter distance from any of the anchors. In particular this entire perpendicular six-distance core case is excluded from the four-disjoint-diameter branch of the 17-point Erdős–Pach residual.

This does not assume a reflection of the fourth diameter. The excluded bisector limit gives only four old anchor distances and is outside the proposition. If the three co-centered diameters already give seven old distances, use the distinct [triple-antipodal seven-distance theorem](../../erdos132-six-circle-antipodal-seven-chord-sharp.md): it permits at most two outsiders and so cannot occur in a 17-point counterexample under the eight-cocircular obstruction. The current statement covers the generic perpendicular case that the seven-distance theorem does not.

## 1. Coordinates and exact generic angle filter

Normalize the common circle to radius 1 and write the three antipodal unit vectors as
\[
e_0=(1,0),\quad e_1=(0,1),\quad e_2=(c,d),
\qquad c^2+d^2=1,\quad c>d>0.
\]
This order is possible by signs and exchanging the two perpendicular axes; equal \(c,d\) is the excluded bisector limit. The known five squared nondiameter lengths are \(2+2\lambda\), for
\[
\lambda\in\{0,c,-c,d,-d\},
\]
and the sixth old squared length is 4. There are thus at most two novel squared lengths. The endpoints \(P,Q\) of a displaced fourth diameter cannot include the origin: a point at distance 2 from the origin has two squared distances to each anchor antipodal pair summing to \(2(1+4)=10>8\). Also at least one of \(P,Q\) lies strictly outside the anchor circle. Otherwise their distance 2 and the triangle inequality force them to be antipodal unit vectors, with the original midpoint.

For a point \(P=(x,y)\), its six squared radii to the anchors are represented by their half-offsets \(\lambda=(|P-e|^2-2)/2\). On an axis, the two half-offsets form an unordered pair. The three pairs have one common sum \(S=|P|^2-1\); if distinct pairs share one label, their other label would also be equal, hence the pairs must be identical. Any loop pair (equal radii to the two anchors) can occur only once, since two zero projections force \(P=0\). Not all three pairs are identical: for a nonzero vector \(P\), one fixed value of \(|P\cdot e|\) can occur on at most two distinct unoriented unit directions. These facts restrict the combinatorics of the pairs before using any equality of their numerical values.

Put \(A=1+t^2,\ C=1-t^2,\ D=2t\), so \(c=C/A,d=D/A\), and \(0<t<\sqrt2-1\). Multiply all half-offsets by \(A\). The old alphabet is \(0,C,-C,D,-D\) and the possible new symbols are \(U,V\). The three pair sums must agree; write their common sum in scaled units as \(S_0\). Orient each pair and write the signed differences as \(Z_0,Z_1,Z_2\). The complete necessary linear equations on the used new symbols are the two sum equalities and
\[
A Z_2=C Z_0+D Z_1.
\]
The coordinates are \(x=Z_0/(2A),\,y=Z_1/(2A)\). The norm condition is
\[
Z_0^2+Z_1^2-4A^2-4A S_0=0.
\]
One choice of simultaneous sign of all three differences suffices, since replacing \(P\) by \(-P\) preserves validity and old/novel palettes.

The exact verifier enumerates 4,935 pair profiles before orientation and 10,710 oriented rows. Work over \(\mathbb Q(t)\) with only the used novel symbols as unknowns. If a row is generically inconsistent, choose a nonzero augmented minor of size exceeding the coefficient matrix's rank; every specialization satisfying the row must annul it. All generically consistent rows have full rank in their used new symbols. Choose a nonzero pivot determinant, solve by Cramer's rule away from its zeros, and substitute in the norm. If its numerator is nonzero, its zeros are additional exceptions. In the 63 rows where the norm instead holds identically, the solved \(S_0\) is identically zero, so the point lies **on** the anchor circle away from the determinant exceptions.

Thus any point strictly outside the anchor circle requires an exceptional angle. The exact ledger collects 953 short obstruction/norm polynomials plus 14 pivot denominators, including the constant denominator. They have 474 distinct monic irreducible rational factors. Discard \(t\) and \(t^2+2t-1\) (boundary), and discard factors without a root in the slightly larger rational interval \([0,5/12]\). This leaves 102 factors, of degrees \(1,2,3,4,6\) in counts \(2,10,27,52,11\), respectively. The tighter geometric condition \(c>d>0\) is imposed in the subsequent exact point check.

## 2. Every point is a linear pin at a fixed angle

For a nonzero point, any radius to the six anchors occurs at most twice: the radius circle about \(P\) meets the unit circle in at most two points. With at most two novel labels and six incidences, at least two incidences have old nondiameter labels.

If there are at least three old incidences, use any corresponding triple of anchors. They are noncollinear (distinct points on a circle). Subtracting two squared-distance equations determines the candidate point by an invertible linear system, and testing the first equation verifies all three.

If there are exactly two old incidences, they must lie in the same opposite pair. Otherwise two mixed pairs would each use a novel label and the third pair would use only novel labels. Distinct mixed pairs have disjoint labels, leaving no possible third pair (it would share a label with one while being different). Equal mixed pairs instead force the third pair to be a loop of the other novel label. This would make \(P\) perpendicular to one axis and have equal absolute projections on the other two. This is impossible for the present axes: if \(P\perp e_0\) the other two absolute projection ratios are \(1,d\), if \(P\perp e_1\) they are \(1,c\), and if \(P\perp e_2\) they are \(d,c\), all unequal.

Consequently with exactly two old incidences the two all-novel opposite pairs are identical mixed pairs of the two novel labels. (Two different double-label pairs cannot have the same sum.) Thus \(P\) lies on one of the two lines through the origin imposing equality of absolute projections on their axes. Its projection on the remaining axis is fixed by the two old radii to that antipodal pair. This line and projection determine \(P\) by a nonsingular linear system; singularity would imply the same impossible perpendicular/equal-width condition above. The old pair also cannot be a loop, for that would impose zero projection on that third axis. This covers all possible pins for either endpoint and needs no square-root extensions of the angle field.

## 3. Exact finite filtering

For each retained irreducible angle factor \(h(t)\), use its number field \(\mathbb Q[t]/(h)\). The verifier selects a small prime with a linear residue of \(h\), with rational coefficients defined, with the anchor denominators and all pin determinants nonzero, and with distinct old labels (and 0 and 4) in the residue. This gives a well-defined specialization for every pin in that angle field. It enumerates the linear pins in the finite field and retains pairs at squared distance 4 with at most two additional radius residues across the six anchors. An actual pair induces such a pair of residues: equalities survive specialization, and modular collisions can only lower the number of labels. Modulo the prime the code does not assume positivity, exact distinctness, or strict inequality of radii. Crucially it preserves **all pin identities** attached to each retained residue point, so distinct characteristic-zero pins merging modulo the prime cannot be lost.

One hundred angle factors have six retained modular pairs, one has eight, and one has ten. Reconstruct the relevant pins exactly in their angle fields. For every real embedding with \(0<t\) and \(c>d>0\), test the actual anchor radii, that the pair uses at most two additional labels, and that its squared distance is 4 with at least one endpoint strictly outside the anchor circle. Each sign is certified by refining a rational isolating interval for the algebraic parameter. The exact refinement reconstructs 1,232 point occurrences. There are **zero** physical pairs. This excludes the claimed subtype without needing any further extension points or multiplicity constraints.

Run `python verify.py` with SymPy. The verifier is standalone and checks all row, factor and modular-pair counts before reporting the exact geometric outcome.
