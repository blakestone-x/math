# Exactly one surviving square, k=1: four fixed projected hexagon blocks

## Exact scope

Start with a simple cyclically-four-edge-connected cubic order-18 core of girth four and expand two independent centers into sterile triangles, giving ordinary order 22 with exactly two triangles. Choose six distinct eligible links to subdivide once, avoiding triangle interiors and spokes. Only types with one surviving expanded square and **exactly one opposite square-spoke pair with both links eligible** (k=1) are relevant. In the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), the sibling symbolic count reports 120,877 such types, 114,358 active after pentagons and 193,317,798 post-pentagon placements.

A 512-way equal interval scheme would peak at 845,819 projected masks, above the 800,000 ceiling. Instead form 1,024 half-open intervals with endpoints floor(j*120877/1024). The exact full symbolic budget sheet caps rows at 119, active rows at 119, projected visits at 524,242/shard and 11,011/type. **Only** fixed spread j=0,256,512,768 run here. No actual graph expansions, direct witnesses, other k=1 blocks, k=2 or other strata were run.

## Eligibility and clean geometry

A surviving square avoids the two chosen centers, since contracting a visit to an expanded triangle would shorten below core girth four. Its four outside neighbors are distinct, as checked in the symbolic count proof: an adjacent repeat makes an overlapping triangle and an opposite repeat a forbidden nontrivial five-vertex 3-cut. Spokes with an exterior center become ineligible. Thus k=1 has two disjoint geometries: exactly one center is among these four exterior neighbors, or both are and their attached square vertices are opposite. Both checks are built into the pilot. The [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes four square interiors and one remaining opposite-spoke conflict from 17 eligible links, leaving choose(17,6)-choose(15,4)=11,011 markings per type. The earlier [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) supplies the exact independent six-set recursion after those restrictions.

Any clean induced expanded hexagon avoids the triangles: a single internal triangle edge gives duplicate exterior neighbors, two give a chord. So the exact core projection avoids both centers, has connected exterior and has all repeated exterior core neighbors among the centers (and thereby split upon expansion). Apply the [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) using exact interior mask and chart-subset spoke mask, then the [pure rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) when the old chart does not apply. Every original symbolic source row including zeros is reconciled; every independent six-set is generated once by increasing link index; exact mark/decision folds and receipt hashes are bound. No witness claim is made for cases surviving the two hexagon gates.

| Block | Half-open k=1 ordinals | Types | Active | Post-pentagon | Old hex | Pure hex | Direct obligations |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,118) | 118 | 114 | 111,431 | 105,507 | 2,000 | 3,924 |
| 256 | [30219,30337) | 118 | 112 | 123,656 | 111,101 | 3,787 | 8,768 |
| 512 | [60438,60556) | 118 | 107 | 238,617 | 221,018 | 5,598 | 12,001 |
| 768 | [90657,90775) | 118 | 105 | 53,144 | 45,338 | 3,407 | 4,399 |
| **Total** | | **472** | **438** | **526,848** | **482,964** | **14,792** | **29,092** |

There are 383 directly active types in these four shards (max 2,044 direct/type). Geometry split within the pilot only: 453 types have one center at a square exterior neighbor (519,568 projections, 28,919 direct); 19 types have both centers at opposite exterior spokes (7,280 projections, 173 direct). These are exactly counted pilot figures, not a full geometry stratification or extrapolation. The untested k=1 scope is 120,405 types, 113,920 post-pentagon active and 192,790,950 projections. k=2 is untouched. Known local transfers jointly settle the 89 fully discharged pilot types; the direct case search has not begun.

## Replay and resource bounds

Input complete cores.txt from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and sibling exactone-count-final.txt SHA-256 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0.

```sh
python3 exactone_k1_block_bounds.py exactone-count-final.txt > exactone-k1-block-bounds-final.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_hex4.cpp -o count_o22_t2_squarecore_exactone_k1_hex4
(ulimit -Sv 184320; python3 run_exactone_k1_hex4.py cores.txt exactone-count-final.txt exactone-k1-block-bounds-final.txt fresh-empty-dir ./count_o22_t2_squarecore_exactone_k1_hex4 > exactone-k1-hex4-final.txt)
```

Only four IDs accepted; per-block and per-row actual mask limits equal authoritative symbolic counts and cap 800,000/shard, with stricter pilot maximum 238,617. 1,000,000 symbolic DP calls per shard, 100,000 calls/memo entries per type, 180 MiB / 40 CPU / 50 wall, one worker. Observed final replay 0.712s after compilation. Exact outputs byte identical.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k1_hex4.cpp | d09ccc2bdb0fadc550c99fa6a29abd886e1039d2b74a7ae56de4c5c807f1bc6f |
| run_exactone_k1_hex4.py | c31f64b8b8d25fcf92b29d1ebb2b9fa55eeffaf766fc4b257cae812fe9e7e522 |
| exactone_k1_block_bounds.py | f1197cad11e5bfc34f72f75d623e249ef630806b87edb1ccfb678f02b4ad4a1d |
| exactone-k1-block-bounds-final.txt | fbed696a75c3aab88cc4248083f1aeca3b5b6e413461daf80000df5b7da0d52f |
| exactone-k1-hex4-final.txt | 10ab642e9c3847893f9aabbab3475b5d87ca385d62be5c45062e3350147c8e1a |
| Block 0 receipt | 785d78db86b8c8fc3548029ccb9d754d1df1ac72c1eaa7177c3f56b9da5ca66d |
| Block 256 receipt | 16fd263ba8315703a9b3a5b3ef3487db0d905834f0ce39a5923a1dc1766d723c |
| Block 512 receipt | 75b12f1ac324de8a34a109e6efc063fab65956e397a26e02150d1bba00b835d7 |
| Block 768 receipt | 32b7f9107bb60a203caeba74f3aa409287bed33793b812e331a6f8e43500d67e |
