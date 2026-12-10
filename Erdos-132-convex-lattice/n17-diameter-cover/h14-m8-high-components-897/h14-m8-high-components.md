# Eight diameter edges on fourteen strict hull vertices: at most four nontrivial components

In the 17-point Erdős–Pach #132 counterexample model with fourteen strict extreme vertices and exactly eight diameter pairs, the diameter graph is a forest with at most four nontrivial components. Here a component is nontrivial if it contains at least one diameter edge. This eliminates the five- and six-component slices and the cyclic slice, not the one- through four-component cases or the full problem.

## Exact hull sieve

Use the established eight-distance reduction; in a putative counterexample each distance below the diameter occurs on at least 18 pairs, since the diameter is already a rare distance. Write the diameter as 1, and the next two distances as d and t. The input lemmas for any fixed eight-distance set are the [fourteen-hull multiear and convex cap tests](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/h14-nine-multiear.md) and the [strict crossed-sum, trapezoid-product and Ptolemy tests](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md). Their numerical nine-edge conclusions are **not** used: the verifier regenerates every diameter graph at exactly eight edges. No nine-point-core theorem is invoked.

Label the fourteen extreme points cyclically. The longest-side cap descent permits steps 5,6,7 for a diameter; a step-5 diameter forces both extensions of its complementary cap at span eight to be diameters. Select the step-5 labels, impose their extensions, then complete to eight edges by stepping through all compatible remaining chords. Distinct disjoint diameters must cross. Divide by the 28-element dihedral action. This gives 103,782 labeled graphs, including 14 cyclic ones forming one orbit. Forests have 3,783 orbits, of respective sizes in the component census 226, 1,203, 1,556, 691, 100, 7 for component counts 1 through 6. With eight forest edges and 14 available sites, at most six nontrivial components are possible.

For each of the 100+7 high-component orbits and the cyclic orbit, check compatible second-distance neighborhoods of a nonextreme point by the deleted-ear sign and nonincident-diameter wedge tests; the maximum is at most two in each inspected orbit. A d-edge between two nonextreme sites is impossible: the radius-d disk about either contains the whole hull and a nonextreme site cannot lie on its boundary. For forests in these two slices, two diameters form an induced matching (checked orbit by orbit); hence d≥1/√2 by summing the four squared connector lengths of two diameters. Two different nonextremes cannot share a double: the intersections of two radius-d circles whose centers are at distance at most 1 lie at separation at least 1, impossible between two nonextremes. [The multiear proof](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/h14-nine-multiear.md) gives the common-center extremal-neighbor test for a double. Thus if there are q possible doubles there are at most 3+min(3,q) non-hull d edges (or use the unrefined three-site degree bound without an induced matching). The verifier enumerates all remaining complete d marks on the hull up to the conservative conflict, implication, and count tests. No cyclic d marking survives.

On each surviving d marking, impose the strict diagonal sum inequalities of every convex four-subset, using all open chambers on the top four ranks (perturb to select a chamber while preserving the finitely many required strict inequalities). No perturbation is imposed on the true equal products. Apply the shared-product identity for equal diagonals and legs, and the Ptolemy comparisons, using actual ranks as in the linked proof. First propagate with all other ranks ≤6, then enumerate the complete choices of t edges with nonchosen chords ≤5, using cap descent, incompatible pairs, and the chamber/product tests. The exact sieve is necessary, not sufficient:

| Nontrivial components | Forest orbits | Candidate d markings | With any d chamber | Complete surviving (1,d,t) markings |
|---|---:|---:|---:|---:|
|5|100|935|48|0|
|6|7|20|16|1|

## Why the last marking cannot occur

Let A_i=i and B_i=i+7 for 0≤i≤6. The checker tests directly that every A_i B_i is a unit chord, both crossed connectors between consecutive pairs have length d and both crossed connectors between second-neighbor pairs have length t. The two bank endpoint distances are |A_0 A_6|=1 and |B_0 B_6|=d.

Write v_i=A_i−B_i (a unit vector) and c_i=(A_i+B_i)/2. In counterclockwise hull order the oriented chords have det(v_i,v_j)>0 for i<j: the segments cross in their interiors and the endpoint A_j lies to the right of the oriented line A_i B_i. Equivalently their arguments can be lifted in strictly increasing order on an arc of length <π (reflect the plane if necessary). In particular each successive triple of v_i is noncollinear, being three distinct points on the unit circle.

Whenever the two crossed connectors are equal, expansion of their squared lengths gives (c_i−c_j)·(v_i+v_j)=0, whence c_i−c_j is proportional to v_i−v_j. For three consecutive indices all three comparisons hold. Since the two successive differences of v are independent, summing the three identities around the triangle shows that all three proportionality factors agree. Overlapping consecutive triples propagate that factor, so c_i=C+s v_i for a single point C and real s. Thus A_i=C+(s+1/2)v_i and B_i=C+(s−1/2)v_i. The product of the two scalar coefficients is negative: for u=s+1/2 and w=s−1/2, the adjacent squared connector is 1+2uw(1−cos θ_i)<1, where θ_i is the successive angular gap. Put R=u>0 and r=−w>0, so R+r=1. The common adjacent connector d forces a common successive angle θ in (0,π), and 6θ<π.

Set x=θ/2. The endpoint-bank distances have ratio r/R=d; in particular r<R. Also d²=1−4Rr sin²x≥cos²x since 4Rr≤1. For 1≤j<6,
   
   r sin(jx) < R sin(jx) < r sin((j+1)x).

Indeed cos x sin((j+1)x)−sin(jx)=sin x cos((j+1)x)>0 and d≥cos x. The final first inequality also holds at j=6. Consequently all twelve lengths 2R sin(jx), 2r sin(jx), 1≤j≤6, are distinct. Each is realized by a within-bank chord; only eight distances are permitted. This rules out the sole remaining marking using just the fourteen hull vertices.

## Replay

Run `node verify-h14-m8-high-components.cjs`. It enumerates the cyclic orbit as well and prints the sole surviving high-component marking explicitly. The final argument is exact and analytic; there are no floating-point geometry tests.
