# Nineteen points and nine distances: no seventeen cocircular sites in a counterexample

**Theorem.** Any nineteen-point planar set determining at most nine positive distances and containing seventeen cocircular points is, up to similarity, either the regular nineteen-gon or the regular eighteen-gon together with its center. Both configurations have several distances occurring at most nineteen times. Thus a nineteen-point, exactly-nine-distance Erdős–Pach counterexample has at most sixteen points on every circle. In particular, a proposed h=17 hull cannot be cocircular.

## 1. Reduction to three regular grids

Normalize the given circle to radius one, and identify its angles with the additive circle group R/Z. Write S for the seventeen angles. Each positive chord value gives at most two nonzero angular differences, so |S−S|≤19. Let H be the stabilizer of this difference set. It is finite: it acts freely by translations on a finite nonempty set. Kneser's addition theorem gives

    |S−S| ≥ 2|S+H|−|H| ≥ 34−|H|.

Therefore |H|≥15. The difference set is a union of H-cosets, contains H (because it contains zero), and has at most19 elements. Hence S−S=H. In particular S lies in one coset of H. Finite subgroups of R/Z are the regular grids; as S has17 elements, the grid order N is17,18,or19. This is a classical Kneser dependency, independent of all n18 results and of any diameter graph restriction.

## 2. Exact extension sieve

For each of these grids choose all17 vertices,17 of18,or17 of19, respectively. Up to dihedral symmetry there are1,1,9 omission patterns. Every selected base has the complete grid chord palette: eight distances for N=17, nine for N=18/19, as checked by the program.

Use circular coordinates (z,conjugate(z)), where the squared norm is their product. All polygon coordinates lie in Q(zeta_N). Given three noncollinear base anchors and three assigned old squared distances, subtracting their circle equations gives an invertible two-by-two linear system, so a prospective added point lies in this same field and has one uniquely determined coordinate pair.

When N=18/19 no new length is allowed. Three fixed base anchors therefore suffice, enumerating9^3 assignments. When N=17 at most one new length is allowed; among five fixed anchors either at least three distances are old, or at least three equal the single new distance. In the latter case the added point is the common circle center. In the former, enumerate all ten anchor triples and8^3 old assignments. This is exhaustive without assuming field membership before the anchor argument.

The standalone checker reduces these equations at the following primes, using the first primitive root of exact order N:

    N=17, p=1021; N=18, p=1009; N=19, p=1103.

It verifies primality, exact root order, separation of the old squared chord lengths and zero, every anchor determinant nonzero, and the selected17 sites' palette. Each solved residue candidate is checked against every selected base site, allowing one additional residue only for N=17. This is a necessary-condition overapproximation; accepting spurious modular candidates would be safe.

The resulting candidate residue sets are exactly:

* N=17: the center;
* N=18: the omitted vertex and the center;
* N=19: the two omitted vertices.

Existing base residues are excluded with the exact lifting justification below. The program handles all eleven omission orbits, not just one representative pair separation at N=19.

## 3. Collision-safe lifting

A residue equal to an existing or omitted polygon vertex has squared distances to the anchors in the old palette (or zero if it is an existing anchor). The old palette and zero are pairwise distinct after reduction. Thus a candidate obtained from an old-distance assignment and reducing to this vertex must have exactly its true three assigned distances. Uniqueness of the two subtracted linear equations identifies the actual point with that vertex. Distinct actual extra sites cannot collapse to one such residue.

The N=17 center has squared radius1, which is not an old chord value; the checker verifies the residue separation. It therefore cannot arise from an assigned-old triple. Every equal-new triple is a triple of distinct points on the given circle and has this same unique actual circumcenter. The center occurs only once.

For N=18 the squared radius1 IS an old chord value (the chord subtending60 degrees). The checker explicitly requires this membership, rather than excluding the center. If a candidate residue is the center, its assigned old radii must all equal1 by old-value injectivity; the unique linear solution is the true center. This also occurs only once. For N=19 the radius is not old and the center does not survive.

Thus the residue lists lift to the stated lists of actual points. They are not merely finite-field cardinality estimates.

## 4. Nineteen-site classification and multiplicities

For N=17, even adding the center gives only18 points. For N=18, reaching19 requires the one omitted polygon vertex and the center, giving R18 plus its center. For N=19, reaching19 requires both omitted polygon vertices, giving R19. Both full configurations use exactly nine distances.

In R19, every one of the nine chord lengths occurs19 times. In R18 plus its center, the diameter occurs9 times; each non-antipodal chord length initially occurs18 times, and the radius chord gains18 center incidences, making its count36. The other seven chord lengths still occur18 times. Hence both configurations have more than one rare distance and are not counterexamples.

For the narrower h=17 application, any omitted polygon vertex lies outside the convex hull of the selected17 vertices: a circle is strictly convex. Therefore it cannot be one of the two required nonextreme sites. At most the center can be nonextreme, giving an immediate contradiction even before using multiplicities.

## Replay

Run `python3 verify.py`; its three output lines are stored in `replay.out`. The program uses Python's exact integer modular arithmetic and no search cutoff. This proves the circle theorem only; noncircular h=17 hulls remain a separate rank-search problem. No h17 rank enumeration, unique-diameter premise, degree bound, or n18 population theorem is imported.
