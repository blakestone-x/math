# Erdős–Pach #132: the complete 17-point case

**Theorem.** Every set of seventeen distinct points in the Euclidean plane determines two different positive distances, each realized by at least one and at most seventeen unordered pairs.

This is the 17-point instance of the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132). The proof combines mathematical reductions with exhaustive exact finite certificates. It uses the published preprint classification of [Amit and Claude, *The Largest Planar Seven-Distance Sets*, version 3](https://hexagonmath.org/2610.00534v3) as a pinned input. The constituent proofs and replay sources are linked below. This is not a Lean formalization, not a claim about all sizes, and not a solution to the unrestricted question.

## Reduction of a counterexample

Let \(D\) and \(d\) denote the largest and second-largest distances, and write \(m\) for the number of unordered pairs at distance \(D\). Hopf–Pannowitz makes \(D\) a distance of multiplicity at most seventeen. Therefore every other distance in a counterexample has multiplicity at least eighteen. As there are only \(\binom{17}{2}=136\) pairs, eight such other distances cannot occur. The seven-distance classification rules out a total of seven or fewer lengths. There are thus exactly eight distinct distances; seven occur at least eighteen times each. The pinned [diameter-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) forbids a cover of the diameter graph with at most three vertices. In particular we have
\[
4\le m\le136-7\cdot18=10.
\]
The other global inputs used by the constituent cases are the [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md), the [diameter-forest theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md), and the [no-nine-cocircular theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md).

## Complete hull coverage

Count only strict convex-hull vertices; points in the relative interiors of hull sides are nonextreme. All possible strict hull sizes are accounted for:

| Hull vertices | Exclusion |
|---|---|
| 2–8 | At least nine nonextreme points exist. For a nonextreme center all sites lie in its closed radius-\(d\) disk, since it is not a diameter endpoint. Any distinct nonextreme site lies strictly inside this disk by strict convexity. Thus nine nonextremes have neither \(D\) nor \(d\) among their pairs, contrary to the nine-point-core input. |
| 9 | [Complete nine-hull proof](../Erdos-132-convex-lattice/n17-diameter-cover/h9-complete-964/theorem.md). |
| 10 | [Complete ten-hull proof, batch 987](Fathom-proof-batch-2026-12-11-987utc.md). |
| 11 | [Complete eleven-hull proof, batch 991](Fathom-proof-batch-2026-12-11-991utc.md). |
| 12 | [Complete twelve-hull proof, batch 949](../Erdos-132-convex-lattice/n17-diameter-cover/h12-complete-949/theorem.md). |
| 13 | [Complete thirteen-hull proof, batch 921](../Erdos-132-convex-lattice/n17-diameter-cover/h13-m7-complete-921/h13-m7-proof.md#complete-thirteen-hull-theorem). |
| 14 | [Complete fourteen-hull proof, batch 907](../Erdos-132-convex-lattice/n17-diameter-cover/h14-complete-907/h14-whole-m7-bridge.md). |
| 15 | The seven possible diameter counts are covered in the table below. |
| 16–17 | [Odd-size hull bound, batch 803](../Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md#excluding-a-hull-with-zero-or-one-nonextreme-point). The convex equality classification gives regular or vertex-deleted regular polygons; with zero or one nonextreme site they cannot be counterexamples. |

A set of seventeen distinct points cannot have fewer than two strict hull vertices, so this table is exhaustive.

## The last fifteen-hull multiplicities

| \(m\) | Exact proof | Diameter orbits in the new pass | Full second-distance masks in the new pass |
|---:|---|---:|---:|
| 4 | [Four diameters](../Erdos-132-convex-lattice/n17-diameter-cover/h15-m4-complete-992/theorem.md) | 20 | 37,223 |
| 5 | [Five diameters](../Erdos-132-convex-lattice/n17-diameter-cover/h15-m5-complete-992/theorem.md) | 100 | 149,318 |
| 6 | [Six diameters](../Erdos-132-convex-lattice/n17-diameter-cover/h15-m6-complete-992/theorem.md) | 277 | 106,841 |
| 7 | [Seven diameters](../Erdos-132-convex-lattice/n17-diameter-cover/h15-m7-complete-992/theorem.md) | 531 | 56,799 |
| 8 | [Earlier complete proof, batch 859](../Erdos-132-convex-lattice/n17-diameter-cover/full-fifteen-eight-859/eight-diameter-complete.md) | | |
| 9 | [Earlier complete proof, batch 854](../Erdos-132-convex-lattice/n17-diameter-cover/full-fifteen-nine-854/closure.md) | | |
| 10 | [Earlier complete proof, batch 850](../Erdos-132-convex-lattice/n17-diameter-cover/full-fifteen-ten-850/closure.md) | | |

The four new passes account for 928 diameter orbits and 350,181 necessary full masks. For four diameters an existential inactive chord is required by the nine-point core; this reduces 112,319 raw markings to 37,223. The other three passes use no inactive-chord assumption. All four close in grouped integer rank propagation, before any terminal search or budget cutoff. The pure JavaScript and accelerated native paths agree; the independent Python circuits reconcile the dihedral input orbits and admissible marking counts, with full independent mask-set equality in the four- and seven-diameter cases.

All hull and multiplicity cases are impossible for a counterexample. This proves the 17-point theorem.

Dwij Mehta's separately reported [asymptotic result](https://github.com/dwijm12/erdos-132) is not used. The present proof does not supply an unrestricted argument or a finite cutoff for the second question.
