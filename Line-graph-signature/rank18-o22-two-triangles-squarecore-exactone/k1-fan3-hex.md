# One-center k1 fan3: full projected count on the exact 55 types

## Scope and exact result

Take the fan3 subfamily of the exactly-one square, one-center k1 lane in the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The simple cyclically-four-edge-connected order-18 cubic core has girth four; expanding the independent center pair gives an ordinary-order-22 seed with two sterile triangles. Among the four distinct exterior neighbors of its unique surviving square, exactly one is a chosen center a, and the other chosen center b has all three of the remaining outside neighbors as neighbors. Mark six distinct eligible links, each subdivided once, avoiding the two triangles and their spokes. The sibling fan3 selector proves the exact 55-type scope.

| Stage | Exact count |
| --- | ---: |
| Raw cardinality, not scanned | 2,984,520 |
| After square gate | 605,605 |
| After clean-pentagon gate | 6,731 |
| Old clean hexagon discharges | 5,328 |
| Pure clean hexagon discharges after old chart | 76 |
| Remaining direct obligations, **not attempted** | **1,327** |

There are 52 direct-active types, at most 42 direct masks per type; 3 whole types are discharged by the four known gates. No actual graph expansions, no matching search and no mask work in another feature bucket were run. The other 116,161 one-center types are outside scope. A future full literal check of this small stratum would need exactly 55 active expansions, 6,731 post-pentagon mask verdicts and 1,327 direct witnesses, not attempted here.

## Exact geometry and count

The sibling discovery proof shows that the square, three intermediates and second center b form an induced 8-vertex, 10-edge core module, with four distinct exterior neighbors and connected exterior. The checker independently verifies every one of those facts, including that b's entire neighbor set is the three noncenter neighbors of the square. Expansion of b would make a sterile triangle inside this module, but it is not constructed in this program. No speculative module transfer is used.

The [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes the four square interiors and imposes the one remaining opposite-spoke conflict since exactly one spoke reaches center a. This gives choose(17,6)-choose(15,4)=11,011 markings per type. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gives the remaining exact internal pairs and internal/spoke mark conflicts. Independently reproduce each row's square/pentagon outcomes; increasing link index with conflict-neighbor deletion generates every remaining independent six-set once.

A clean induced expanded hexagon cannot enter either triangle: one internal triangle edge exposes a repeated exterior neighbor and two leave a chord. Its exact core projection is an induced ring avoiding both centers and with connected exterior; any repeated exterior core neighbor must be a chosen center, since expanding it splits those ports. Thus the [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) applies on exact internal marks and a permissible subset of exterior marked spokes, followed by the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) when the old chart does not. This partitions the exact 6,731 projected masks. There are 30 types with clean hexagons and 56 incidences. Pre-count, manifest and verdict folds 65abf6683fdb57d9 / e33c347abc9e50f4 / 7b614212889cde46. Any cap or mismatch aborts.

## Exact replay

Inputs: complete cores.txt from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; sibling exactone-k1-onecenter-discovery-final.txt SHA-256 d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62. The 55 original rows inside the latter hash to c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k1_fan3_hex.cpp -o count_o22_t2_squarecore_exactone_k1_fan3_hex
(ulimit -Sv 184320; python3 run_exactone_k1_fan3_hex.py cores.txt exactone-k1-onecenter-discovery-final.txt fresh-empty-dir ./count_o22_t2_squarecore_exactone_k1_fan3_hex > exactone-k1-fan3-hex-final.txt)
```

One worker, 180 MiB/40 CPU/50 wall, hard 55 types, 6,731 total post-pentagon visits and exact per-type limits at most 435, one million symbolic DP calls (observed 4,082, max 124/type). Final replay byte-identical, 0.105 seconds after compilation. The runner checks exact inputs, every row count and the streamed receipt SHA.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k1_fan3_hex.cpp | 7df08d498986a151f97f0ced0c528ed9b418d0a489ae34beef4ee53b4f937960 |
| run_exactone_k1_fan3_hex.py | 01eb23d161861effd1f5d20fb6423b14486a980581f328040a9632dd508df75d |
| exactone-k1-fan3-hex-final.txt | 1d0fbb6e2174e338e61844bf14e603a01413a1ea32d0dee27db2c931378cc5b3 |
| fan3-hex-receipt-final.txt | 3da7a8dd05264fac64122a4f1a30689f833a82b83ef93a2cdc0404d86f4a82da |
