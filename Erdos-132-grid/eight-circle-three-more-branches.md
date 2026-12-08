# Three further eight-concyclic branches for eight-distance sets

This follows the [nine-concyclic theorem](nine-concyclic.md) and the [eight-anchor regular single-coset classification](eight-periodic-single-coset.md). Consider a hypothetical finite planar set S of at least 17 points and at most eight positive distances. Choose eight points on a single circle as anchors and normalize it to the unit circle. Unless S is the regular 17-gon, the nine-concyclic theorem says the anchor circle contains exactly those eight points. We may therefore exclude additional unit-norm points on that circle. The center itself, of norm zero, remains an option.

The three branches excluded here are as follows:

1. The eight anchors form the union of two complete regular squares on the common circle.
2. The eight anchors are regular 16-gon vertices and realize exactly seven of its eight chord values (any one missing value).
3. The eight angular coordinates are an eight-term arithmetic progression in ℝ/ℤ with step of order at least 15, including infinite order.

In particular, for A the angular set and H=Stab(A−A), this excludes the two-square case |H|=4 with two occupied cosets and, by the critical difference-set consequence of Lev's Theorem 2 proved in the nine-concyclic manuscript, the aperiodic case |A−A|=15. The latter is either the eight-term AP, or eight antipode-free vertices of a regular 16-gon with all non-diametral chords present. The regular16 seven-chord result also covers the antipodal quotient case where A is four full H-cosets with |H|=2 and its quotient is the non-AP elementary type IV: the quotient is antipode-free in its regular8, so the inverse image is in the regular16 and the absent chord corresponds to step four.

## 1. Two rotated squares

Write u=exp(iπ/4), w=u²=i, z=exp(iθ/2) with 0<θ<π/4, and the anchors as w^j and z²w^j for j=0,1,2,3. The endpoints are a single square or a regular octagon; the latter was settled already. The generic old squared lengths are 2,4 and the four cross squares 2−w^j z²−w^(−j)z^(-2), all distinct on the open interval. Indeed the latter are 2±2cos θ and 2±2sin θ; neither equality between them nor collision with 2 or 4 is possible in the open interval.

### Projection to finitely many parameters

For a point off all pair bisectors, the eight radii to the anchors are distinct and six are old. The core consists of four antipodal pairs, so at least two pairs have both squared radii old. Each pair has the same sum 2(1+|q|²). Test each unordered partition of four distinct old values into two pairs for equality of sums. Multiply all old values by z², and work in ℚ(u)[z], u⁴+1=0. The sole identically equal pairing has unscaled sum 4 and forces |q|=1, a point on the original circle already excluded in this branch. The nonzero pair-sum equations produce 32 distinct irreducible nonconstant factors after removing powers of z.

If q lies on a pair bisector, rotational symmetry by i, signed reversal of the bisector direction, and the symmetry p↦z²·conjugate(p) put the direction in one of the four types (l,k)=(0,0),(1,0),(0,1),(1,1), with direction u^l z^k. The first two are the vertex and edge axes within a square; the second two are the even and odd bisector types of a cross pair. At an anchor w^j z^(2a) with a=0,1 the scaled projection is

    u^(2j−l) z^(2+2a−k) + u^(l−2j) z^(2−2a+k).

The distinct level counts, respectively, are 7,6,4,4. To see that these formal counts are physical on the whole open interval, compare projected cosines: for the vertex axis the first square has 0 twice and ±2 once, with four distinct other levels; for the edge axis the first square has ±√2 twice each and no levels from the other square coincide with those; the cross axis exchanges the two complete squares in reflection and leaves their four levels distinct. In each case any further collision imposes an endpoint angle.

At most two levels can bear new squared radii, since for nonzero signed radius different projections yield different squared radii. Choose two old levels among the first four (there must be at least two), with scaled projection and old square assignments (c₀,d₀),(c₁,d₁). Then P=d₀−d₁, Q=c₁−c₀ is nonzero at every physical parameter, and the signed radius is r=P/Q. For every scaled assignment c↦d, the exact squared radius equation is

    z²(Q²+P²)−PQc−dQ² = 0.

Impose the first (intercept) equation; the second is then automatically equivalent. Among the remaining levels allow at most two misses from the old palette, using polynomial root sets for zero, one or two permitted misses. To require a match on a level, intersect with the union of the six residual root sets by gcd and least common multiple. To allow an additional miss, take the union with the previous one-fewer-miss state. The zero polynomial represents every parameter; the constant 1 represents none. Exactly six final zero profiles occur, all with r=±1 on a within-square vertex axis, hence circle points. The nonconstant factors in the other profiles give 126 distinct irreducibles over ℚ(u).

Take field norms via polynomial resultants with u⁴+1 for the full set of axis and off-axis factors. The norms have 65 distinct rational irreducible factors. Any nonreal unit root requires an even-degree reciprocal factor: conjugation maps it to its inverse and irreducibility fixes its monic reciprocal; an odd-degree reciprocal polynomial would have a linear factor. For such a factor, divide by its middle power, express it in s=z+z⁻¹, and use exact Sturm counts in the larger interval [46/25,2], since the real physical trace lies between 2cos(π/8)>46/25 and 2. There are 26 retained rational norm factors and 59 associated irreducible factors over ℚ(u), including four factors of z¹⁶−1 that cannot correspond to the open physical angle.

### Geometry in the remaining 55 field fibers

