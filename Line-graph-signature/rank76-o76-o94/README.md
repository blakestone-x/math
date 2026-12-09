# Rank 76: ordinary orders 76 through 94

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six and even ordinary order O between 76 and 94. Subdivide any R=75−O/2 distinct links once. The resulting unit graph U has at least **37** acyclic matching edges, conditional on the [constructive rank-74 theorem](../rank-seventy-four-exact-max.md), which supplies 36 in the lower-rank transfers.

The inherited bare-hexagon transfer handles any bare ordinary hexagon. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle, and hence every positive reached excess. The remaining decorated graph has girth at least seven.

## Zero-excess shore ledger

Use the [rank-74 zero-excess framework](../rank74-o74-o90/README.md#zero-excess-ledger). Choose a maximum matching maximizing its ordinary exposure t; at zero excess the deficiency is d=t, of parity R and at most floor(R/3). The exposed set S is independent, all units are matched, and K−S has no singleton component. For each connected ordinary shore record order o, K-boundary b and retained units s, with sums O−t,3t,R. Its matching quotient has n=(o+s)/2, m=(2o+s−b)/2 and factor a=4n−m−1. A tree gives all n pairs. Other shores use the best of AMT, Shi–Xu and applicable earlier literal scores. Distinct shores have no retained cross-links. Use the same necessary degree, parity, cut/order, Mantel and connectedness tests and the proved small-ordinary-shore exclusions for t≤5. The precomputed integer options and widened memo keys preserve all necessary profiles.

The [strict a131–136 literal factors](../rank76-literal-131-136/README.md#strict-literal-factors-131-through-136) give 37 in the connected and remaining larger-factor rows. Their proof handles the a131 twelve-square necklace and reduces the separate saturated four-low cactus endpoint to a fixed two-port theta with 73 exact literal layouts. Factor 137 already gives 37 by Shi–Xu.

## Last two one-pair profiles

Before the final small upgrades, only O76,t7 and O76,t9 were one pair short. The following are their four unordered arithmetic allocations, in (o,b,s) notation:
- At t7: two (6,6,2), one (7,7,1) and (50,2,32); or three (6,6,2) and (51,3,31). The three small unicycles have factor 11, and the large shore has factor 98.
- At t9: three (6,6,2), one (7,7,1) and (42,2,30); or four (6,6,2) and (43,3,29). The four small unicycles have factor 11, and the large shore has factor 87.

The [strict factor-87 and factor-98 upgrades](../rank76-literal-small/README.md) give 25 and 28 respectively, which suffice in these rows. Their exceptional subcubic endpoint geometries are eight- and nine-square necklaces, plus a one-low or three-low singleton cross as appropriate. No ambient graph or marking census is required. These shore profiles are integer possibilities, not assertions of realization by an ambient graph.

The exact verifier counts **60,339,821,263** ordered arithmetic allocations across 58 rows, preserving tied-cut order, with every certificate minimum 37. Run `node verify.js | diff -u replay.txt -`. For isolated replay of an ordinary-order block, use `node verify.js 76` (or another allowed order).
