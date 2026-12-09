# Rank 82: structural reduction

Use the even-rank [structural reduction](rank56-reduction.md) with the [constructive rank-80 theorem](rank-eighty-exact-max.md). The cubic expansion has 162 vertices. Even/even bridge splits give signature at most 41; the remaining non-loop-leaf cases use coherent matchings from lower even loop-completed blocks. The loop-only case reduces to a simple connected bridgeless unit graph with \(O+2R=162\). For \(O=0\), take 40 acyclic pairs along 80 consecutive vertices of \(C_{81}\). Long chains and nonsimple seeds use the inherited rank-80 reductions.

For a simple cubic seed \(R=81-O/2\), so \(R\le3O/2\) gives even \(42\le O\le162\). Lower-girth transfers use rank 80 or sterile-triangle absorption at fixed rank and smaller ordinary order. Induction on ordinary order leaves ordinary girth at least six. Bare hexagons and positive reached excess are handled by the inherited rank-two transfers where needed in the unit rows.

For \(O\le70\), \(R-O/2=81-O\ge11\) and the [analytic cactus theorem](rank64-o60/README.md) applies. At \(O\ge108\), \(R\le27\) gives \(5R\le135<82+56\); the [uniform linear theorem](linear-high-order-bound/README.md) applies with the constructive rank-80 input. The remaining orders appear in the [table](rank-eighty-two-exact-max.md). Lifting 40 pairs yields signature at most \(82-1-40=41\).
