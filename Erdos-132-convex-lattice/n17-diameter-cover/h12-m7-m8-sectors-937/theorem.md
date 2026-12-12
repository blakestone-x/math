# Twelve-hull component exclusions at seven and eight diameter pairs

**Theorem.** A 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) with twelve strictly extreme points cannot have:

1. Seven diameter pairs whose graph is cyclic or has four or five nontrivial tree components.
2. Eight diameter pairs whose graph is a forest with four nontrivial tree components.

These claims apply if the other five points include sites on hull edges. They do not exclude the one-, two- or three-tree seven-diameter sectors or close the whole eight-diameter case.

## Proof and exact ledger

Use the [twelve-hull geometry of batch 926](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md), which is independent of the number of diameter pairs for the tests used here. Every diameter is a hull chord; two disjoint diameter chords cross. Each directed hull span is at most nine, and the proper eight-step subchords of a nine-step diameter arc are themselves diameters. The ordinary clique-first script `independent-census.cjs` checks that orbit census independently of the cap-first generator in `verify.cjs`. Use the pinned no-three-cover and no-nine-cocircular results linked from 926. Within each admitted diameter orbit the verifier enumerates second-largest hull-distance marks using the hull cap, crossing conditions and interior-spoke bound, permitting a three-spoke profile where applicable. The third-rank and ordered-SSS constraints use the actual rank labels and hull cyclic order, not approximate coordinates. A small-budget grouped rank search tries all admissible top-four sum chambers; unresolved cases transfer to the fresh 8,192-node terminal search. Strict linear comparisons do not require a special equality chamber: every actual strict comparison holds throughout a sufficiently small open neighborhood of the rank-gap vector. A cap hit or uncontradicted rank completion is retained, never rejected.

| Diameters and graph sector | Diameter orbits after cover filter | Eligible second-distance marks | Fresh terminal marks | Terminal visits | Maximum | Open |
|---|---:|---:|---:|---:|---:|---:|
| 7, cyclic | 19 | 1,351 | 43 | 146,398 | 4,902 | 0 |
| 7, four trees | 113 | 13,870 | 987 | 499,611 | 2,165 | 0 |
| 7, five trees | 6 | 512 | 203 | 113,462 | 2,706 | 0 |
| 8, four trees | 44 | 886 | 382 | 372,566 | 2,871 | 0 |

These are contradictions for every necessary marking in these sectors, not failures to construct a configuration. The cycle count exhausts the cyclic sector at seven diameter edges: the independent census has 187 cyclic orbits before the cover filter, all in the code's `c0` class. Here the numeric suffix is the number of active vertices minus the edge count; for forests it is exactly the number of nontrivial components.

Replay with Node.js:
```sh
SECTOR=c0,f4 node verify.cjs 1 0 7
SECTOR=f5 node verify.cjs 1 0 7
SECTOR=f4 node verify.cjs 1 0 8
node independent-census.cjs 7
node independent-census.cjs 8
```