For each surviving irreducible factor g, work in the field ℚ(u)[z]/(g). Every physical embedding is faithful, so this permits exact comparison; any nonphysical embedding retained by the norm only weakens the exclusion. A point is represented by its complex coordinate and its conjugate, calculated separately using the physical inverse of z for conjugation. The squared distance between tuples (p,p̄) and (q,q̄) is (p−q)(p̄−q̄). For axial rows reduce P/Q in the field (skip any zero denominator, which is impossible physically), generate its rotations by i and both square-exchange choices, and test all anchor radii. For off-axis rows choose two distinct antipodal pairs with four distinct old radii of equal pair-sums. Their difference equations

    (d₋−d₊)/2 = p q̄ + p̄ q

for the two directions p determine q and q̄ linearly. Verify 1+q q̄ equals the common half-sum, then test all anchor radii. In both cases discard all unit-norm positions and those requiring more than two new squared values. Count the center if allowed by the core palette.

Finally, among these potential additions use exact subset search. A subset must use at most two new squared values across its edges to the core **and between its own elements**. The search extends a subset one point at a time, rejects a zero distance between two candidate points, and prunes palettes whose size already exceeds two. It checks all 55 nonendpoint fibers; the maximum upper bound is six additions, including the center. Thus when there is no ninth circle point this branch has at most fourteen points, and when there is one the nine-concyclic theorem rules out a set S of size at least seventeen, since a regular 17-gon cannot contain an antipodal pair.

## 2. A regular 16-gon with one missing chord

The same off-axis linear solve and axis old-hit test as in the regular single-coset manuscript apply. Here the seven old squared values consist of the regular 16-gon squared chords with one specified value omitted, allowing only one new squared length. A point off all polygon reflection axes has eight distinct core radii, so seven are old. For each of the eight possibilities for the missing chord, the exact linear solve over the m=16 real cyclotomic field enumerates 4,410 old radius assignments to a three-vertex reference triangle, enforcing the first intercept and counting old matches on the full polygon. There are no off-axis candidates with seven or more old matches. On an axis there must be at least 8−2=6 old hits, so two old projected levels determine the signed radius. The 1,512 vertex-axis and 1,176 edge-axis assignments for each missing chord leave only existing polygon vertices. All of S is therefore in the regular 16-gon or its center. The size-17 possibility would require both the full polygon (which has eight lengths) and the center, which adds length one because 6 does not divide 16. So size 17 is impossible.

## 3. Eight-term angular arithmetic progressions

Write the anchors as z^(2j), j=0,…,7, and t=z², where ord(t)≥15. All seven old squares 2−z^(2j)−z^(−2j), 1≤j≤7, are distinct. There is room for only one new value. If a noncentral point lies on an anchor pair bisector, use a direction z^k with 1≤k≤13. Reversing the anchor progression reduces to 1≤k≤7. Projected levels are represented by absolute exponents |2j−k|, with no further coincidences: such a collision forces ord(t) to divide a positive integer at most 13. At most one distinct projection level is new. Choose two of the first three projected levels as old, solve for P/Q, and apply the squared-radius polynomial test (scaling projections and distances by z¹⁴) with zero or one remaining miss. Exclude r²=1; there are three identically surviving axial profiles and each is of this discarded kind.

For a point off all anchor bisectors the eight core radii are distinct, with seven old. Among seven of eight indices there is a run of at least four consecutive indices (one omission splits the seven into at most two runs). Rotate to start its first four consecutive old constraints at indices 0,1,2,3, while remembering that the original eight indices are −a,…,7−a for some 0≤a≤4. Subtract the anchor-0 squared radius equation from those at indices 1 and 2 to determine q=P/Q and q̄=R/Q. These rational functions in z are over ℚ and use powers of z to clear all exponents (as below); Q is nonzero at any physical parameter because three distinct unit-circle vertices are noncollinear. If d_j now denotes the scaled old square and Z=z¹⁴, the two equations in unscaled q,q̄ use coefficients A_i=z^(14−2i)−Z and B_i=z^(14+2i)−Z for i=1,2, with right side d₀−d_i. The intercept equation is

    Z(Q²+PR−(P+R)Q)−d₀Q² = 0.

For offset n, its scaled squared radius numerator is Z(Q²+PR)−Q(P z^(14−2n)+R z^(14+2n)). Require the fourth old constraint at n=3, then require all but at most one of the other offsets in the selected window to be old. Exclude the squared unit-norm condition PR=Q², since that would give a ninth circle point. All these tests use exact polynomial gcds and least common multiples with the same zero/one-miss rule.

Exactly three nonzero factors remain; the only physical factor at ord(t)≥15 is Φ₃₆(z). It is attached to just one profile, axial with k=7. The symmetry reversing the progression fixes that line and its signed direction. Thus at any fixed physical angle there is at most one noncentral off-circle radius, and there can also be a center. There are at most ten total with exactly eight on the circle. The other possibility of a ninth circle point already reduces to the regular 17-gon, so the AP cannot occur in a #132 counterexample.

## Exact replay

Each checker is standalone and uses SymPy 1.14, with no approximate arithmetic or input data:

    python verify_eight_rotated_squares.py
    python verify_eight_regular16_missing_chord.py
    python verify_eight_angular_ap.py

The rotated-square output reports 65 norm factors, 59 field fibers and a six-addition cap; the regular16 output verifies all eight missing lengths; the AP output reports three factors and the single order-36 midpoint-axis possibility.
