# At most six second-distance neighbors at each diameter endpoint

**Theorem.** Suppose that eighteen planar points determine exactly nine distances and that at most one distance occurs on at most eighteen pairs. Then each endpoint of the diameter has at most six neighbors at the second-largest distance d. Consequently at least seven of the nineteen second-distance pairs avoid both diameter endpoints.

The [degree-seven theorem](../n18-nine-degree7-1004/theorem.md) proves uniqueness of the diameter AB, the exact nondiameter multiplicity nineteen, and endpoint d-degree at most seven. If A has exactly seven d-neighbors, normalize d=1. As in that proof, the seven sites are on A's unit circle, in one arc of width at most sixty degrees. The chord function is injective in angle difference over this arc, so the angular set has at most eight positive differences.

## Finite classification of angular sets

Translate the least angular coordinate to zero and scale the least positive coordinate to one. The six positive coordinates are already differences; at most two positive differences are not themselves sites. If a site x has x−1 absent from the set, then x−1 must be one of those two exceptions (unless x=0). Thus the sites break into at most three maximal consecutive unit-step chains, with starts 0 and, if present, 1<B<C. The first chain has length p+1 with p≥1; the other lengths r,s satisfy p+r+s=6. In the two-chain case there is just one unknown start B.

For fixed chain sizes, each signed pair difference is an integral affine form in the starts. The count of distinct positive differences can drop only where a form becomes zero or two forms agree up to sign. The exact rational checker `seven.py` enumerates these lines in (B,C), restricts the forms to each line, and then checks every pairwise intersection. In one dimension it checks all corresponding equality points in B. At a generic point in a plane or line cell the number of absolute values equals the number of distinct nonzero affine forms up to sign, so the checker need not choose a representative point in each subdivided cell. A line on which two sites agree, the chain-start ordering has no solution, or a declared chain start has an identically present predecessor is invalid. Genuine maximal chains survive these tests; collisions and exceptional equalities away from the generic stratum are checked at intersections.

The only generic profile is the seven-site progression. Including the isolated points, scaling them to primitive integer coordinates and identifying reflection, the classification gives precisely the 22 patterns in `classification.out`: one has six differences, four have seven, and seventeen have eight. The first rank is fixed at one before applying the equality arrangement; the normalization and reflection afterward do not restrict the original angular scale.

## Fixed grids and the remaining exceptional boundary shape

For the seventeen eight-difference patterns, every nondiameter rank is an anchor chord, so the span is exactly sixty degrees. For any of the other five patterns, if the unit radius is also an anchor chord, the same span condition holds. These produce fixed grid orders 36, 42, 48, 54, 60. In all cases the entire circle anchor palette is known, and at most b=8−(number of chord lengths) additional nondiameter values can occur.

Among the first 2b+3 anchors, either three distances from B are old, or at least three are equal to one new value. In the latter case B would be the circle center A. In the former, subtract the three squared-distance equations to solve for B in cyclotomic circular coordinates (ζ^k,ζ^(−k)); squared distances are products of coordinate differences. Use the prime specializations in `grids.py`. The primitive order, nonzero determinants, and injectivity of all full-grid squared chords and zero are tested. Requiring at most b new residues is only a necessary condition, so it retains every actual solution. If the residue is a unit-grid vertex or the center, its three actual distances are recovered uniquely by the injective chord reduction (the center-to-anchor distance one is old), and the actual B must be that vertex or center. These options violate |AB|>1.

In 21 of these 22 grids, there are no other residues. In the order-36 seven-site progression exactly two mirror residues for B survive. At each, augmenting the six old chords with squared B-to-anchor distances determines eight distinct *reduced* nondiameter values. If a counterexample realized that B, those eight classes would exhaust its actual nondiameter palette: an extra actual value sharing a residue would exceed the allowed total. For an additional site, enumerate all 512 assignments of these eight values to three fixed anchors, solve the reduced linear system, and require the reduced distances to all seven anchors, A and B to belong to that palette. There is no solution for either B residue. No lift of a non-grid B or guessed unknown length is required.

## Strict spans with seven differences

