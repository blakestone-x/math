# Rank 58: ordinary order 68

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six, on 68 ordinary vertices. Subdivide any 23 distinct links once. The resulting unit graph U has at least **28** acyclic matching edges.

Use the [constructive rank-56 theorem](../rank-fifty-six-exact-max.md), giving 27 pairs. The inherited bare-hexagon transfer handles a bare ordinary hexagon, and the [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle, hence every positive-reached-excess case. In the remaining cases the decorated girth is at least seven.

Use the [rank-56 zero-excess quotient ledger](../rank56-o62-o66/README.md) with O=68, R=23. For a maximum matching maximizing its number t of exposed ordinary vertices, the zero-excess condition gives deficiency d=t with parity R and d≤floor(R/3). Thus t is 1, 3, 5 or 7. The exposed set S is independent, all units are matched, and no component of K−S is an ordinary singleton. For each such component allocate its ordinary order o, K-cut b, and retained units s. Their totals are 68−t, 3t and 23. The quotient has n=(o+s)/2, m=(2o+s−b)/2, and factor a=4n−m−1. The score is full size n for trees, otherwise the best of Alon–Mubayi–Thomas, Shi–Xu, and the prior strict literal matching scores. All positivity, parity, cut/order, quotient degree, Mantel and component-count filters are exactly those of the preceding ledger. Literal scores can rematch the actual girth-at-least-seven expansion, and different shore witnesses have no surviving cross-edge.

The sole new input is the [rank-58 high-order literal factor **102→28**](../rank58-o70-o80/README.md#the-a101-and-a102-improvements). In particular, at t=1 the quotient is connected with (n,m,a)=(45,77,102). No strict factor 100 or 101, no optional factor 96, and no new local motifs are required.

The exact integer verifier examines 8,572,181 allocations over these four rows, counting tied-cut orders separately. Each row has certificate minimum 28. This is an arithmetic ledger, not a census of graphs or markings. Run `node verify.js | diff -u replay.txt -`.
