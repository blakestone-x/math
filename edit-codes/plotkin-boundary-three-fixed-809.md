# No reversing symmetry fixing precisely three words at (12,10)

Use the fixed-half and exchange-orbit graph definitions in the [five-fixed proof](plotkin-boundary-five-fixed-807.md). A three-fixed code must consist of three mutually compatible fixed words and three two-element orbits. Enumerate the fixed triples in increasing order with the same commutant restriction on the smallest fixed half. For each triple compute the intersection of its three sets of compatible two-element orbits.

On each resulting orbit list form the graph in which two orbits are joined iff both cross Hamming distances and both cross edit distances are exactly ten. Test for a triangle by adding the edges in increasing index order and intersecting the two earlier neighbor lists on each new edge. A triangle exists iff the triple of orbits can be added to the fixed words. All three symbol-involution types finish without any triangle.

| Type | Fixed triples with ≥3 compatible orbits | Candidate orbit pairs (with multiplicity) | Passing both Hamming checks | Passing both edit checks | Triangles |
|---|---:|---:|---:|---:|---:|
| Identity | 5,289,694 | 25,042,425,577 | 209,567,942 | 3,403,508 | 0 |
| One transposition | 9,480,708 | 26,015,999,600 | 172,439,192 | 2,911,880 | 0 |
| Two transpositions | 4,936,929 | 5,830,867,831 | 26,643,689 | 549,769 | 0 |

Here every edit check follows the Hamming checks. Counts are for the indicated enumeration with multiplicity, not for all isomorphism classes. Build `folded-three.cpp` with `g++ -O3 -std=c++17`; run separately with arguments 0, 1, 2. The field ending `geodesic` in stdout counts the individual orbit edges, not complete codes. A triangle would print WIN and stop immediately.

[Checker](folded-three.cpp) · [Replay](folded-three-809.out).
