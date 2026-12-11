# Tight n18, ten strict hull vertices: diameter steps four and five

## Claim and explicit dependencies
Under the tight nine-distance multiplicity profile (1,19,19,19,19,19,19,19,19), no configuration with ten strict convex-hull vertices has its unique diameter joining hull vertices four or five cyclic steps apart.

Dependencies: (i) the strict-lens theorem in batch 1001, `Erdos-132-convex-lattice/n18-nine-strict-lens-1001/theorem.md`, commit `3e95404d2fe77d328a1d57bd4533bf8ce2db9e09`: every nonextreme point has at most one second-distance neighbor, which must be a diameter endpoint; (ii) the global maximum second-distance degree at most six, batch 1005, commit `1790d9788cddd746becb75a624b4b63d5be33000`. No n17 core, covering or degree theorem is transferred.

Write D>d for the largest two distances, AB for the unique diameter, and label the ten strict hull vertices cyclically. Eight nonextremes contribute at most eight d-pairs, so at least eleven d-pairs lie on the hull. Degree six at A and B gives at most twelve d-pairs touching {A,B}, hence at least seven d-pairs between diameter-inactive hull sites.

## Complete hull d-mask census
Fix AB=(0,s), s=4 or5. A hull d-edge disjoint from AB must cross AB: otherwise the strict diagonal-sum inequality makes two other distances sum to more than D+d, impossible when each is at most d. Two disjoint d-edges must cross unless AB is one of the alternate diagonals (the same inequality forces at least one alternate diagonal to be D). Enumerate every compatible edge set of size at least11, then retain those with at least7 inactive-inactive edges. All higher-cardinality sets are included, not only maximal cliques.

The independent set-based generator returns 185 raw masks for s=4 and 226 for s=5. Filtering gives 15 and 20 respectively, exactly equal to the engine inputs. Every retained mask has exactly 11 edges and exactly 7 inactive edges forming a tree on all 8 inactive hull vertices. Thus the other four hull d-pairs touch A/B, and all 8 nonextreme points must have exactly one d-spoke to A or B.

## Exact rank search and certificates
The native and pure engines propagate strict diagonal-sum inequalities on all convex quadruples and congruent-triangle SSS consequences, considering every ordered rank 1,...,9 and the complete ten-cell arrangement of sums of the top four lengths. It is safe to use open cells: a finite set of strict inequalities remains valid after a sufficiently small rank-preserving perturbation into a full-dimensional cell. A search cutoff is not an exclusion.

Completed native receipts:
- Step4:15 masks,150 terminals,1,071,979 low-search visits,0 cutoffs,309 words,52 distinct.
- Step5:20 masks,200 terminals,10,631,810 low-search visits,0 cutoffs,2,240 words,314 distinct. The earlier100,000-node receipt is retained as `.base-terminal`; only the completed million-cap receipt is used for proof.

Independent exact certificate verification partitions these distinct words as follows:
- Step4:14 angle certificates,27 Cayley-Menger certificates,11 residual words.
- Step5:22 angle certificates,262 Cayley-Menger certificates,30 residual words.

For an angle certificate, define alpha_i=2 asin(length_i/(2d)). These are strictly increasing positive quantities. The global lens bound D<=sqrt(3)d ensures the definition for every rank. Three equal-radius-d hull neighbors, in their cyclic order around their hull center, give alpha_ab+alpha_bc-alpha_ac=0. Their angular span is strictly below pi because the center is a strict hull vertex. Each archived integer combination is a nonzero nonnegative linear form in the positive successive alpha gaps, contradiction.

For a determinant certificate, substitute squared length_i=g_1+...+g_i with every g_i>0. Each four-point planar Cayley-Menger determinant is zero. The archived integer combination of these cubic polynomials has nonnegative coefficients, at least one strictly positive. It cannot vanish. The discovery engine used3x3 doubled-Gram determinants, while the standard-library verifier independently reconstructs5x5 Cayley-Menger determinants and checks every coefficient exactly. Neither floating optimization nor approximate feasibility is part of verification.

## Residual rank compression and exact normal forms
Compress unused hull rank labels and quotient by rotations/reflections of the cyclic hull labels. Step4 has three families, represented by residual indices1,0,5; their word multiplicities are7,2,2. Step5 has three families represented by indices0,4,18; multiplicities14,14,2. Equal compressed words have the same complete ordered hull-distance pattern. Compression does not assert that an unused global length is absent: an eight-length hull is explicitly allowed one further length of any value/order in the extension sieve.

