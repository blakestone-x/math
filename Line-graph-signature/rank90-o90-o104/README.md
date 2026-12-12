# Rank 90: ordinary orders 90 through 104

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six and even ordinary order O from 90 to 104. Subdivide any R=89−O/2 distinct links once. The resulting graph has at least **44** acyclic matching edges, using the [constructive rank-88 theorem](../rank-eighty-eight-exact-max.md) for the inherited two-rank transfers.

The bare-hexagon transfer handles any ordinary hexagon without subdivisions. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle, and hence all positive reached excess. The remaining graph has decorated girth at least seven and zero excess.

## Exact zero-excess ledger

Use the [rank-88 grouped shore recurrence](../rank88-o88-o102/README.md#exact-zero-excess-ledger). Choose a maximum matching maximizing ordinary exposure t. At zero excess its deficiency is t, of parity R with t≤floor(R/3). The exposed ordinary set S is independent, every unit is matched, and K−S has no singleton. For each ordinary component use its order o, ordinary K-boundary b, and retained-unit count s with sums O−t,3t,R. Its matching quotient has n=(o+s)/2, m=(2o+s−b)/2, and factor a=4n−m−1. Trees keep all pairs. Other shores use the best of AMT, the [uniform literal score](../linear-high-order-bound/README.md) ceil(5(a+1)/19) except at singleton and square, and the applicable strict literal scores. There are no surviving cross edges between distinct shores.

The verifier uses the inherited necessary parity, connectedness, degree, cut/order, Mantel and t≤5 small-shore screens. It groups feasible choices by b and then o, counting ordered choices with boundary sizes nondecreasing. When choosing the last available boundary budget, a shore must exhaust both other budgets as well; the grouped recurrence uses a direct terminal lookup. The component-count limit follows from b≥2 when t≥2, and t≤1 is the connected case.

The [new toolkit](../rank90-literal-155-159/README.md) gives 44 at factors 155–159; the independent [factors 160–162](../rank90-o106-o118/README.md#strict-literal-factors-160-through-162) cover the next three, and the uniform bound covers 163 and higher. The smaller upgrades a50→15 and a68→20, plus the separate [a130→37](../rank90-literal-130/README.md#strict-literal-factor-130), resolve the limiting O90 allocations at t=6,8,10,12,14. The order-sensitive factor-25 score still applies only at quotient order n≥10. All other necessary allocations are retained as well.

All **57** rows have minimum 44 across **6,417,607,245,799** ordered integer allocations. Run `node verify.js | diff -u replay.txt -`; `node verify.js 90` restricts to one ordinary order. There is no ambient graph or marking census.
