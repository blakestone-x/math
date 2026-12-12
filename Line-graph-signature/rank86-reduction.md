# Rank 86: structural reduction

Apply the even-rank [structural reduction](rank56-reduction.md) with the [constructive rank-84 theorem](rank-eighty-four-exact-max.md). The cubic expansion has 170 vertices. Even/even bridge splits give signature at most 43, and the other non-loop-leaf bridge cases use coherent matchings from lower even loop-completed blocks. The loop-only case reduces to a simple connected bridgeless unit graph with \(O+2R=170\). For \(O=0\), take 42 pairs along 84 consecutive vertices of \(C_{85}\). Long chains and nonsimple ordinary seeds use the inherited rank-84 reductions.

A simple cubic seed has \(R=85-O/2\), so \(R\le3O/2\) gives even \(44\le O\le170\). Lower-girth transfers invoke rank 84 or absorb sterile triangles at fixed represented rank and strictly smaller ordinary order; induction leaves ordinary girth at least six. Bare hexagons and positive reached excess are handled by rank-two transfers where needed.

At \(O\le78\) one has \(R\ge46,\ 18R\ge828>10r-45=815\), so the [linear high-mark transfer theorem](linear-high-mark-band.md) applies. At \(O\ge114\), \(R\le28\) and \(5R\le140<r+56=142\), so the [linear high-order bound](linear-high-order-bound/README.md) applies. Both use constructive rank 84. The [ordinary table](rank-eighty-six-exact-max.md) covers all intervening orders. Its 42 acyclic matching pairs give signature at most \(86-1-42=43\).
