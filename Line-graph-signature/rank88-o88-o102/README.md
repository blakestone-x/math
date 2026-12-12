# Rank 88: ordinary orders 88 through 102

Let K be simple, connected, bridgeless and cubic of ordinary girth at least six, with even ordinary order O in the range 88–102. Subdivide any R = 87 − O/2 distinct edges once. The resulting unit graph has at least **43** acyclic matching edges, using the [constructive rank-86 theorem](../rank-eighty-six-exact-max.md) for the inherited two-rank transfers.

The bare-hexagon transfer deals with any ordinary hexagon without subdivisions. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) deals with any fully marked ordinary cycle, and hence all positive reached excess. The remaining graph has decorated girth at least seven and zero excess.

## Exact zero-excess ledger

Follow the [rank-86 grouped shore ledger](../rank86-o86-o100/README.md#exact-zero-excess-ledger). Choose a maximum matching maximizing ordinary exposure t. At zero excess its deficiency is t, with t congruent to R modulo two and at most floor(R/3). The exposed ordinary set S is independent, every unit is matched, and K−S has no singleton. An ordinary component is represented by its order o, K-boundary b and retained-unit count s, with sums O−t, 3t, R. Its quotient has n=(o+s)/2 vertices and m=(2o+s−b)/2 edges, with factor a=4n−m−1. Trees contribute all their pairs. On the other shores take the best of AMT, the [uniform literal bound](../linear-high-order-bound/README.md) ceil(5(a+1)/19) except for singleton and square, and the proved strict literal scores. Distinct shores have no retained cross edges.

The integer checks preserve the same necessary parity, connectedness, degree, cut/order and Mantel restrictions, and the proved small-shore screens for t≤5. The grouped verifier keeps identical ordered allocations with boundary sizes nondecreasing. If a shore uses the full remaining boundary budget it must also exhaust the remaining order and units; this is a direct terminal lookup, not a new restriction. At t≥2 each shore uses at least two boundary units; at t≤1 the quotient is connected.

The [new literal toolkit](../rank88-literal-152-155/README.md) proves 43 at a152–155, while the independent [factors 156–158](../rank88-o104-o116/README.md#strict-literal-factors-156-through-158) cover the next three factors. At a≥159 the uniform literal theorem already gives 43. The order-sensitive factor-25 score retains its n≥10 restriction. The new smaller scores repair the limiting O88 profiles at t=7,9,11,13: factors 119,108,97,86 give respectively 34,31,28,25, while three, four, five, or six factor-11 unicyclic shores give three pairs each. The proof retains every other necessary arithmetic allocation too.

All **56** rows have minimum 43 across **3,579,341,990,004** ordered arithmetic allocations. Run `node verify.js | diff -u replay.txt -`; `node verify.js 88` restricts to one ordinary order. The checker enumerates no ambient hosts or full markings.
