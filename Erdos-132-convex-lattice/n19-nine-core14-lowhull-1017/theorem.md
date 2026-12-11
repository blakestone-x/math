# N19 nine-distance fourteen-core obstruction and h>=6

**Core theorem.** In a nineteen-point nine-distance counterexample, there is no fourteen-site subset K such that (i) none of its sites is incident to a diameter pair, and(ii) no pair inside K has the second-largest length d.

Consequently the strict hull has at least six vertices. If it has exactly six, every hull vertex is diameter-active. More generally, if B consists of the diameter-inactive strict hull vertices, then the distance-d graph on B has independence number at most h-6, where h is the strict hull size.

## Reduction and primary classification

Write D for the diameter. Its multiplicity is at most19 by Hopf–Pannwitz. A counterexample therefore has each of the other eight distances at least20 times.

A K as above has neither D nor d internally. Its fourteen points determine at most seven distances. Since g(6)=13, they determine exactly seven, namely the seven distances of X other than D,d. Call these the old lengths. Each of the five remaining sites has distances to K only among the old lengths and d: D cannot touch K. All old lengths and d must have multiplicity at least20 in X. Pairs between added sites may additionally have length D.

The complete fourteen-point seven-distance classification is Theorem22 and the final paragraph of Section9 of Amit–Claude, *The largest planar seven-distance sets*, v3,6 December2026, https://hexagonmath.org/pdf/2610.00534v3 . The nonlattice cores are R14, R15 minus one vertex, and R13 plus its center. Every lattice core is a fourteen-point subset of one of E1,E2,F. Enumerating all such subsets gives255 rows; duplicates are deliberately harmless. The checker gives the exact lattice coordinates and norm a^2+ab+b^2. A full R15 core with four additions is checked redundantly.

## Exact candidate construction

Represent planar points in circular coordinates(P,Q)=(z,conjugate(z)); squared distance is(P-a)(Q-b). Each classified core is reduced in its cyclotomic field modulo a prime supporting its explicit roots of unity. The checker asserts that its seven old squared lengths are distinct and nonzero. It chooses five anchors for which every triple determinant is nonzero modulo that prime; hence their exact characteristic-zero geometry is nonsingular and all candidate denominators are invertible there.

For every added point, either at least three distances to these five anchors are old, or at least three equal the sole possible new base distance d. The first case is covered by assigning the seven old squared values to each anchor triple and solving the two linear equations obtained by subtracting circle equations. The second case is that triple's unique circumcenter. Both constructions give a point in the core's field, so every genuine added point reduces to an enumerated residue. Candidates are retained only when their distances to the entire core have at most one residue outside the seven old residues.

### Excluding a residue equal to a core point

Suppose an old-triple candidate reduces to the same residue as a core point b. Its three assigned old residues equal the residues of the three true distances from b. Those distances are old or zero. Injectivity of the seven old residues together with zero either rules out an anchor collision or forces the assigned true lengths to equal b's actual distances. The nonsingular linear system then gives the identical actual point b, not a distinct added point.

For a circumcenter candidate reducing to b, the three distances from b to the anchors are equal modulo the prime. All are in the injective old-spectrum-plus-zero set, so the three actual distances are equal. The same unique noncollinear circumcenter is b. Again no distinct extra point can hide at b's residue. The source explicitly asserts the corresponding old-label or equal-radius tests whenever such a residue is discarded.

## Five-site multiset search and safe collision handling

Five retained candidate residues are selected with repetition. Repetition is necessary: distinct actual points may reduce to the same non-core residue. All seven reduced old-length counts are required to be at least20. If d or D reduces to an old residue, these counts only increase compared with the corresponding actual old counts, so this is a safe necessary condition.

Across all added-to-core pairs there may be at most one outside-old residue, denoted b when present. Across these pairs and all added-to-added pairs there may be at most two outside-old residues. This allows d,D to merge with one another, with an old residue, or with zero.

If b exists, it must be the reduction of actual d, because no diameter pair touches the core. We then require at least20 pairs of reduced length b. This count can be larger than the actual d count if D collides with it, which again only relaxes the test. If there is no outside-old base residue, no separate d-count condition is imposed. We never insist that the unknown d,D residues be distinct or nonzero.

### The one distinctness exception

For R15 minus one vertex, the only candidate residues are its center and missing vertex. The checker asserts this and verifies that radius1 is not old. Thus an old assignment cannot yield the center, while every anchor circumcenter is the actual circle center. For the missing vertex, the checker asserts no anchor triple gives it three equal distances, so it is not a circumcenter candidate. All its distances to the original vertices are old and injective modulo the prime; the old-triple lifting argument identifies the missing vertex uniquely. Hence these two residues each represent exactly one possible actual point. Only in this special polygon case is repetition forbidden. All general lattice cases and the other polygon cases retain repetitions.

## Exact receipts and independent audit

Run `node core14.js`. All255 lattice rows complete with no survivor; the largest candidate list has12 residues. All three fourteen-point polygon types also have zero survivors. Assertions enforce zero survivors, full row coverage, old-spectrum injectivity, determinant invertibility, and the special R15 lifting conditions.

The independent Python implementation `audit-core14.py` regenerates lattice candidates from scratch and enumerates all five-element multisets directly, rather than using the JavaScript recursion. Its255 per-row candidate counts agree exactly with JavaScript; it tests111310 multisets and finds zero survivors. The hash-checked compact ledger records every row. After independently regenerating `audit-rows.json` (standard output includes incidental elapsed times), `python3 compare-core14.py` compares all rows and both engines, including their final counts. Both implementations use only small exact modular integers; no sampling or numerical tolerance is used.

This proves the stated core theorem.

## Low-hull consequences

Every diameter endpoint is a strict hull vertex. If a nonextreme p has |p-q|=d and q is diameter-inactive, p would be a farthest point from q and hence a strict hull vertex, impossible. Thus two nonextreme sites never have distance d, and a nonextreme site has no distance-d pair to any diameter-inactive hull site.

If h<=5, there are at least14 nonextreme sites. Any14 of them meet both conditions of the core theorem, a contradiction. Therefore h>=6.

For h=6, there are13 nonextreme sites. If even one hull vertex were diameter-inactive, adjoining it to those13 would give a forbidden fourteen-site core. Hence every one of the six hull sites is diameter-active.

In general, the nonextreme sites form an independent set in the distance-d graph and have no d-edge to B. If B had an independent subset of size h-5, that subset together with all19-h nonextremes would form a forbidden fourteen-site core. Therefore alpha(G_d[B])<=h-6. In particular, when h=7 the inactive hull sites must be mutually at distance d, so there are at most three of them; if there are three they form an equilateral triangle.

The general h6/h7 cases are not closed here. No n18 unique-diameter fact, no diameter-forest assumption, and no nine-distance result transferred from the eight-distance lane is used.
