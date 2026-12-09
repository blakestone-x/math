# Rank 82: ordinary orders 82 through 96

Let K be a simple connected bridgeless cubic graph of girth at least six and even ordinary order O in the range 82–96. Subdivide any R = 81 − O/2 distinct edges once. The resulting unit graph has at least **40** acyclic matching edges, using the [constructive rank-80 theorem](../rank-eighty-exact-max.md) for the two-rank transfers.

The inherited bare-hexagon transfer handles any ordinary hexagon with no subdivisions. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any ordinary cycle with all its links marked, and hence any positive reached excess. We may therefore assume the decorated graph has girth at least seven and that the reached excess is zero.

## Exact zero-excess ledger

Use the [same shore framework as at rank 80](../rank80-o80-o96/README.md#exact-zero-excess-ledger). Choose a maximum matching with the largest ordinary exposure t. At zero excess the deficiency is t, with t ≡ R (mod 2) and t≤floor(R/3). Its set S of exposed ordinaries is independent, all units are matched, and K−S has no singleton component. Each ordinary component contributes a triple (o,b,s), its order, K-boundary size and retained-unit count. The three total budgets are O−t, 3t and R. Its quotient has n=(o+s)/2 vertices and m=(2o+s−b)/2 edges, and factor a=4n−m−1. Tree components contribute all their pairs. Other components use the best of AMT, the [uniform literal score](../linear-high-order-bound/README.md) ceil(5(a+1)/19) (except singleton and square, which supply one and three), and applicable earlier strict literal scores. Distinct shores have no retained cross-links, so literal witness sizes add.

The checker keeps the inherited necessary parity, degree, connectedness, ordinary cut/order, Mantel, and small-shore exclusions for t≤5. It sorts boundary sizes b without identifying tied component choices. At t≥2 the cap floor(3t/2) on component count is already enforced by b≥2 and total 3t. At t≤1 the quotient is connected. No ambient graph or marking enumeration is used.

Use the [new strict a141–145 factors and the smaller a32, a43, a65 and a116 scores](../rank82-literal-141-145/README.md), and the independent [a146 and a147 scores](../rank82-o98-o106/README.md#strict-literal-factors-146-and-147). At a≥148 the uniform literal theorem already gives 40. The old [factor-25 improvement](../rank78-literal-134-139/README.md#factor-25-at-order-at-least-10) remains restricted to quotient orders n≥10. The small new factors repair the disconnected subprofiles at the low end of this band; the checker retains all the necessary possibilities, including components to which no new literal score applies.

All **52** exact rows have minimum 40, across **433,654,676,534** ordered integer allocations. Replay with `node verify.js | diff -u replay.txt -`. To check just one ordinary order, pass it as an argument, e.g. `node verify.js 82`.
