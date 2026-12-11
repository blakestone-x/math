# Eighteen points with exactly eight distances: diameter cover at least five

**Theorem.** Suppose X consists of 18 distinct planar points, has exactly eight positive distances, and has at most one distance occurring between 1 and 18 times. Then its diameter graph has no vertex cover of size at most four. Equivalently, every 14-point subset contains a pair at the diameter of X.

This is an eighteen-point reduction, not a solution of that case or of Erdős #132. In particular the n17 diameter-forest theorem is NOT an input.

## Literature and prior-work audit

We use Hopf–Pannwitz's diameter bound and the classifications in Amit–Claude, *The largest planar seven-distance sets*, version 3, Theorems 1,16,22 and the paragraph after Theorem 22: g(6)=13; every fourteen-point seven-distance set is one of three polygonal types or a fourteen-point subset of E1,E2,F. Primary source: https://hexagonmath.org/pdf/2610.00534v3 . The three lattice parents are specified explicitly in the checker, with metric a²+ab+b².

The user's prior n17 cover certificate is pinned at https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md and sibling check.js. The reusable point-candidate construction is credited to that packet. The present check changes the extension count to FOUR and the common-multiplicity threshold to NINETEEN, and recomputes all cases. This is not an inference that the n17 conclusion automatically transfers.

## Reduction to fourteen-point cores

The diameter is rare by Hopf–Pannwitz. Thus each of the other seven distances occurs at least 19 times. Deleting a hypothetical diameter cover of at most four leaves at least 14 points avoiding D; choose 14 of them and call the set K. It has at most seven distances. Since g(6)=13, K has exactly seven. Therefore its seven distances are exactly the seven non-D distances of X. The four remaining points add only one possible new distance, and must bring every old-distance multiplicity to at least 19.

The classification supplies 255 fourteen-subset rows from E1,E2,F (repeated similarity classes are harmless), plus a regular 14-gon, a regular 15-gon missing one vertex, and a regular 13-gon with its center. We test every row. A full regular 15-gon with three additional sites is also checked redundantly.

## Exact modular candidate argument

Represent a real point by (P,Q)=(z,conjugate(z)); squared distance to a base point (a,b) is (P-a)(Q-b). The bases lie in explicit cyclotomic fields. The chosen primes admit primitive roots of the required orders. Every old squared-distance value, together with zero, has a distinct residue. This is checked rather than assumed.

Select five base anchors whose every triple is noncollinear modulo the prime. This implies noncollinearity before reduction and ensures the linear systems below have denominators invertible at the chosen prime. Among five anchor distances of any added point, at least three are old or at least three equal the sole new distance. In the first case the three old values are among a finite seven-value list. Subtracting their circle equations gives two independent linear equations for P,Q. In the second case the point is the unique circumcenter of the three anchors. Consequently every genuine added point belongs to the relevant field and maps to a generated residue candidate. The checker additionally verifies assigned circle equations and retains only candidates whose distances to all fourteen base points have at most one residue outside the old spectrum.

For four candidate residues, retain only choices with at most one outside residue across all their base and mutual distances. Compute the seven old-residue multiplicities and require all to be at least 19. A genuine real extension necessarily passes these conditions. A new real distance may reduce to an old residue; this increases an old-residue count or merges classes and therefore can only admit false positives, never reject the true extension.

**Repeated residues are allowed.** Distinct real points might reduce to the same residue, so the general candidate-combination enumeration allows repetition. A residue equal to a base point can nevertheless be removed: in an old-assignment construction, injectivity of the old spectrum plus zero forces its three assigned distances to be exactly those of that base point, and uniqueness of the linear solution identifies the point itself. For a circumcenter construction, injectivity likewise forces the three true distances from that base point to be equal, again giving the identical center.

There is one further checked special case. For the regular 15-gon minus a vertex, only two residues survive: its center and missing vertex. The center's radius residue is not an old-distance residue, so an old-value construction cannot give that residue. All circumcenter constructions give the actual center because the anchors share the original circumcircle. The missing-vertex residue must come from an old assignment: no anchor triple gives three equal distances to the missing vertex, as the checker verifies. Injectivity and uniqueness then force the actual missing vertex. Thus neither of these two residues represents more than one actual point. Only in this special case are repetitions disallowed. There are consequently not four actual extension sites.

## Recomputed outcome

Run `node cover18.js`. The three polygonal bases have respectively 1,2,0 retained candidate residues and zero admissible extensions. The redundant full regular 15-gon has one residue and no admissible triple. All 255 lattice rows finish; the largest candidate list has 12 elements; every row has zero admissible quadruples. No sampling, floating-point geometry, budget cutoff, or n17-specific hull/forest premise enters this checker.

Therefore the hypothesized diameter cover cannot exist. In particular the diameter graph has at least five edges. If independently proved bipartite (in particular if a forest), König's theorem additionally gives a matching of at least five edges and at least ten diameter-active sites. That matching assertion is NOT made without the bipartiteness hypothesis.

## Additional saturation fact for the same lane

Any 18-point set with at most eight distances has at most 15 strict hull vertices. Altman–Fishburn's equality classification (Theorem 9 of Amit–Claude) would make a 16- or 17-vertex hull a regular 16-gon, regular 17-gon, or regular 17-gon minus a vertex. All have eight chord lengths. Normalize circumradius 1. A nonvertex q has radius r<1 and is not the center, since 1 is no chord of either polygon (neither 16 nor 17 is divisible by 6). Each distance from q reaches at most two circle vertices. Seventeen vertices require nine distances, impossible. For sixteen vertices all eight distances occur exactly twice. Their squared sum is 36 for a regular 16-gon, whereas the actual sum is 16(1+r²)<32. For regular 17-gon minus v₀ the required sum is 34, while the actual sum is 16(1+r²)+2q·v₀<34. Contradiction in each case. More than17 hull vertices already require at least nine distances. This is the general saturation argument rederived for eight distances, not a transfer of n17 exclusion computations.

Ancillary independent checks: `python circle.py` bounds radius√12 incidence on E1,E2,F by two using exact rational circumcenters; `python r15.py` uses Q(2cos(2π/15)) to check 3,430 old-distance assignments and confirms that the full regular 15-gon has only the center as a possible one-new-distance extension. These are supporting observations, not additional dependencies of the modular cover theorem.
