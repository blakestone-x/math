# Degree-five diameter stars: the rank-one angular restriction

**Proposition.** In the remaining seventeen-point Erdős–Pach case, if a vertex has diameter degree five and its five diameter neighbors have real universal collision rank one, then the neighbors are a full five-term progression on their strict unit-circle arc. This leaves three unknown metric lengths. The rank-two angular cases are not addressed geometrically here.

As in the prior degree-six work, the unit diameter, the five diameter neighbors of an origin, and any other point set with at most eight distances give a strict arc of width below \(\pi/3\), since a diameter triangle is excluded by the diameter-cover obstruction. If some other diameter hits a neighbor, it hits an endpoint and gives a strictly decreasing list of five distances to the arc after reflection, beginning with 1. Otherwise, take any diameter not incident to the origin, guaranteed by the cover bound. This edge crosses both extreme spokes, furnishing an endpoint on the far side of the arc whose five arc distances strictly decrease and are all less than one. These are the contact and crossing witnesses of [AP6](diameter-degree-six-ap6.md#geometric-reduction-to-monotone-incidences); this geometric step does not require equal spacing.

## Primitive angle profiles

There are between four and seven positive angle differences. Form the integer relation group from all equalities of positive differences among the five unwrapped real angles, with the first angle zero. At free rank one, its collision rows in four coordinates have rank three. Each row has squared norm at most six, since the only bigger doubled root would identify a nonzero real difference with its negative. The primitive free coordinate vector is given by the signed minors of three independent rows after dividing by their common gcd. Hadamard bounds each coordinate in absolute value by \((\sqrt6)^3<15\). Thus enumerate primitive tuples \(0=b_0<\cdots<b_4\le14\) with at most seven positive differences, up to reflection, and check collision row rank three. Checking modulo 1009 gives the exact rank because every nonzero rank-three minor has absolute value at most 14; rank above three is impossible with the nonzero integer tuple in the kernel. The profile counts by number of positive differences are 1,3,3,4 for four through seven. The four-difference profile is the full five-term progression and is not tested.

Write \(z=e^{i\theta}\) for the free step, \(n=\max b_i\), and put \(0<\theta<\pi/(3n)\). A positive difference \(j\) gives the known nonunit squared length \(S_j=2-z^j-z^{-j}\); the unit squared length is known too. If there are \(d\) positive differences, there are \(7-d\) unknown squared lengths. Since the witness distances strictly decrease, each unknown occurs at most once among them.

## Exact phase check

Use the Cramer equations, norm, fourth incidence and nonunit-radius tests from [AP6](diameter-degree-six-ap6.md#exact-four-incidence-check). For \(d=6,7\), a witness has at least four known incidences, so three determine its coordinates, and any fourth must satisfy the extra equation. Require their order on the arc, including the unit at the first endpoint for contact. For \(d=5\), separately try four known incidences, and then the case of exactly three. In the latter, the two unknown arc incidences are distinct and fill both unknown labels. The radial squared length, below one, must therefore be either a known chord \(S_j\), or equal to one of the two unused anchor incidences at \(z^k\). With Cramer numerators \(U,V\) and determinant \(\Delta\), these two alternatives respectively add the equations
\[
             UV-S_j\Delta^2=0,\qquad
             \Delta-Uz^{-k}-Vz^k=0.
\]
The second equation follows by cancelling the radial squared term from the distance to \(z^k\).

Take exact univariate gcds, removing factors that force unit radius or whose roots are phases of order at most \(6n\). A nonconstant factor coprime to its reversal has no nonzero unit-circle root. For a reciprocal factor of even degree \(2m\), divide by \(z^m\) and express the result in \(x=z+z^{-1}\) using \(z^{k}+z^{-k}=x(z^{k-1}+z^{-(k-1)})-(z^{k-2}+z^{-(k-2)})\). At a permitted phase,
\[
              2-\frac{10}{9n^2}< x <2 .
\]
An exact rational root count on the closed interval with these endpoints therefore excludes a factor if it has zero roots there. All of these removals are checked over the integers or rationals, not by numerical phase sampling.

For ten tested profiles, the only surviving assignment is a contact at exponents \(0,3,4,6\) of the arc \((0,2,3,4,6)\), prescribing \(1,S_3,S_2,S_1\) respectively. Its phase is a root of the irreducible factor
\[
             z^8+2z^7+z^6-2z^5-3z^4-2z^3+z^2+2z+1 .
\]
Perform the reconstruction in its exact number field, which represents all conjugate choices. The remaining arc distance at exponent two and the radial squared length of the contact point supply the two additional distinct metric labels. Hence the spectrum of a putative configuration in this branch is now fully determined. Enumerate all \(8^3\) assignments of distances to the first three fixed arc anchors, solving after subtraction and testing the absolute equation and the other known anchors, the origin and the contact point. This is a necessary-condition test which even allows candidate coincidences with some of these points. Only five possible points remain beyond the three fixed anchors, so no seventeen-point extension exists.

Thus no rank-one profile with five, six or seven positive angle differences survives.

**Replay.** Python 3 and SymPy: `python diameter-degree-five-rank-one.py | diff -u diameter-degree-five-rank-one-replay.txt -`. The rows give the exponent profile, case, at-least-four-known assignments, exactly-three-known assignments, and surviving finite phases over all radial choices. The final row gives the 512 exact extension assignments, five possible points other than the fixed three, and an upper bound of eight on the whole configuration. There is no search over planar point sets.
