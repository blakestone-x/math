# Regular octagon cores in planar eight-distance sets

**Theorem (computer-assisted).** If a finite planar set has at most eight distinct positive distances, contains a regular octagon, and has at least 13 points, it is a subset of the concentric regular 16-gon whose alternating vertices form that octagon. The center cannot belong. In particular the maximum is 16 (attained by the regular 16-gon), and no 17-point Erdős–Pach #132 counterexample contains a regular octagon. This is a restriction on one eight-concyclic branch, not a classification of all eight-concyclic sets.

## 1. Normalization and the off-axis case

Put the regular octagon on the unit circle, with vertices at directions jπ/4, j=0,…,7. Its four old squared lengths are D={2−s,2,2+s,4}, where s=√2. Work in K=ℚ(a), a=2cos(π/8), a root of X⁴−4X²+2 (the real cyclotomic degree is four). Then s=a²−2 and b=(s−1)a=2cos(3π/8). The coordinates of all octagon vertices lie in K.

If a point is not on an octagon reflection axis, it is equidistant from no pair of octagon vertices: the perpendicular bisector of any pair is such an axis. Consequently all eight distances to the octagon are distinct, and four of them must belong to D (there are only four available new lengths). Choose three vertices v₀,v₁,v₂ with old distances A,B,C to q, in that order. Taking differences of squared radii yields the two linear equations

    2(v₁−v₀)·q = A−B,     2(v₂−v₀)·q = A−C.

Their determinant is nonzero since no three circle vertices are collinear. The checker enumerates 56·24=1,344 equations in K, checks the first radius equation to enforce the quadratic norm, and checks all eight resulting radii. No off-axis point survives; in fact no nonvertex noncentral point survives the palette test with three distinct old radii assigned to three anchors.

## 2. Anchored and unanchored axis points

A signed radius r≠0 suffices along either standard axis. The projection values 2cos(θ) for a vertex axis are 2,s,0,−s,−2; the edge-axis values are a,b,−b,−a. At projection c the squared radius is 1+r²−rc. Call an axis point anchored if any of its eight squared radii belongs to D. A vertex-axis point has five distinct projected radii, so every such point is anchored. An unanchored noncentral point is necessarily on an edge axis and needs all four new lengths. The average of its four squared radii is 1+r², so every coexisting unanchored point has the same |r|. Points at that absolute radius occupy an orbit of eight positions, under the rotations of the core. Signed r and −r give the same orbit on a fixed axis type.

For an anchored point, its signed radius is a root of r²−cr+1−d for one of its projection levels c and some d∈D. Factor all these quadratics over K. Excluding vertex duplicates r=±1 leaves 21 distinct irreducible factors for the vertex axis and 16 for the edge axis. For a factor g, compute the new squared radii as residue classes in K[r]/(g). A degree-one element y∈K has minimal polynomial X−y; otherwise the residue is y=y₀+y₁r with y₁≠0 and its monic minimal polynomial is y₁^deg(g)·g((X−y₀)/y₁). The field representation is faithful at each physical root. This verifies every candidate needs three or four new squared radii.

### At most one anchored orbit

When comparing two radius factors, form the **multiset** of minimal polynomials over K of the new squared radii. If p appears with multiplicities i and j in the respective multisets, at least max(i,j) new values of that polynomial are required collectively. Different minimal polynomials cannot coincide. Consequently the sum of these maxima cannot exceed four for a compatible pair.

First consider two distinct roots of the same irreducible factor. If it is an even quadratic they are opposite and give the same orbit. If it is a non-even quadratic, the checker verifies that the three or four new values have pairwise distinct quadratic minimal polynomials, and each is a nonconstant linear residue in r. Thus the two roots cannot share any new squared values (each corresponding linear residue separates the roots), and these different radii cannot coexist. This also handles reflected factors g(−r), after replacing the signed direction of one point by its opposite, which does not change its orbit.

For all other pairs of factors the multiset bound leaves only the two edge-axis factor types

    gA = r² − ar + a² − 3,
    gB = r² − br + 1 − a²

up to sign. They split in K(v), v²=3, with roots (a±bv)/2 and (b±av)/2 respectively. The checker verifies irreducibility of v²−3 over K and both root formulas. Exact arithmetic in this common field shows every pair of choices from the respective factors already uses nine squared lengths to the anchors together with D. Hence at most one anchored orbit occurs.

### Anchored and unanchored cannot coexist

An unanchored point would need every one of the four new squared lengths. In particular its palette must contain all the three or four squared new radii required by a coexisting anchored point. For any fixed anchored factor take its first two distinct new radii y₁,y₂, and make each of the twelve assignments to two distinct edge projections c₁,c₂. This gives the unanchored radius ρ=(y₁−y₂)/(c₂−c₁) as an element of the anchored field. If ρ≠0, check the intercept and all the anchored new values against 1+ρ²−cρ for c∈{a,b,−b,−a}. In all 444 assignments, either a required new match fails or at least one edge value is old, which contradicts being unanchored.

## 3. One orbit, optionally with the center

For a fixed orbit radius r, distances between two orbit points whose positions differ by step j modulo eight are r² times the j-th octagon squared chord, with j folded into 1,…,4. If the center is present add the lengths 1 and r² (squared) to the palette. The checker tests all subsets of the eight orbit positions by recording their step classes. For every anchored factor the total of orbit points plus the optional center is at most four, so a set of size at least 13 cannot use an anchored orbit.

An unanchored orbit with only one point cannot reach size 13 either. With at least two points, a scaled old chord r²d must be used. This value is either one of the original four old squares f or one of the four unanchored radii. Hence r is a root of

    r²d−f = 0,   or   (d−1)r²+cr−1 = 0,

for d,f∈D and c an edge projection. The verifier checks the 42 distinct monic irreducible factors of these finitely many quadratics over K. Four factors fail the unanchored palette test. Of the rest, the only way that the orbit plus the optional center can supply five or more points is r=±1 with the center absent. That is exactly the complementary octagon on the unit circle, whose union with the anchors is the regular 16-gon. Conversely any such subset has at most eight distances because the whole regular 16-gon does.

## Exact reproduction

With SymPy 1.14, run:

    python verify_octagon_core.py

Expected reports: 1,344 off-axis linear trials, 37 anchored radial factors, 444 mixed-orbit trials, 42 unanchored radial factors, and “Regular-octagon core classification verified.” All equalities are polynomial reductions over the specified number fields; no approximations are used.
