# Rank 92: ordinary orders 92 through 106

Let K be simple, connected, bridgeless and cubic of ordinary girth at least six, with even ordinary order O in the range 92–106. Subdivide any R=91−O/2 distinct edges once. The resulting unit graph has at least **45** acyclic matching edges, using the [constructive rank-90 theorem](../rank-ninety-exact-max.md) for rank-two transfers.

The inherited bare-hexagon transfer handles any ordinary hexagon without subdivisions. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle and all positive reached excess. It remains to consider zero excess at decorated girth at least seven.

## Exact zero-excess ledger

Follow the [rank-90 grouped recurrence](../rank90-o90-o104/README.md#exact-zero-excess-ledger). Choose a maximum matching maximizing ordinary exposure t. At zero excess the deficiency is t, congruent to R modulo two, with t≤floor(R/3). The exposed ordinary set S is independent, every unit is matched, and K−S has no singleton. An ordinary component has order o, K-boundary b and retained-unit count s, which sum to O−t, 3t, R. Its matching quotient has n=(o+s)/2, m=(2o+s−b)/2 and factor a=4n−m−1. A tree keeps all its pairs. Other components use the strongest of AMT, the [uniform literal score](../linear-high-order-bound/README.md) ceil(5(a+1)/19) except for singleton and square, and the available strict size-specific literal results. Different shores have no retained cross-links.

The verifier uses the same necessary parity, connectedness, maximum degree, cut/order, Mantel and t≤5 small-shore constraints as its predecessor. It keeps boundary sizes nondecreasing, counting tied choices in order, via grouped lookups by b and o. A shore exhausting the remaining cut budget must exhaust the other budgets, so direct terminal lookup is equivalent to recursion. The component-count cap follows automatically at t≥2 since b≥2, and when t≤1 the quotient is connected.

Use the [new a159–163 scores of 45](../rank92-literal-159-163/README.md) and the independent [a164–166 scores](../rank92-o108-o122/README.md#strict-literal-factors-164-through-166). At factors 167 and above the uniform literal theorem gives 45. The order-sensitive a25 repair remains restricted to n≥10. The limiting O92 allocations at t=7,9,11,13,15 consist of respectively three, four, five, six, or seven small factor-11 unicyclic shores plus one large factor 126,115,104,93,82. The new toolkit supplies 36,33,30,27,24 on those large shores. The checker retains all other necessary profiles too.

All **59** rows have minimum 45 across **14,352,210,450,392** ordered arithmetic allocations. Run `node verify.js | diff -u replay.txt -`; `node verify.js 92` restricts the verification to one order. There is no ambient host or full marking census.
