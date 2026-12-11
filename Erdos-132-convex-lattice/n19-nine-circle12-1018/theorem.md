# Twelve-site regular-grid cores under nine distances

**Theorem.** Let X be a19-point planar set with at most nine positive distances. Suppose X contains twelve vertices of a regular N-gon for some12<=N<=19. Then X is similar to the regular19-gon or the regular18-gon together with its center. In particular it is not an Erdős–Pach counterexample.

This settles the regular-grid branch of the twelve-circle reduction. The continuous two-hexagon family is a separate branch, not assumed absent here. The full regular12-gon requires the compatibility argument below; a simple grid-plus-center saturation claim for it would be false at the level of the necessary candidate sieve.

## 1. Grids of order13 through19

Write K for the twelve selected vertices, normalized to radius1. Every such K determines all floor(N/2) chord values of its grid: this is checked, and also follows since any two subsets K and K+j of a cyclic group of order N<=19 and size12 must intersect. Let b=9-floor(N/2), the number of possible new lengths.

Choose2b+3 core anchors. Any prospective addition Q either has three old distances to the anchors, or three distances equal one new value; the latter Q is the common center. All triples of distinct circle anchors are noncollinear. In the former case, subtracting three assigned squared-distance equations determines one candidate in Q(zeta_N). This proves field membership before using reduction modulo a prime.

`verify.py` enumerates all dihedral omission orbits, in counts1,7,19,72,196,561,1368 for N=13,...,19, totaling2224. It checks prime and root order, every anchor determinant, full old-palette-plus-zero injectivity, all original three anchor equations and the allowed number b of new residues against the whole core. Each orbit's seed and complete candidate residue list are streamed into the small `seeds.jsonl.gz` file.

The candidate residues are precisely the omitted grid vertices and the center when b>0 or N=18. Injectivity lifts an old-assigned candidate reducing to any grid vertex to that actual vertex by the three-distance linear solve. Existing grid residues are removed using the same argument. The center's radius1 is old only for N=18. There any old-assigned candidate reducing to the center has three actual assigned radii1 and is the center. Otherwise only the equal-new triple can give the actual center. Thus each retained residue represents at most one actual site in this list; no arbitrary finite-field cardinality inference is made.

`independent.py` repeats all2224 orbits with separately written equations, different primes above2000, different anchor order and bitmask orbit canonicalization. It reaches the same geometric candidate lists.

Consequently N<=17 gives at most N+1<=18 total sites. For N=18,19 the only19-site completions are R18 plus center and R19. The regular12 case remains to be treated.

## 2. Full regular12: exhaustive single-point candidates

The regular12-gon has six old chord lengths and allows at most three new values. Use nine anchors. The same pigeonhole argument gives either three old distances or the common center. There are binomial(9,3)*6^3=18,144 old assignments.

`regular12.py` performs the complete construction at prime1009 and repeats it at prime2017 with a different anchor order. It checks all original assigned circle equations, all determinant inversions, primitive12th-root order, and injectivity of the six old squared lengths together with zero. Squared radius1 belongs to the old palette, as asserted.

Both primes produce37 candidate residues: the center and36 unfamiliar residues. At prime1009 the latter split into three groups of12, according to the residues of their distances to the base lying outside the old palette:

    {5,153,864}, {153,302,303}, {715,716,864}.

At prime2017 the corresponding three sets are

    {5,262,1763}, {262,520,521}, {1505,1506,1763}.

Each set has EXACTLY THREE distinct residues, none zero. These are only necessary single-point candidates, not asserted actual realizable extensions.

## 3. Why unfamiliar-residue repetition is impossible in a completion

This step is essential: a general number-field reduction need not be injective on actual points.

A point reducing to one of the36 unfamiliar residues already forces three actual new distance values, since its three outside-old residues are distinct and cannot come from old values. Those three new values have nonzero residues. If two distinct actual additions reduced to the SAME unfamiliar residue, their positive mutual distance would have squared residue zero. It cannot be an old value, because old values are separated from zero, nor one of those three new values. It would force a FOURTH new length, contradicting the nine-distance budget. Thus distinct actual additions have distinct unfamiliar residues.

The center residue is separately unique: if obtained from old assignments, its three assigned squared lengths reduce to1 and are therefore actually1 by old-value injectivity; the nonsingular anchor solve gives the actual center. An equal-new triple has the same actual circumcenter. Hence at most one actual site has that residue.

Finally, unfamiliar candidates from two different groups cannot coexist. Each group forces its complete three-element outside-old residue set, and two distinct such sets have a union of at least four residues, hence require at least four actual new lengths. All unfamiliar additions in a hypothetical completion therefore belong to one group.

## 4. Exact compatibility bounds

For each group, add the center as a thirteenth possible residue. Join two distinct residues if their squared mutual distance belongs to the union of the six old residues and that group's three new residues. Any actual completion gives a clique in this graph: the injectivity needed for distinct vertices was proved in Section3, not presumed.

The checker examines all2^13=8192 vertex subsets of each graph. The exact modular clique maxima are3,5,5 at each prime. In particular at most five additions, including the center when available, can coexist. Thus every set containing R12 with at most nine distances has at most

    12+5=17

sites. This is a safe upper bound, not a sharp-realizability assertion about the modular cliques. It excludes every nineteen-site completion of R12.

## 5. Conclusion and rarity

Combining Sections1 and4 proves the theorem. In R19 each of the nine lengths occurs19 times. In R18 plus center the multiplicities are9 for the diameter,36 for the radius chord, and18 for each of the other seven lengths. Both have multiple rare lengths and are not counterexamples.

Files: `theorem.md`, `verify.py`, `replay.txt`, `seeds.jsonl.gz`, `independent.py`, `independent.txt`, `regular12.py`, `regular12.txt`. Run all three Python scripts in this directory. The main and independent grid programs deliberately begin at N=13; the exceptional N=12 case is handled only by `regular12.py`. All computations are exact and streaming/bounded; no search cutoff, numerical root approximation, or unproved uniqueness of unfamiliar modular residues is used.

The verifier regenerates the compressed seed archive locally; the SHA-256 of the decompressed text is recorded in `seed-receipt.sha256`. No binary archive is required to reproduce the searches.
