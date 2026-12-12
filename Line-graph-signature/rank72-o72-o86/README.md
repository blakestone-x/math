# Rank 72: ordinary orders 72 through 86

Let K be a simple connected bridgeless cubic graph of ordinary girth at least six with even ordinary order O from 72 through 86. Subdivide any R=71−O/2 distinct links once. The resulting unit graph U has at least **35** acyclic matching edges.

Use the verified [constructive rank-70 theorem](https://github.com/blakestone-x/math/blob/c39fbceb73cb68140acbaa117a9207f35d652af8/Line-graph-signature/rank-seventy-exact-max.md), giving 34 pairs. The inherited bare-hexagon transfer handles a bare ordinary hexagon. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any fully marked ordinary cycle and therefore every positive-reached-excess case. The remaining decorated graph has girth at least seven.

## Zero-excess shore ledger

Use the [rank-70 ordinary ledger](../rank70-o72-o82/README.md#zero-excess-ledger). Take a maximum matching maximizing its ordinary exposure t. At zero excess the deficiency d=t has parity R and d≤floor(R/3). The exposed set S is independent, all units are matched, and K−S has no singleton component. Each connected ordinary shore has order o, K-boundary b and s locally retained units; their totals are O−t,3t,R. The matching-pair quotient has n=(o+s)/2, m=(2o+s−b)/2 and literal factor a=4n−m−1. Keep all n for a tree. For the other shores take the best of Alon–Mubayi–Thomas, Shi–Xu and valid strict literal matching scores. Different shores have no retained cross-links. The prior parity, boundary, degree and Mantel filters apply. We also use exactly the same small exclusions proved in the preceding ordinary ledger: no two- or three-ordinary tree for t=2 or 3, no cyclic shore on at most eight ordinaires for t=3, and no cyclic shore on at most seven ordinaires for t=4 or 5.

The whole connected quotient needs more than the former 34-pair literal guarantee at factor 124 (including O72,t1 and O74,t0) and at factor 125 (including O76,t1 and O78,t0). The [strengthened 124/125 factor proof](../rank72-literal-124-125/README.md) supplies 35 there. Its score-aware literal cap and cubic/one-low/two-low singleton crosses avoid any enumeration of those subcubic quotient endpoints. The [126–129 toolkit](../rank72-literal-126-129/README.md#strict-literal-factors-126-through-129) handles the larger intermediate factors, while factor 130 already gives 35 from Shi–Xu.

## Exact residual geometry

In the first ledger with the 124–129 scores and their smaller dependencies, several profiles were a pair short. The [smaller literal rounding factors](../rank72-literal-small/README.md) upgrade 36,47,51,62,69,73,80,84,91. These eliminate every residual. No strict factor 25 is used or claimed.

After the upgrades through 80 there were exactly four unordered deficit profiles, all at O72. At t3 they were (o,b,s)=(11,5,1)+(16,2,6)+(42,2,28), or (11,5,1)+(22,2,2)+(36,2,32): the shore of rank four on eleven ordinaries contributes factor 14, and the companion factors are 25 and 84. Thus a84→24 supplies the missing pair. At t7 the two deficits had tiny factor-11 unicycles: either two (6,6,2) and one (7,7,1) plus (46,2,30), or three (6,6,2) plus (47,3,29). The large shore in both cases has factor 91; a91→26 suffices. These are permitted arithmetic profiles, not assertions that those graphs occur.

The exact checker uses widened 64/32-radix memo keys, and counts **11,303,532,556** ordered integer allocations across 45 rows, retaining tied-cut order. All rows certify at least 35. This is a bounded integer ledger, not a graph or marking census. Run `node verify.js | diff -u replay.txt -`.
