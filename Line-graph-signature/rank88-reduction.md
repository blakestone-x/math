# Rank 88: structural reduction

Apply the even-rank [structural reduction](rank56-reduction.md) with the [constructive rank-86 theorem](rank-eighty-six-exact-max.md). The cubic expansion has 174 vertices. Even/even bridge splits give signature at most 44; the remaining non-loop-leaf bridge cases use coherent matchings from lower even loop-completed blocks. The loop-only case reduces to a simple connected bridgeless unit graph with \(O+2R=174\). If \(O=0\), take 43 pairs along 86 consecutive vertices of \(C_{87}\). Long chains and nonsimple ordinary seeds use the inherited rank-86 reductions.

A simple cubic seed has \(R=87-O/2\), so \(R\le3O/2\) gives even \(44\le O\le174\). Smaller-rank transfers and ordinary-order induction absorb the lower-girth cases as before. Bare hexagons and positive reached marked excess use the rank-two transfers where needed.

The [linear high-mark transfer theorem](linear-high-mark-band.md) covers \(O\le80\), since \(R\ge47,\ 18R\ge846>10r-45=835\). The [linear high-order theorem](linear-high-order-bound/README.md) covers \(O\ge118\), since \(R\le28,\ 5R\le140<r+56=144\). Both use constructive rank 86. The [exact theorem's table](rank-eighty-eight-exact-max.md) covers all intervening ordinary orders, with 43 matching pairs giving signature at most \(88-1-43=44\).
