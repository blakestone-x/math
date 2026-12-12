# No extension of the aperiodic regular-20-gon transversal

**Theorem.** Let S consist of ten vertices of a regular20-gon, choosing exactly one from each pair of opposite vertices, and suppose its angular difference set is the order20 subgroup with its antipode omitted. Then every planar set T⊇S with at most nine positive distances is exactly S. In particular the absolute bound10 is sharp for this sector.

This closes the elementary-TypeIV branch in the stabilizer-one circle-ten classification. It does not assert the bound for every ten-point subset of a regular20-gon: four of the1024 antipodal transversals have only15 angular differences and are outside its hypothesis. It does not use any n=18 or n=19 population-specific ceiling.

## Exhaustive geometric cores

Write the regular20-gon vertices as ζ20^j. Every antipodal transversal has a unique description

    { i+10 b_i : 0≤i<10 },   b_i∈{0,1}.

The checker visits all2^10=1024 choices and forms every modular difference. Exactly1020 have difference set Z20\{10}; four have difference cardinality15 and are discarded explicitly. Rotation and reflection of the actual polygon send an index set A to {j+s a mod20:a∈A}, s=±1. Selecting the lexicographically least representative in every such dihedral orbit gives exactly33 cores. No arbitrary multiplication of indices, which might not preserve geometric lengths, is used to identify cores.

The full difference set Z20\{10} gives exactly nine positive chord lengths, corresponding to steps1,…,9. Their squared values are

    L_k=2−ζ20^k−ζ20^(−k),   1≤k≤9.

They are distinct and nonzero. Since the core already has nine lengths, an extra site must use only these old values in every distance to S. Neither the radius1 nor the diameter2 is among them.

## Exact field certificate

Normalize the circle radius to one and use circular coordinates (z,zbar), in which squared distance is (z−w)(zbar−wbar). Any three distinct core sites are noncollinear. Fix the first three in increasing index order, A,B,C. Suppose an extra Q has assigned squared distances l,m,n from the nine-element old palette. Subtracting the A-equation from the B- and C-equations gives a nonsingular linear system for Q's two circular coordinates. Thus Q belongs to Q(ζ20); no assumption of algebraic coordinates has been imposed on possible extra sites.

Use p=1021 and repeat independently at p=2081. The script verifies each is prime, finds an exact-order20 element w, and checks that the nine old squared residues are distinct and exclude0,1,4. For each core it also verifies that its actual residue spectrum is this whole palette and that the anchor determinant is nonzero. Consequently the old values and the linear candidate coordinates all reduce at ζ20↦w, with no denominator vanishing at the chosen prime.

For each of the33 cores, all9³=729 assignments are solved. The candidate is required to satisfy the original three assigned squared equations and to have every distance to all ten core sites in the old residue palette. At either prime every candidate set is empty:

    33 geometric cores ×729 assignments =24,057 tests;
    zero residual extension candidates.

If an actual extra Q existed, its actual old assignment and its well-defined reduction would survive those tests, a contradiction. This is an empty-candidate exclusion, not a claim that arbitrary geometric sites reduce injectively. In particular, a new site reducing to an existing vertex would have a zero squared residue to that vertex, whereas its required old squared length has a checked nonzero residue. There is no unexamined simultaneous-lift or repeated-residue case.

Every retained core itself is a genuine ten-point configuration with exactly nine lengths, so the absolute upper bound10 is attained.

## Replay

Four files: `theorem.md`, `verify.py`, `replay1021.txt`, `replay2081.txt`.

    python verify.py 1021
    python verify.py 2081

Only the Python standard library is required. Every input, orbit and candidate is generated internally; there is no timeout cutoff. This is a classical exact finite-field certificate, not a Lean formalization. The overarching Kemperman/Kneser classification is a separate dependency of using this theorem to cover a whole stabilizer sector, and is not needed for the theorem as stated.
