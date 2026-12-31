# Verification

**Scope:** Two convex six-polytopes, 12 vertices, strict interior origins, common graph complement exactly four disjoint two-edge stars, eight genuine discrepancies, rank8; unpointed nonisometry. New compression of explicit d7 n12 predecessor. No minimal dimension assertion.

**Independent checks:** Two nonauthor reviews reconstructed the rational rank and positive dependence argument and independently checked exact determinant enumeration, all facets/vertices/edges, missing list, and nonisometry. One separate rational Gaussian determinant replay and one cofactor checker reproduced the results. The alternative cofactor implementation checked 12,936 signed 6x6 minors, 1,616 candidate forms and 19,392 offsets, with the same 31/36 facets and exact graph. Run node checker-independent.js. No floating-point tolerance.

**Author raw exact checker:** V8 actual PASS, normal (59011960093194020,−19216236310935573,−99883855895570780); 8476 Bareiss determinant sign checks, 31 distinct P facets and 36 Q facets, every one of 12 singleton labels extreme, identical complement exactly pairs (0,4),(0,8),(1,5),(1,9),(2,6),(2,10),(3,7),(3,11); eight metric discrepancies; 384 graph permutations, 1 measured edge preserving, 0 full distance preserving. Rank six and strict positive kernels asserted. Run node checker.js. The checker uses the fixed rational certificate; the discovery search is not required.

**Prior:** Winter 2302.14194; Stepho 2612.12886v1; prior exact all-k family (k4 d7) is credited: https://github.com/blakestone-x/math/tree/22eae37eabfa1e08117c836aeda9b76c86b41b29/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/All-K-Disjoint-Star-Cyclic-Counterexamples. No proof-assistant formalization or external-review claim.


Coordinator replay of both exact Node certificates matched all counts (31 and 36 facets, 8 differing spokes, 384/1/0 automorphisms, and independent cofactor facet signs).
