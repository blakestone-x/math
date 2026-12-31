# Verification

Two independent nonauthor reviews passed the complete analytical scope. External expert review and formal Lean verification remain pending.

## Independent checks

- Cold reviewer independently verified supporting planes, strict sphere coefficients, exhaustive facet matching, ear multiplicities, rational perturbation and the exact source statement. Independent Laplace BigInt raw `independent-base-checker.js` checked all 70 source four-point orientation determinants and 56 distinct five-point sphere determinants. Recovered all 12 boundary facets, all 15 Delaunay tetrahedra, their boundary-opposite vertex labels, two ears and the special vertex. No independent execution of author's entire d=3..9 suite claimed by this reviewer.
- Prior-recovery reviewer independently verified the full same analytical scope and independently computed base and first suspension by Laplace expansion, no import of author's Bareiss code. At d=3: 56 candidate facets,70 candidate tetrahedra, 280 orientation-weighted sphere tests (56 distinct five-tuples), 12 facets,15 cells. At d=4: 18 facets,24 cells,21 affinely dependent noncell candidate tuples,420 orientation-weighted sphere tests without ties, 3 ears. Overlapping tests are not added to a unique total.

## Author exact replay

`checker.js` uses exact BigInt Bareiss elimination and recomputes by geometry (not by ear-count recurrence). Actual V8 terminal success; transcript `checker-output.jsonl`. Run `node checker.js`.

| Dimension | Vertices | Boundary facets | Delaunay top cells | Empty ridges |
|---:|---:|---:|---:|---:|
|3|8|12|15|2|
|4|9|18|24|3|
|5|10|24|33|4|
|6|11|30|42|5|
|7|12|36|51|6|
|8|13|42|60|7|
|9|14|48|69|8|

11,137 orientation evaluations, 2,968 sphere evaluations and 56 full source five-point determinant tests. No zero sphere-test determinant for a tested nondegenerate simplex; unperturbed split fixtures include affinely dependent noncell tuples (21,70,155,285,470,721 for d=4..9), deliberately not counted as simplices. This finite geometry replay is not the proof of arbitrary d or the final generic perturbation; those are analytical.

## Prior and scope

- Schatteman (1990), DOI 10.1007/BF00181686, exact asserted separate lower bounds as recorded in Claim 1.1 of Akopyan–Glazyrin–Musin–Tarasov, arXiv:0906.3823v4, whose Theorems 7.1–7.2 provide lower bounds two each and d+1 combined.
- Musin, arXiv:2612.44925v1, Theorem 1.1 and §3.6, prior dimension-three counterexample and exact coordinates; Lemma 3.4 prior boundary pair count.
- Joswig–Lutz (2005), DOI 10.1016/j.jcta.2004.09.009; De Loera–Rambau–Santos (2010), Chapter 4, prior one-point suspension and regular subdivision correspondence. The proof uses thin Euclidean Delaunay realization and the special vertex condition to transfer the exact source example.
- Recent and older source, terminology, registry and canonical overlap checks did not locate an identical all-dimensional theorem. This is provisional and not a first-priority guarantee.
- No assertion sharp minimum d−1, full-ridge counterexample or combined-2d counterexample.


Publisher compiled twice and visually inspected the final PDF; typesetting verification is not formal mathematical proof.

Publisher replayed both exact JavaScript checkers: full author JSONL matched byte for byte; independent source check reproduced 12 facets, 15 tetrahedra, no zero affine/sphere determinant. Overlapping counts not added.
