# Nine cocircular points: the single-coset case is impossible

**Proposition.** In a planar 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132), nine points on a circle cannot all belong to a single coset of the stabilizer of their normalized angle-difference set. In particular, a counterexample cannot contain nine vertices of any regular h-gon with \(9\le h\le17\).

This is one branch of the nine-cocircular problem, not an exclusion of every nine-point circle. The [preceding ten-cocircular exclusion](https://github.com/blakestone-x/math/tree/b2ce69e96c9fe169b58814c0dff11a13d6f0faaa/Erdos-132-convex-lattice/n17-diameter-cover) is an input, as is the standard diameter/pair count restricting the full set to eight distances. In particular, if nine points B lie on one circle, the other eight are off it.

## 1. Angle-set alternatives

Normalize the circle to radius 1, and let \(A\subseteq\mathbb R/\mathbb Z\) be the nine angles of B. A chord length determines its angle-difference class up to sign, so \(|A-A|\le17\). Let H be the stabilizer of \(A-A\), \(h=|H|\), and \(\ell=|A+H|/h\). The stabilizer is finite. [Kneser's addition theorem](https://arxiv.org/abs/1303.3539) gives
\[
     (2\ell-1)h\le |A-A|\le17,\qquad \ell h\ge9.
\]
The possible pairs \((h,\ell)\) are \((1,9),(3,3),(5,2)\), and \((h,1)\) with \(9\le h\le17\). Indeed for \(h=2,4,6,7,8\) the smallest possible \(\ell\) already violates the first bound; for \(h\ge9\) only \(\ell=1\) is possible. If \(\ell=1\), finite subgroups of \(\mathbb R/\mathbb Z\) give a regular h-gon.

Conversely, the proposition's regular-polygon formulation follows directly from the same geometric tests below, without requiring that the polygon order be the exact stabilizer. For any nine vertices of these polygons, every polygon chord length already occurs among B: B and each step translate of B intersect since \(2\cdot9>h\). Their old squared lengths and number of allowed new squared lengths are
\[
   D_h=\{2-2\cos(2\pi j/h):1\le j\le\lfloor h/2\rfloor\},
   \qquad q_h=8-\lfloor h/2\rfloor.
\]

## 2. Proper nine-subsets of the regular polygons, h from 10 through 17

A noncentral point P has any particular distance to at most two vertices of B, since the two circles are distinct. There are nine incidences and at most eight lengths, so some pair from B is equidistant from P. The perpendicular bisector of the pair is a polygon reflection axis passing through the center. Up to symmetry use an axis with angle \(a\pi/h\), where \(a=0\) is always available and \(a=1\) accounts for the second axis type if h is even. Indeed, rotation by one step increments the axis index by 2 modulo h. Let \(t\) be the signed coordinate of P along that line. The full polygon distance levels are \(1+t^2-t s_i\), where
\[
       s_i=2\cos((2i-a)\pi/h).
\]
Each distinct projection gets a mask of vertices with that projection. Distinct projections give distinct levels since \(t\ne0\).

There are at least \(9-2q_h\ge3\) old-distance incidences, hence two distinct old levels because each level occurs at most twice. Assign distinct old squared lengths u,v to distinct projections \(s_i,s_j\), so \(t=\alpha/\beta\), where \(\alpha=v-u\) and \(\beta=s_i-s_j\ne0\). At another projection s the old value w occurs precisely when
\[
       \beta^2 w=\beta^2+\alpha^2-\alpha\beta s.
\]
The checker uses exact arithmetic in \(\mathbb Z[Z]/(\Phi_{2h}(Z))\), with \(Z=\exp(i\pi/h)\), and discards \(t=\pm1\) by the preceding ten-cocircular bound. It retains every nine-vertex mask whose distance spectrum for the candidate slope uses at most \(q_h\) non-old levels. Next reapply every polygon rotation, rationally compare the actual complex coordinates \(Z^{a+2k}\alpha/\beta\) by cross multiplication, and deduplicate points before counting their relevant masks. An omitted vertex can be taken to be vertex 0 by rotation, since h is strictly greater than nine.

The exact check finds the following maxima for noncentral off-circle points on a fixed nine-vertex subset, even before imposing any distances among the off-circle points:

| h | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Maximal number of profiles | 4 | 0 | 6 | 0 | 0 | 0 | 0 | 0 |

Even allowing the center gives at most seven additional points, fewer than eight.

## 3. Full regular nonagon

On the nonagon a noncentral P again lies on a reflection axis, and all axes are equivalent under rotation. A signed t on the representative axis gives five distinct levels \(1+t^2-t s_j\), with \(s_j=2\cos(2\pi j/9)\) for \(0\le j\le4\). There can be at most four new lengths; at least one of the five levels is old. This one necessary old level suffices: every t is a root of one of the twenty quadratics
\[
         t^2-s_jt+1-w=0,\qquad w\in D_9.
\]
The cases \(t=0,\pm1\) are not part of the off-circle noncentral list.

For each signed t define its orbit as the nine positions obtained by rotating that axis-location through the nonagon symmetries. The following two statements are certified by the companion check:
1. Any two distinct signed types require at least five distinct new lengths in the union of their levels to the anchors (budget four).
2. For each signed type, its levels to the anchors together with its four orbit chord lengths, whose squared values are \(t^2D_9\), require at least six distinct new lengths.

For completeness, the exact comparison procedure is as follows. Write \(c=2\cos(2\pi/9)\), the unique root in \((1,2)\) of \(c^3-3c+1=0\), using the triple-angle formula and monotonicity on that interval. The cubic is irreducible over \(\mathbb Q\) by the rational root test. Its integer polynomial quotient represents each projection and old square. A rational bracket for c is obtained by integer bisection on the polynomial; all further interval operations use outward-rounded integer endpoints scaled by \(10^{30}\), so roots obtained by the quadratic formula and all squared-distance levels are rigorously enclosed. The integer square-root bounds are computed by bisection. A length interval separated from all old intervals certifies that it is new. A set of pairwise separated such intervals certifies at least that many distinct new lengths, whether or not some of the other intervals are too close to compare. Sorting by the right endpoint and greedily selecting intervals that start strictly after the previous selection yields a certified disjoint collection.

Overlapping slope intervals are not merged on the basis of proximity. For different quadratics their subtraction forces a common root to have an explicitly computed quotient \(\alpha/\beta\) in \(\mathbb Q(c)\). The checker substitutes that expression into both quadratics, clears the denominator, and verifies the resulting two field equalities. It also excludes the other quadratic root by interval separation. Identical quadratics are identified by their exact coefficients and chosen root sign. The exceptional slopes \(0,\pm1\) are excluded only when they solve the exact quadratic and belong to the selected isolated branch. Every unresolved overlap or sign check causes failure.

There are 36 real root branches before exclusion; two quadratics have negative discriminant. Four branches are on-circle, and three more are duplicate signed types, leaving 29. All 406 pairs certify at least five new lengths; all 29 augmented orbit spectra certify at least six.

Thus all noncentral off-circle points would have to come from a single signed type. Five or more positions in its nine-point rotation orbit would realize all its chord lengths (again using \(2\cdot5>9\)), contradicting statement 2. At most four such points plus the center can occur, fewer than eight.

## 4. Scope and replay

The two companion verifiers are erdos132-n17-nine-cocircular-regular.js (h=10 through 17) and erdos132-n17-nine-cocircular-nonagon.js (h=9), with correspondingly named replay texts. Both use no external packages and run with Node.js 16 or later.

This excludes every regular-polygon case in the stated order range, hence every \(\ell=1\) case. The aperiodic case \((1,9)\), the three full order-three cosets \((3,3)\), and the order-five case \((5,2)\) remain to be addressed. No assertion is made here about nine circle points outside the regular-polygon case.
