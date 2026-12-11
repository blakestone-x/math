# Excluding the remaining separated three-diameter matchings at fifteen hull sites

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have a diameter graph consisting of three disjoint edges whose six endpoints are pairwise nonadjacent in hull order.

This packet directly excludes the three all-step-seven types. The other four separated types, which have a step-six diameter, are excluded by the [companion step-six packet](../n19-nine-h15-m3-step6-1028/theorem.md), pinned at commit 391ddbd1a7c3cf6673fd9dc82a051131f0828544. No other three-diameter graph is excluded here.

## Geometry and complete endpoint census

Disjoint diameter chords cross: otherwise the strict convex quadrilateral diagonal-sum inequality gives two lengths whose sum exceeds twice the diameter. Hence a matching on six cyclic endpoints must pair opposite endpoints in their six-element order. There are exactly 15*C(8,5)/6=140 six-subsets of the fifteen-cycle without adjacent members, obtained by allocating three excess gap units above the six minimum gaps of two. Up to rotations and reflection they give seven forced matching types. Every diameter cap comprises three such gaps, so each diameter's shorter cyclic step is six or seven. Exactly three types have all steps seven; the four with a step six belong to the separate companion proof.

A second generic diameter-graph census has123 types with three edges. Its literal predicate (six distinct endpoints, no adjacent endpoints, each cyclic step seven) selects the same three types. Neither enumeration uses arbitrary relabeling equivalence.

Let d be the second-largest length and Q a nonextreme site. Every d-neighbor of Q is diameter-active, because otherwise its closed radius-d disk contains every site, and strict convexity puts Q strictly inside. If A has unique diameter partner B, all hull sites except B lie in that disk about A. Thus |Q-A|=d forces Q outside conv(V\{B}), in B's open ear. The open ear is contained in the triangle of B and its two neighbors; ears of nonadjacent vertices are disjoint. The six partner ears here are disjoint. Each nonextreme has at most one d-neighbor, and no d-edge joins two nonextremes. Four nonextremes therefore account for at most four d-pairs. Since d has multiplicity at least20, at least16 hull pairs have length d.

## Exact complete masks and ranks

The population-independent cap, diagonal-sum and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`: [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). The population and dimensions here are freshly n19,h15,off4. No n18 population constant or diameter-cover bound is imported.

Enumerate every full hull d-mask of size at least16, including nonmaximal masks. Necessary restrictions include crossing against a disjoint diameter, the D-diagonal requirement for two disjoint noncrossing d-edges, high-rank proper subchords of diameter caps, and inactive d-chord cap restrictions and their forced near-full subchords. The exact include/exclude recursion yields masks rather than materializing whole families. A separate pure JavaScript implementation counts all masks independently.

|Diameter matching|Full masks|Chunks of at most20,000|Grouped visits|Residual chamber rows|Distinct terminal masks|
|---|---:|---:|---:|---:|---:|
|(0,7),(2,9),(4,11)|254,193|13|121,582|97|50|
|(0,7),(2,9),(4,12)|319,628|16|109,366|49|26|
|(0,7),(2,10),(5,12)|332,316|17|106,970|47|25|
|Total|906,137|46|337,918|193|101|

All chunks are consecutive disjoint pieces of an exhaustive stream. Their sums equal the independent count for each graph. Chunking may weaken propagation but cannot omit any mask.

Exactly105 pair variables are generated dynamically for fifteen hull sites. Chosen diameter edges are rank9, full-mask d-edges rank8, every other pair has upper bound7. The hull need not realize every global rank. All ten top-four-gap chambers are checked, with strict palette perturbation covering their boundaries.

The global counterexample circle cap9 is an explicit dependency at commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md). Fixed equal diagonals and equal opposite sides force cyclic quadrilaterals; circle blocks merge only across at least three distinct hull sites. A block of at least ten is rejected by that counterexample theorem, not by a purported general circular-set bound.

Grouped propagation fixes mask intersections, permits their unions, removes unsupported masks and follows both split branches without a node cutoff. Surviving singleton masks are unresolved, not excluded. The193 surviving chamber rows deduplicate to101 full masks, separately within each diameter graph. `terminal-inputs.json` records all101 inputs exactly. Each terminal fixes its whole mask and branches over every remaining rank interval. A complete unexcluded word remains unresolved. There is no node budget.

Every terminal closes all ten chambers:1010 chambers in11,360 visits. Reversing rank-value order independently traverses the full trees and also closes all1010 chambers in11,360 visits. This second order is a traversal check, not a separate geometric implementation. These terminal proofs exclude all193 grouped residuals.

## Scope and replay

The direct result here is the all-step-seven separated matching exclusion. Together with the companion step-six proof it excludes precisely all seven separated three-edge matching types. The other116 generic three-diameter types are not claimed excluded.

Run `python verify.py`. It recreates the140 endpoint sets, matches seven geometric shapes and the three selected ones against the123 generic graphs, runs independent JavaScript counts, regenerates all906,137 masks in46 bounded chunks, compares every grouped receipt and exact residual, derives the101 terminal inputs, and replays both complete terminal orders. Temporary files are cleaned. At most20,000 masks are materialized at once.

Fourteen required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not a Lean formalization.
