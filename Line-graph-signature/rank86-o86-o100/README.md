# Rank 86: ordinary orders 86 through 100

Let K be a simple connected bridgeless cubic graph of girth at least six and even ordinary order O in the range 86–100. Subdivide any R=85−O/2 distinct edges once. The resulting unit graph has at least **42** acyclic matching edges, using the [constructive rank-84 theorem](../rank-eighty-four-exact-max.md) in the inherited two-rank transfers.

The bare-hexagon transfer handles any ordinary hexagon without subdivisions. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle, and hence all positive reached excess. The remaining decorated graph has girth at least seven and zero excess.

## Exact zero-excess ledger

Use the [rank-84 shore normalization](../rank84-o84-o98/README.md#exact-zero-excess-ledger). Choose a maximum matching maximizing the ordinary exposure t. At zero excess the deficiency is t, with t≡R (mod 2) and t≤floor(R/3). The exposed ordinary set S is independent, every unit is matched, and K−S has no singleton. An ordinary component is recorded by (o,b,s): order, K-boundary size and retained-unit count, globally summing to O−t, 3t, R. Its matching quotient has n=(o+s)/2, m=(2o+s−b)/2 and factor a=4n−m−1. A tree contributes every pair; other shores use the best of AMT, the [uniform literal component bound](../linear-high-order-bound/README.md) ceil(5(a+1)/19) except for singleton and square, and the proved strict literal scores. Distinct shores have no retained cross-links.

The proof uses precisely the same necessary parity, connectedness, degree, cut/order, Mantel and t≤5 small-shore screens as rank 84. The verifier groups possible choices by b and o and counts the same ordered profiles, with only the boundary sizes required to be nondecreasing. For t≥2 the cap floor(3t/2) follows because each shore consumes at least two boundary units; for t≤1 the quotient is connected. If the next shore uses the entire residual boundary budget it must also use the entire residual order and unit budgets, so a direct terminal lookup suffices. This is equivalent to the usual recurrence.

Use the [new a148–152 scores of 42](../rank86-literal-148-152/README.md#strict-literal-factors-148-through-152) and the independent [a153/154 scores](../rank86-o102-o112/README.md#strict-literal-factors-153-and-154). At factors 155 and higher the uniform literal theorem already gives 42. The old a25 repair retains the n≥10 restriction. The same toolkit improves a123 to 35, resolving the limiting O86, t6 profile: a tree with one pair, two unicyclic factor-11 shores with three pairs apiece, and a factor-123 complementary shore. All other necessary profiles are retained in the checker too.

All **55** rows have minimum 42, across **1,776,613,337,210** ordered arithmetic allocations. Run `node verify.js | diff -u replay.txt -` or `node verify.js 86` to verify one ordinary order. No ambient graphs or full markings are enumerated.
