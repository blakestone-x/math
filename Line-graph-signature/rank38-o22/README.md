# Rank 38: the ordinary order-22 row

Let K be a simple connected bridgeless cubic seed on 22 ordinary vertices with ordinary girth at least six. Subdivide any 26 distinct links once. Then the resulting rank-38 unit graph has an 18-edge acyclic matching.

There are 33 seed links, hence exactly seven unmarked. Use the [complete 385-seed census and independently verified geometry](../rank36-o22/publication.md). It checks every one of the 4,665 ordinary hexagons is induced, has six distinct exterior ports and connected exterior. For a seed with H hexagons, the [explicit incidence table](top7-certificates.tsv) bounds the number of hexagon side incidences carried by any seven links by the sum of the seven largest individual counts. On all 385 seeds this number is strictly less than 3H; the tightest row has 11 versus 12. Thus some hexagon uses at most two unmarked links, so at least four of its sides are marked.

The [pure hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) permits arbitrary marked spokes and drops the represented rank from 38 to 36. The [constructive rank-36 result](../rank-thirty-six-exact-max.md) gives 17 acyclic edges in the child, then restoring the marked ring gains one. This covers every marking without any residual witness search.

Run `python3 incidence38.py | diff -u top7-certificates.tsv -` to recompute the direct per-seed inequalities. The geometry has the same canonical SHA-256 as the independently checked rank-36 file. Both candidate-free counting paths also gave zero residuals, and an independent top-seven recomputation confirmed all 385 rows. This does not claim the unrestricted rank-38 maximum is exact.
