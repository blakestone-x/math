# Eleven-site regular-grid cores under nine distances

**Theorem.** If a19-point planar set with at most nine positive distances contains eleven vertices of a regular N-gon,11<=N<=19, it is similar to the regular19-gon or the regular18-gon together with its center. Neither is an Erdős–Pach counterexample.

This is the single-grid branch of the eleven-circle reduction. Eleven sites drawn from two continuous regular-hexagon cosets are a separate branch. The theorem here does not presume that branch is excluded.

## Exhaustive old-distance construction

For every grid order in scope, the eleven chosen vertices have the full floor(N/2)-length chord palette: any two11-element subsets of the cyclic group of size at most19 intersect, and both checkers verify the palette directly. Let b=9-floor(N/2) be the number of new distances allowed. Use2b+3 anchors: eleven for N=11, nine for N=12,13, seven for N=14,15, five for N=16,17, and three for N=18,19.

Any added point either has three old distances to these anchors, or three anchor distances equal one new value. Indeed if at most two values are old then at least2b+1 incidences are distributed among at most b new values. The equal-new case is the actual common circle center. Otherwise enumerate every old assignment to every noncollinear anchor triple. Subtracting the three squared-circle equations determines a unique point over Q(zeta_N), proving field membership before modular reduction.

Both programs check primality, primitive-root order, each nonzero anchor determinant, the distinct old squared values together with zero, the original assigned equations, and every candidate's complete core-distance spectrum. Distances here are treated as squared lengths; positivity makes this equivalent to counting positive lengths.

## The3582 nonexceptional orbits

For N=11,13,14,15,16,17,18,19 the dihedral omission-orbit counts are

    1,6,16,56,147,392,912,2052,

totaling3582. The full R11 case is included with FOUR new lengths and eleven anchors; it is not tested using an unjustified three-new-length budget.

In all these orbits the accepted extra residues are exactly the omitted grid vertices together with the center when a new length is available or N=18. Every candidate reducing to a grid vertex lifts to that actual vertex: its assigned old distances match the vertex's actual three distances by injectivity of old values plus zero, and the linear solution is unique. This argument justifies removing existing base residues as well. The center's radius1 is old only for N=18. There three assigned lengths reducing to1 are actually1, so the solution is the actual center. Otherwise only an equal-new triple can give the center, again uniquely.

The first checker streams the orbit seeds and retained residue lists into `seeds.jsonl.gz`. The separately written `independent.py` uses different primes above2000, different anchors and bitmask orbit canonicalization. It reproduces all3582 orbit results. No unfamiliar residue is given an unproved uniqueness assumption.

For these orders, N<=17 gives at most N+1<=18 sites. For N=18 and19 the only nineteen-site completions are R18 plus center and R19. The N=12 case requires an additional compatibility argument.

## R12 minus one vertex

All eleven-vertex subsets of R12 are equivalent by rotation. Normalize the missing vertex to(1,1) in circular coordinates(z,conjugate(z)); the center is(0,0). The six old lengths allow at most three new lengths. Use nine anchors and all18,144 assignments to old triples.

`regular12minus.py` runs at prime1009 and independently at prime2017 with a different anchor order. At both primes it finds38 candidate residues: the missing vertex, the center, and36 unfamiliar candidates. The latter divide into three groups of12, each with exactly three distinct outside-old base-distance residues, none zero. At prime1009 those spectra are

    {5,153,864}, {153,302,303}, {715,716,864};

at prime2017 they are

    {5,262,1763}, {262,520,521}, {1505,1506,1763}.

The missing vertex lifts uniquely by the assigned-old argument above. The center does too because radius1 is old for R12; equal-new triples have the same actual center. These are two actual sites at most, not arbitrary residue representatives.

No two distinct actual additions can share an unfamiliar residue. Such a candidate already forces three actual new squared lengths with three distinct nonzero residues outside the old palette. Two distinct points with that same coordinate residue would have positive mutual distance whose squared residue is zero. It cannot be an old value or one of those three new values, and would force a fourth new length. This is impossible. Thus unfamiliar residues are injective only within an admissible completion, by this proved budget argument.

Different unfamiliar groups cannot coexist either: their distinct three-element spectra have a union of at least four outside-old residues and would require four new actual values. All unfamiliar additions must therefore come from one group.

For each group take its twelve candidates together with the two uniquely lifted known sites. Put an edge between distinct residues when their mutual squared residue is in the old palette or that group's three new values. Any actual addition set maps injectively to a clique in this graph. The checker enumerates all2^14=16,384 subsets of each graph. The exact modular maxima are4,6,6 at both primes, so there are at most six additions. Consequently every set extending R12 minus a vertex with at most nine lengths has at most

    11+6=17

sites. This safe upper bound does not assert that any modular maximal clique is geometrically realizable.

## Conclusion

The exceptional N=12 branch cannot reach19 sites; all other grid branches give only R18 plus center or R19. In R19 all nine lengths occur19 times. In R18 plus center the multiplicities are9 for the diameter,36 for the radius chord, and18 for each other chord length. Both have multiple rare distances and are not counterexamples.

Files: `theorem.md`, `verify.py`, `replay.txt`, `seeds.jsonl.gz`, `independent.py`, `independent.txt`, `regular12minus.py`, `regular12minus.txt`. Run all three Python programs in this directory. The grid programs intentionally omit N=12, which is checked only by the compatibility program. All searches are exact, bounded and complete, with compressed streaming receipts and no numerical approximations or cutoff exclusions.

The verifier regenerates the compressed seed archive locally; the decompressed SHA-256 is recorded in `seed-receipt.sha256`. No binary archive is required for replay.
