# Ten hull vertices cannot have five diameters in a 17-point counterexample

**Theorem.** Under the established 17-point Erdős–Pach #132 reductions, a hypothetical counterexample with ten strict hull vertices cannot have exactly five diameters. Thus at ten hull vertices the only remaining multiplicity is seven diameters, and every hull vertex must touch a diameter. This is not the full ten-hull case.

[Batch 985](https://github.com/blakestone-x/math/blob/5c6e68da34829c5aacf877c548fd8e1e3bc84e7f/notes/Fathom-proof-batch-2026-12-11-985utc.md) reduces this multiplicity to all-active. The five diameter edges are then a perfect matching. The ten-hull [exact order and rank tests](https://github.com/blakestone-x/math/blob/5425fcba5fb57d8e3f2cba9fb30ab62b9b562872/Erdos-132-convex-lattice/n17-diameter-cover/h10-upper-diameters-972/theorem.md) and the independent Python enumeration both give one dihedral diameter type with 848 eligible hull markings. All are terminal inputs, 846 closed outright in 11,876,194 visits. The two exact retries take 60,930 visits, max 5,484, with every chamber completed. Their 80 leaf occurrences contain 12 distinct full hull words. No budget exit is an exclusion.

## The two-pentagon obstruction

Each of the 12 words has seven distinct positive hull lengths. Its cyclic shift by two preserves every length. Because the ten sites are strictly convex, this permutation is induced by a rotation: a distance-preserving permutation of three noncollinear anchors gives a unique plane isometry, and the cyclic order makes it orientation preserving. It has order five. Following either parity of hull indices gives the next vertex in that parity's cyclic order, so the rotation angle is 72 degrees. The two parity classes are therefore concentric regular pentagons. The two adjacent mixed distances at each vertex are equal in the word, so the angular offset of the interleaved pentagons is exactly 36 degrees (the adjacent angular differences are in (0,72 degrees), sum to 72 degrees and have equal cosines).

All words show distinct radii, say 1 and t with 0<t<1 after scaling. Put c=cos(36 degrees). The five second-distance pairs on the hull are exactly the five diagonals of the unit-radius pentagon; hence d²=2+2c. The smallest hull length has square S=1+t²−2tc and is the adjacent mixed distance. Each mixed antipodal pair is present on the hull.

Any nonextreme site X is strictly inside the disk of radius 1, so write s=|X|²<1. If X is at distance d from a hull point Y, the angle between Y and −X must be strictly below 36 degrees: otherwise the squared distance is at most s+|Y|²+2 sqrt(s)|Y|c<2+2c. A point at the common center has no such contact. Thus two second-distance neighbors of X must have angular separation less than 72 degrees. Their locations at successive multiples of 36 degrees force them to be adjacent. Denote them by a and t b, with a,b unit vectors at angle 36 degrees; their opposite hull partners are −t a and −b.

From |X−a|²=|X−t b|²=d², the squared distance u=|X+t a|² satisfies
```
u = (1+t)s + t² + t(1−d²) < 1+t²−2tc = S.
```
The other squared distance v=|X+b|² satisfies
```
u−v = (t²−1)(s+t−d²)/t > 0.
```
Both are positive since X is distinct from the two hull points. Thus X would give two different distances smaller than the smallest hull distance, in addition to all seven distinct hull lengths. The 17-point reduction permits at most eight distinct distances in total. No nonextreme site can therefore have two d-neighbors.

No pair of nonextreme sites can have length d: the radius-d disk centered at either of them contains the entire set, and a boundary point would be strictly exposed by a tangent. Hence there are at most five hull d-pairs plus seven hull-to-nonextreme d-pairs, fewer than the required eighteen. This excludes every remaining word and closes five diameters.

Run python3 verify.py or python3 verify.py --accelerated; the checker regenerates the independent denominator, both exact retry inputs, and every rank identity used in the analytic obstruction. No numerical point reconstruction is used.
