# Thirteen cocircular sites force the two regular nineteen-point configurations

**Theorem.** A19-point planar set with at most nine positive distances and at least13 cocircular sites is similar to either the regular19-gon or the regular18-gon together with its center. Neither is an Erdős–Pach counterexample. Thus a19-point exactly-nine-distance counterexample has at most12 points on any circle.

The proof is population-free until the final19-site count. It does not use a hull rank search, unique diameter, diameter degree bound, or an n18 theorem.

## Kneser reduction, including the thirteen-site endpoint

Normalize the circle to radius1 and let S be13 chosen angular coordinates in R/Z. Each positive chord length corresponds to at most two nonzero differences, so |S−S|<=19. Its stabilizer H is finite, since it acts freely on the finite nonempty difference set. Kneser's addition theorem gives

    |S−S|>=2|S+H|−|H|>=26−|H|,

hence |H|>=7. If S met at least two H-cosets then |S+H|>=2|H| and the same inequality would give |S−S|>=3|H|>=21, a contradiction. Thus S lies in a single H-coset. Since S−S is nonempty and H-periodic, it equals H. Finite subgroups of the circle group are regular grids, so S is a thirteen-site subset of a regular N-gon,13<=N<=19.

The separate fourteen-site check is redundant for the stated theorem but was independently retained. Its Kneser argument is the same, with |H|>=9 and hence an even stronger two-coset contradiction. No continuous two-coset family remains at either core size. Such a family can occur in the twelve-site reduction and is NOT covered by this theorem.

## Complete grid saturation

Every selected core has the full floor(N/2)-length chord palette; both checkers verify this. Let b=9-floor(N/2). The correct anchor sizes2b+3 are:

- N=13: b=3, nine anchors;
- N=14,15: b=2, seven anchors;
- N=16,17: b=1, five anchors;
- N=18,19: b=0, three anchors.

For any additional point, either three anchor distances are old, or at least2b+1 of the2b+3 distances are new and some new value occurs three times. The latter point is the common circle center. The former is uniquely determined by a triple of noncollinear anchors and three old squared lengths. This gives a finite exhaustive construction without assuming algebraicity beforehand.

In coordinates(z,conjugate(z)), subtraction of the three circle equations gives an invertible two-by-two linear system over Q(zeta_N). The resulting point therefore belongs to the base field. `verify.py` reduces this system modulo a prime admitting a primitive Nth root, verifies all old squared values plus zero are distinct, checks the original three assigned circle equations, then tests the full core against the budget b. Every anchor determinant is asserted nonzero. Exact primality and root-order checks are included. Equal-new triples contribute the single actual center separately.

All dihedral omission orbits are covered. For13-site cores at N=13,...,19 the counts are1,1,7,21,84,252,756, totaling1122. For14-site cores at N=14,...,19 they are1,1,8,24,104,324, totaling462. Each orbit's prime, primitive root, omitted indices and retained residue candidates are streamed into `seeds.jsonl.gz`, generated locally on replay. Its decompressed SHA-256 is pinned in `seed-receipt.sha256`; no large mask materialization is used.

The accepted extra residues are exactly the omitted polygon vertices, together with the center when b>0 or when N=18 (where radius1 is already a chord value). There are no exceptional survivors.

## Collision-safe lifting, not a residue-cardinality inference

For any existing or omitted polygon vertex, its distances to the assigned anchors are old values or zero. Injectivity of the old squared palette plus zero ensures that an actual candidate reducing to this vertex has exactly the vertex's three actual assigned lengths. The nonsingular linear solve therefore identifies it with that same actual vertex. This also justifies removing existing core residues. Distinct actual candidates cannot collapse to the same grid residue.

The center has squared radius1. Both programs verify that1 is an old chord value exactly when6 divides N, namely N=18 in this range. In that case, an old-assigned candidate reducing to the center has all three assigned squared lengths exactly1 and is the actual center. Otherwise an old assignment cannot reduce to the center while satisfying its assigned equations; only the equal-new construction can produce it, and three circle anchors have the common circle center as their unique circumcenter. Thus the center occurs at most once.

Modular collisions involving new lengths can only lower their number, so the modular budget test is a necessary-condition overapproximation. No uniqueness assumption about a general modular residue is used; the explicit grid/center lifting above is what permits the final point count.

## Exact independent verification

`independent.py` uses a separately written linear solver, different primes (the first suitable prime above2000), a different anchor order, and bitmask rather than tuple dihedral canonicalization. It first generates all points satisfying the assigned original anchor equation, then filters them against the whole core. It reproduces the same1122+462 orbit counts and the same geometric candidate lists at all1584 orbits. Its output is `independent.txt`; the first checker's output is `replay.txt`.

Both programs use exact standard-library integer arithmetic, no cutoff and no numerical parameter sampling.

## Nineteen-site classification and rarity

For N<=17 the complete grid plus its center has at most18 points. N=18 can reach19 only by completing all omitted vertices and adding its center; N=19 can reach19 only by completing all omitted vertices. These are the two configurations claimed.

Every chord length in the regular19-gon occurs19 times. In the regular18-gon plus center, the diameter occurs9 times, the radius chord occurs36 times, and each of the remaining seven chord lengths occurs18 times. Both configurations have multiple distances occurring between1 and19 times, so neither is a counterexample.

Files: `theorem.md`, `verify.py`, `replay.txt`, `seeds.jsonl.gz`, `independent.py`, `independent.txt`. Run both Python programs from this directory. `verify.py` regenerates the small compressed seed file while streaming its cases. The earlier15/16-circle packet is separately frozen but not needed to prove this stronger theorem.
