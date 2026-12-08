# Complete count-only hex partition: exactly two disjoint surviving squares

## The exact result

The [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) classifies cubic ordinary-order-22 seeds with exactly two sterile triangles obtained by expanding two independent vertices of a cyclically-four-edge-connected cubic order-18 core of girth four. Sterile means no mark on a triangle or its spokes. Exactly six distinct eligible links are subdivided once each. Here select all **151,578** types with exactly two squares in the expanded seed and with those squares disjoint. The overlapping-square stratum (40,631 types) is expressly excluded. This is a count-only certificate: **no actual graph was expanded, no raw marking space was scanned, and no matching witness was searched** in this stage.

| Stage | Exact number of placements |
| --- | ---: |
| Raw cardinality, not scanned | 8,225,228,592 |
| After square gate | 144,984,162 |
| After clean-pentagon gate | 50,602,162 |
| Discharged by old clean hexagon | 34,574,455 |
| Discharged by pure clean hexagon after old chart | 3,184,551 |
| Remaining direct obligations, **not attempted here** | **12,843,156** |

There are 134,700 post-pentagon-active types and 114,965 direct-active types, so **36,613 types** are already settled by the four known local transfers alone. The maximum remaining direct count on a type is 1,176. Among post-pentagon-active types, 94,480 types have a clean hexagon, with 147,407 clean-hex incidences. These exact workload counts are not matching claims for the remaining types or a rank-18 closure.

## Proof of the counted partition

The exact cores come from [the immutable smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md). The sibling exact-two symbolic census, including its 16 literal audit fixtures, binds every row's center pair, square overlap and square/pentagon counts. Any expanded square avoids the two triangles and thus comes from a core square avoiding both centers. Otherwise contraction would shorten it below the core's girth. The 151,578 disjoint-square types are precisely the overlap-zero rows of that census.

Square and clean-pentagon transfers are the [pinned square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [pinned pentagon rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md). In each shard the new checker independently checks the core and minimum center-orbit representative, verifies the two disjoint square sets, and rebuilds the eligible-link conflict graph. It independently derives all square and post-pentagon counts, including zeros, and matches each source row exactly. Each surviving six-set is emitted through an increasing-index recursion, which uniquely generates the independent sets by deleting the chosen link's conflict neighbors.

A clean induced hexagon cannot enter a designated triangle: one triangle edge on the cycle gives a repeated exterior vertex at its ends, and two give a chord. Its projection is consequently an induced core hexagon avoiding both centers. Exterior connectivity is unchanged upon contracting exterior triangles. Exterior neighbors are distinct after expansion exactly when every repeated core exterior neighbor is one of the two chosen centers, whose expansion separates its ports. This gives exact projected clean geometry, checked by literal connectedness of the induced core exterior. Apply the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) only to these rings, matching exact internal marks and a subset of eligible spoke marks. Then apply the [pure four-plus hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) only when the old chart did not already discharge the mask. Each old/pure discharge therefore invokes a proved local matching transfer; remaining masks are only counted.

The single-worker driver verifies the SHA-256 of the exact-two count, budget sheet, complete core input, and four frozen hexagonal pilot receipts. It consumes the inherited 128 half-open intervals with endpoints floor(j*151578/128) exactly once, verifies each interval's original row SHA-256, and refuses a duplicate, overlapping, gapped or wrongly sized interval. Each newly generated receipt is parsed: every row's pre-hex data and partition must agree, and the driver's independent folds of its exact pre-hex and receipt values agree with C++. The full aggregate lists each block's SHA-256, pre/receipt/verdict folds, exact geometry census and potential future direct-witness budget. Large rows can be regenerated instead of committed.

## Reproducibility and exact downstream bounds

Across all 128 shards the exact maxima are 1,185 types, 1,132 post-pentagon-active types, 560,606 post-pentagon masks, **174,401** direct obligations and **998** direct-active types per shard. The last two are exact maxima for planning only. No witness stage was run. The four frozen pilot blocks (0, 32, 64, 96) are excluded from the new executable; the 124 remaining blocks run sequentially with individual limits of 150 MiB virtual address space, 30 CPU seconds and 40 wall seconds. There is an exact per-row cap (at most 1,716 square survivors), a 560,606 post-pentagon cap per shard with stronger exact limits for each, and 30 million symbolic calls (100,000 per type). Observed remainder plus aggregate validation: 9.429 seconds after compilation. Any cap/mismatch aborts rather than becoming a result.

Inputs:
- cores.txt, complete immutable smoothing output SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084.
- exacttwo-count-final.txt from sibling symbolic count SHA-256 12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca.
- exacttwo-block-bounds-final.txt SHA-256 35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b.
- Four pilot receipts in a frozen directory, originally produced by the sibling count-only four-shard runner; the new driver independently requires the exact hashes below.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exacttwo_disjoint_hex_rest.cpp -o count_o22_t2_squarecore_exacttwo_disjoint_hex_rest
(ulimit -Sv 153600; python3 run_exacttwo_disjoint_hex_rest.py cores.txt exacttwo-count-final.txt exacttwo-block-bounds-final.txt frozen-four fresh-empty-dir ./count_o22_t2_squarecore_exacttwo_disjoint_hex_rest > exacttwo-disjoint-hex-full-final.txt)
sha256sum exacttwo-disjoint-hex-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exacttwo_disjoint_hex_rest.cpp | 45ec35dc3e4b55c7f8588f00633b952316ae86b658549bdaa9c5dcab86cd7052 |
| run_exacttwo_disjoint_hex_rest.py | eb2208d291ddaa8f57dd015c2d40f63bc8161d3ec25bd7e8e0d4ad7dcf6a93e4 |
| exacttwo-disjoint-hex-full-final.txt | 061d2f74bbced6112a1b810a9086ad2fc2a28d30a6040bdf45a2451d2d9d44e8 |
| disjoint128-0-hex-final.txt | e257ce25bdb92307b2d8c71fe7843a2e08b480772acde52edf1ffd75729536a0 |
| disjoint128-32-hex-final.txt | ae9f338029c95c64c3d7afa2043c22eaf194296f5b496e27cf3f9a6a965ecd57 |
| disjoint128-64-hex-final.txt | 11107f9422b28e6c82bf3e8d520de932b63ef4caf0539f39c8cc1a385ee0e778 |
| disjoint128-96-hex-final.txt | 29aa539831f1440f8c6100e522b53c975321181e42730e5358d6adeababa089f |