Normalize d=1 and let x_i denote squared rank length. To derive the normal forms, assign a triangle-angle variable to each key (opposite rank, sorted adjacent ranks). SSS identifies all angles with the same key. Each triangle has angle sum pi; cyclic fan angles at a strict hull vertex add. Exact rational row reduction certifies the fixed angles used below. The exact rational Groebner computation then verifies each claimed necessary algebraic identity from all 210 four-point planar determinants after those fixed-angle substitutions. `verify-normalforms.py` performs all of these steps, not just a numerical fit.

**Golden family**, step 4 index 1 and step 5 index 0. Two30-60-90 triangles force x2=1/4,x5=3/4,x6=3x3,x9=4x3. The remaining consequences are
x4^2-(11/4)x4+19/16=0, x1=2x4-1, x3=x4-1/4.
Since x4<1, the unique allowed root is x4=(11-3sqrt(5))/8; the other root exceeds1. These hulls use eight distances, leaving one unrestricted new global length.

**Twenty-degree families.** Put t=2sin(10 degrees), the unique root in (0,1) of t^3-3t+1=0. Exact angle rows force x2=t^2. The angle of 140 degrees between sides t,t gives the opposite chord length 2t sin70 degrees=4sin10 degrees cos20 degrees=1-t, hence x4=(1-t)^2. The angle of 60 degrees between sides t and 1 gives the squared opposite side b=t^2-t+1 by the cosine rule. The appropriate equilateral rank has squared length b (rank 7 in step 4 index 0; rank 6 in the other twenty-degree families). Set z=x3. Exact elimination forces
z^2-3z+b=0,
D2=((2t-1)z+3-3t)/(2-t),
c=D2+(1-t)z+t-1,
a=2z-c+D2-1.
Here D2 is the squared diameter, not D itself. Since z<1, the only allowed root is z=(3-sqrt(5+4t-4t^2))/2; the plus root exceeds3/2.
The common eight-length squared palette is {a,t^2,z,(1-t)^2,c,b,1,D2}. Step4 index 0 additionally uses e=z+t-t^2 between (1-t)^2 and c. Step4 index 5 and step 5 index 18 additionally use f=D2+2z-b between b and 1. Step5 index 4 uses only the common eight lengths, leaving one unrestricted new global length.

## Exhaustive finite extension sieve
Any nonextreme Q has a d-spoke to exactly one of A,B; every distance from Q to any other hull site is strictly below d. Fix that center and select four inactive hull anchors. If the hull uses all 9 lengths, all four distances to those anchors are known palette lengths. If it uses 8, either at least two anchor distances are old, or at least three anchors are at the same single new length from Q.

In the first case, assign two old lengths and solve the three squared-distance equations using the known d-spoke. Subtracting equations gives a unique 2x2 Cramer solution since the three strict hull anchors are noncollinear; retain it only when the d-spoke equation holds. In the second case Q is the circumcenter of an anchor triple; enumerate those four possible circumcenters and retain those on the d-circle. This exhausts every possible nonextreme candidate without guessing the new length.

For each candidate, discard existing hull points and count new squared lengths to all ten hull points. Reject if this exceeds the remaining global palette capacity. This permissive count deliberately omits all further convexity, ordering and candidate-to-candidate restrictions, so is an upper bound.

Exact eligible nonhull candidate counts for centers A,B:
- Step4 golden:(0,0).
- Step4 twenty-degree index 0:(0,0).
- Step4 twenty-degree index 5:(0,0).
- Step5 golden:(0,0).
- Step5 twenty-degree index 4:(0,2).
- Step5 twenty-degree index 18:(0,0).

Every case supplies fewer than the required 8 nonextreme points. Golden arithmetic uses Q(sqrt(3),sqrt(5)). Twenty-degree arithmetic uses the exact tower Q(t)[z]/(z^2-3z+b). The cubic is irreducible over Q (no rational root), and the norm of the quadratic discriminant 5+4t-4t^2 is -171, so it cannot be a square in Q(t); the quadratic is irreducible as well. Thus this is genuinely a degree-six field and the chosen real embedding is injective; coordinates are written (x,sqrt(3)y), so squared norms are x^2+3y^2 without adjoining another radical. All 45 hull squared distances are independently checked before any extension count. No floating comparison is used in the permissive extension scripts. Therefore both diameter steps are excluded, using only the explicit published dependencies above.

## Portable replay

Run `python3 verify.py` (Python 3 with SymPy 1.14). The largest JSON receipts are stored as compressed text parts; `restore.py` reconstructs exact bytes and verifies their SHA-256 hashes. Use `--search` to rerun the native search or `--pure` to rerun the independent JavaScript search. The published checks include the completed native search for both sectors, independent mask/angle/determinant checking, all six exact normal forms and extension sieves, and matching pure/native terminal records for step four. The included receipts do not assert a completed supplemental pure-JavaScript comparison for step five.
