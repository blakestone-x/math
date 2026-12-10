# The hull third-distance graph has maximum degree two at nine extreme points

**Theorem.** In a hypothetical 17-point counterexample to the first question of Erdős–Pach #132 with exactly nine extreme points, the graph of third-largest distances **between hull vertices** has maximum degree at most two. This does not bound degrees at or to nonextreme points and does not exclude the whole nine-hull case.

The earlier [analytic nine-hull path-forest theorem](https://github.com/blakestone-x/math/blob/f25b9935fa152633d42706a175ffad94e5d86460/notes/Fathom-proof-batch-2026-12-10-912utc.md) reduces the diameter graph D to an all-active path forest with vertex cover at least four. The [nine-hull boundary census and checked inner-degree bound](https://github.com/blakestone-x/math/blob/97b50c1c5668262b5a561ae5534d6aa26e8ce547/notes/Fathom-proof-batch-2026-12-10-896utc.md) provide at most two hull second-distance neighbors for each of the eight nonextremes. No two nonextremes share a second-distance edge. Since every nondiameter distance occurs at least 18 times, there must be at least two hull second-distance edges.

List the ten dihedral diameter types and enumerate every possible complete hull d marking, with d the second-largest distance. For disjoint noncrossing chords of lengths D and d, the two quadrilateral diagonals have sum strictly greater than D+d; since neither can exceed D, both must equal D. For two disjoint noncrossing d chords, at least one diagonal must equal D by the same inequality. Use only these necessary conditions and the size lower bound two to generate the d masks.

Let t be the third-largest distance. For every still-unmarked hull chord e, admit it to an optimistic t pool if neither of the following required tests fails, taking f to be any disjoint noncrossing marked chord:
- If f has length D, both diagonals must have length greater than t; otherwise their sum is at most D+t.
- If f has length d, at least one diagonal is D or both exceed t; otherwise their sum is at most d+t.

This pool can contain incompatible t edges, but cannot lose any realized one. The checker tests every pool across all 1,708 retained d markings. Each already has maximum degree at most two, so any realized subgraph has that bound as well. No radial, mixed-polygon, selected-double or inner t search is needed.

Run `node verify.cjs` alongside `expected.json`. It regenerates the labeled graph census, checks the exact per-type pool ledger, and asserts the bound.
