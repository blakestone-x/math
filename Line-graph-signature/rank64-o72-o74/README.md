# Rank 64: ordinary orders 72 and 74

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six. Subdivide 27 distinct links at order 72, or 26 at order 74. The resulting unit graph U admits at least **31** acyclic matching edges, conditional on the [constructive rank-62 theorem](../rank-sixty-two-exact-max.md), which supplies 30 in the lower-rank transfers.

The inherited bare-hexagon transfer handles any bare ordinary hexagon. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle and therefore all positive-reached-excess cases. The remaining decorated graph has girth at least seven.

## Strict literal factors 112 through 114

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four, with its literal expansion: a simple subcubic graph of girth at least seven with a perfect matching whose pair contraction gives Q. For each a=4n(Q)−m(Q)−1 in {112,113,114}, the literal expansion has at least **31** acyclic matching edges.

Use the [rank-62 bridge, cut and degree-four peel procedure](../rank62-o70-o72/README.md#strict-literal-factors-108-through-110), with the inherited literal scores through a110, omitting a100. At a bridge our exact factor table has no residuals. At a degree-four cut vertex x, the two sides meet x twice apiece; separate literal witnesses gluing with x omitted, or the two actual Shi–Xu forests containing x, settle all cases except a112 with cut factors (11,100). The factor-11 side is a square by the degree and Mantel bounds. Omit one of x's two neighbors on the square and take the three remaining pairs along a path. Include x on the larger side, increasing its factor from 100 to 102 and obtaining 28 acyclic matching edges by that earlier strict literal. The square path then attaches at most once, giving 31. This step does not invoke a strict factor 100.

The final bridgeless subcubic branch has n between ceil((a+1)/3) and floor(2(a+1)/5), and cycle rank 3n−a. The same original triangle-free subcubic block recurrence as in rank 62 gives, in increasing order of n, 37,35,33,31,31,31,31,31 for a112; 37,36,34,32,31,31,31,31 for a113; and 37,35,33,32,32,31,31,31 for a114. No strengthened block recurrence is needed.

## Ordinary zero-excess ledger

Use the [rank-62 zero-excess framework](../rank62-o70-o72/README.md#ordinary-zero-excess-ledger), with R=63−O/2. The maximum matching is chosen to maximize its ordinary exposure t, and at zero excess d=t, with parity R and d≤floor(R/3). The exposed set S is independent, all units are matched, and K−S has no singleton by the preceding augmentation argument. The necessary shore coordinates (o,b,s) sum to O−t,3t,R, and the matching quotient has n=(o+s)/2, m=(2o+s−b)/2, a=4n−m−1. Tree shores score their full size; other shores take the best of Alon–Mubayi–Thomas, Shi–Xu and inherited applicable literal scores. The top-level quotient at t=0 uses b=0, while K−S remains connected at t=1 by bridgeless cubicity. Witnesses in different shores do not interact.

The only new strict factors used are 112–114. Factor 115 already gives 31 by Shi–Xu. Factor 111 never needs a strict score at these orders: it is not the factor of a connected whole quotient and a component of factor 111 plus any other component already gives at least 30+1. Neither optional a100 nor a104/a107 is in the verifier.

The exact verifier checks all three factor rows and **243,504,067** ordered integer allocations in the ten ordinary rows, each with minimum 31. Tied cuts can appear in either order; these are integer tuples, not a census of hosts or markings. Run `node verify.js | diff -u replay.txt -`.
