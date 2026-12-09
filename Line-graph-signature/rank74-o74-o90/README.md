# Rank 74: ordinary orders 74 through 90

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six and even ordinary order O between 74 and 90. Subdivide any R=73−O/2 distinct links once. The resulting unit graph U has at least **36** acyclic matching edges.

Use the verified [constructive rank-72 theorem](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank-seventy-two-exact-max.md), giving 35 in the lower-rank transfers. The inherited bare-hexagon transfer handles any bare ordinary hexagon. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle and therefore any positive reached excess. The remaining decorated graph has girth at least seven.

## Zero-excess ledger

Use the [rank-72 framework](../rank72-o72-o86/README.md#zero-excess-shore-ledger). In a maximum matching maximizing its number of exposed ordinary vertices t, zero excess gives deficiency d=t, with parity R and d≤floor(R/3). The exposed set S is independent, no unit is exposed, and K−S has no singleton component. The ordinary shore coordinates (o,b,s) are order, K-boundary and retained units, with sums O−t,3t,R. The matching-pair quotient has n=(o+s)/2, m=(2o+s−b)/2 and a=4n−m−1. Ordinary trees give their full n, and the other shores use the best of AMT, Shi–Xu and applicable strict literal matching scores. Separate shore witnesses do not interact. The ordinary cut/order bounds, integrality, quotient degree/Mantel limits, and exclusions of small trees and cyclic shores at t=2–5 are exactly those of the prior framework. The exact memo precomputation and widened keys preserve all necessary profiles.

## New factor and geometry inputs

The [stronger a127–129 scores](../rank74-literal-127-129/README.md), including their earlier small upgrades, supply the missing size in connected low-order rows: for example O74,t0 has a127, O76,t1 and O78,t0 have a128, and O80,t1 and O82,t0 have a129. Their proof extends the singleton-cross technique to as many as three degree-two vertices after suppression. The [a130–133 toolkit](../rank74-literal-130-133/README.md#strict-literal-factors-130-through-133) covers those larger intermediate scores. Factor 134 already gives 36 from Shi–Xu.

Before the last small upgrades, precisely the O74,t2/t4/t6/t10 rows were one short. Their deficient integer profiles were:
* **t2:** two a25 shores with one a76 shore, or one each of a25, a43 and a58.
* **t4:** one unmarked eight-ordinary unicyclic shore (o,b,s)=(8,8,0), of factor 11, plus two factor-58 shores.
* **t6:** two (6,6,2) factor-11 unicycles, two (16,2,6) factor-25 shores, and one (24,2,20) factor-54 shore.
* **t10:** four factor-11 unicycles of ordinary orders six or seven, plus an a25 shore and an a58 shore.

The [smaller-factor toolkit](../rank74-literal-small/README.md) upgrades a54→16, a58→17 and a76→22, settling each of these profiles. Its two exceptional subcubic endpoint shapes are analytically reduced to circular necklaces of five or seven squares. A single new literal matching edge on a connector adds one beyond three per square, while an omitted port on another square breaks the only macro-cycle. Neither this geometry nor the ordinary ledger assumes a strict factor 25. All displayed shore profiles are integer possibilities, not claims of realization by an ambient graph.

The exact verifier counts **27,089,196,364** ordered integer allocations across 52 rows, with all certificate minima 36. These are arithmetic allocations, not host graphs or marking layouts; equal cuts retain order. Run `node verify.js | diff -u replay.txt -`. For a shorter independent replay, `node verify.js 74` (or another allowed order) prints its corresponding block only.
