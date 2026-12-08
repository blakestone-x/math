# Complete opposite-center k1 projected count

In the [pinned two-sterile-triangle square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), this counts the **4,661** types with exactly one surviving square and with both selected core centers opposite exterior neighbors of that square. The ordinary order is 22, the cyclically-four cubic core has order 18 and girth four, and exactly six eligible links are subdivided once. Triangle interiors and spokes are ineligible. This package is a count, not a witness search, and excludes the other k1 geometry and k2.

| Stage | Markings |
| --- | ---: |
| Raw cardinality, not scanned | 252,924,504 |
| After square gate | 51,322,271 |
| After clean pentagon | 2,909,141 |
| Discharged by old clean hexagon chart | 2,832,371 |
| Discharged by pure clean hexagon rule | 33,285 |
| Direct obligations not attempted | **43,485** |

There are 3,878 types with post-pentagon masks and 2,145 with direct obligations, at most 424 on a type. The known local transfers fully discharge 2,516 whole types. Post-pentagon-active types include 3,450 with a clean hexagon and 7,903 clean hex incidences. Outside this count: the one-center k1 geometry, exactly 116,216 types / 110,480 active / 190,408,657 post-pentagon.

## Proof and checks

The sibling exact selector matches the original orbit rows for both centers on opposite exterior neighbors; the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) supplies exact cores. The surviving square avoids the centers, since contraction would otherwise shorten it below core girth four. The distinct exterior neighbors and connected exterior give the geometry for the [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md): delete four eligible interior links and one conflict pair of opposite eligible spokes, leaving choose(17,6)-choose(15,4)=11,011 post-square per type. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gives exact additional conflict pairs. Recompute each pre-hex count, including zero rows, and enumerate its independent sets of six links, increasing index and deleting conflict neighbors.

A clean induced expanded hexagon cannot enter a triangle: one internal triangle edge gives duplicate outside neighbors and two give a chord. Its exact projected counterpart is an induced core hexagon avoiding the centers, with connected exterior and all repeated exterior core neighbors at selected centers (whose triangle ports separate the incidences). Apply the [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) first, matching internal marks exactly and allowing extra marked spokes. Use the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) after old-chart misses. These are exact local tests; no new square-plus-triangles transfer is assumed, no full raw scan, actual expansions or witness search.

## Exact replay

32 contiguous intervals have endpoints floor(j*4661/32). Four SHA-bound prior count receipts j=0,8,16,24 are read-only; 28 remaining run sequentially. Verify every original row and interval SHA, exact block totals, independent receipt fold and complete partition. Hard maxima: 146 rows, 137 post-pentagon-active types, 151,612 visits/block, 11,011 visits/type, one million DP calls/block; 180 MiB / 40 CPU / 50 wall per process. Observed final replay 0.768 seconds after compilation. Exact future direct maxima 2,890 obligations/block, 81 active direct types/block, 424 direct/type; not attempted here.

Use cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 and sibling exactone-k1-opposite-selector-final.txt SHA-256 54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_opposite_hex_rest.cpp -o count_o22_t2_squarecore_exactone_k1_opposite_hex_rest
(ulimit -Sv 184320; python3 run_exactone_k1_opposite_hex_rest.py cores.txt exactone-k1-opposite-selector-final.txt frozen-four fresh-empty-dir ./count_o22_t2_squarecore_exactone_k1_opposite_hex_rest > exactone-k1-opposite-hex-full-final.txt)
```

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k1_opposite_hex_rest.cpp | ca13ce2c8cc13363f9c413e7b1a1c4b54443cc9f9e4233cd62a1932b9cc250c9 |
| run_exactone_k1_opposite_hex_rest.py | 251c79c5f7fba41bda8cde41b35b410acc764cf2ab1ec0dfdde3678d972371a2 |
| exactone-k1-opposite-hex-full-final.txt | 3c735729f616ce466ecdc2a9ca729db18916daffe64da0c32438c4542b40c93d |
| Frozen block 0 | caae3e92b248f9ab4d4253d9014be825b24e327450daba6d2d0d18c6a0f95c02 |
| Frozen block 8 | 71c700be4b2cd52ef3a8baaf5f01ad9e48a5db2d12759e76c800cd6752e29ce5 |
| Frozen block 16 | 71faa747e2db78201aa7496a3360ae61b3b2efc246a407108bccac8df2d33bf0 |
| Frozen block 24 | a02b2cb80af2a04ea2759ac06e12c56d99047083ff7f6213fba594f347134960 |

The final aggregate has exact counts, folds and SHA-256 for each count receipt. The original row streams are regenerable; there is no need to commit their full text.