Let the angular scale be θ, let u=cos θ, and use Chebyshev polynomials T_j, U_j of the first and second kinds. The anchor coordinates at integer index k are (T_k(u), sin θ U_(k−1)(u)). A seven-difference shape with span strictly below sixty degrees has palette consisting of its seven distinct anchor chords plus the radius. Its maximum index M is at least seven, and 0<θ<π/(3M), so u>247/250. Each of the four shapes has three consecutive positions. For the triple around its middle anchor, use the same rational squared-distance equation and allowed-value polynomial gcd as in the preceding degree-seven theorem. The independent standard-library implementation `strict7.py` exhausts 512 assignments for each shape, with exact Sturm counts. One shape has no surviving parameter. For each of the other three, every root remaining in the interval satisfies T_8(u)=1/2, forcing θ=π/24 by strict monotonicity of cosine on the allowed angle range. The added order-48 checks in `grids.py`, now with seven chords plus the unit radius, exclude all three.

## Strict span of the six-difference progression

Here the anchors have indices 0 through 6 and θ<π/18, hence u>123/125. Their six chords plus the radius give seven old squared values, with at most one unknown nondiameter value. Among the first five anchors, at least three distances from B are old or at least three are equal to the unknown. As above the latter forces B=A. For each of the ten possible old triples, assign one of the seven old values to each anchor.

Write B=(x,y), put z=y sin θ, and denote the anchors by (T_k(u), sin θ S_k(u)), where S_k=U_(k−1) with S_0=0. Subtract the three old squared-distance equations. The resulting two-by-two linear system for x,z has nonzero determinant (three distinct points on the circle, and sin θ is nonzero). Cramer's rule gives x=X/F, z=Z/F with rational-polynomial numerators and denominator. If the first selected anchor i has assigned square a, the squared norm of B is P/F with

    P=(a−1)F+2(X T_i+Z S_i).

Equating this to x²+z²/(1−u²) gives the initial polynomial condition

    X²(1−u²)+Z²−PF(1−u²)=0.

For every unassigned anchor j the distance numerator is

    V_j=aF+2X(T_i−T_j)+2Z(S_i−S_j).

For each of the four possible representatives j* of an unknown distance (and separately the case of no unknown), require every other V_j to equal either F times an old square or V_(j*). Taking gcds with the corresponding products imposes exactly these necessary root conditions. Strip common factors coming from u=1, the nonzero denominator, the forbidden boundary sixth chord equal to one, or P=0 or P=F, since |AB|>1. An identically zero initial polynomial is accepted as an exclusion only when the norm is identically zero or one.

The exact rational checker `strict-ap7-verified.py` uses SymPy 1.14 (polynomial arithmetic and real root counts, no floating point). Out of 3,430 old triples, 80 identities force norm zero or one, one initial polynomial is constant, and 3,349 nonconstant cases exhaust the unknown-value branches. No root remains in [123/125,1]. The rational lower bound follows from cos(π/18)>1−(22/(7·18))²/2>123/125. This excludes the last seven-neighbor type.

## Replay

Run `python3 verify.py` with Python 3 and SymPy 1.14. The classification, modular-grid checks, and strict seven-difference checks also run independently with the Python standard library. The result excludes degree seven at either endpoint in the nine-distance case; it is not a claim about the full eighteen-point problem.

## Corollary: all nine-distance hull sizes below ten are impossible

Every inactive–inactive d-pair joins strict hull sites: a nonextreme site lies strictly inside the radius-d disk about an inactive site. Every such pair crosses AB in its interior, as in the [crossing lemma](../n18-nine-strict-lens-1001/theorem.md). Further, any two disjoint inactive–inactive d-pairs cross one another. Otherwise the sum of the diagonals of their strict convex quadrilateral would be greater than 2d, while both diagonals join inactive sites and are at most d.

In the h-vertex hull, list the p sites strictly between A and B on the first arc in cyclic order, then the q sites on the other arc in the same cyclic order, so p+q=h−2. Regard an inactive d-pair as an entry in this p by q grid. For any two nonempty rows i<j, the last neighbor column in row i is at most the first neighbor column in row j: an inversion would give two disjoint noncrossing chords. The number of marked columns in each row is at most the length of its minimal column interval. These intervals have disjoint interiors, and their total lengths are at most q−1 plus the number of nonempty rows, which is at most p. Hence there are at most h−3 inactive d-pairs (if either arc is empty there are none).

The theorem forces at least seven such pairs, so h≥10. By the previously verified nine-distance exclusions at all h≥11, the only nine-distance hull size still possible at eighteen points is **exactly ten**. The eight-distance branch is unaffected by this corollary.
