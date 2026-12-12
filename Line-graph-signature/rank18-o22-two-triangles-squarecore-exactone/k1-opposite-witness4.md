# Actual witness audit on four fixed opposite-center k1 blocks

## Scope

In the [pinned two-sterile-triangle square-core expansion census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), choose exactly one surviving square and both chosen centers at opposite exterior neighbors of that square (the opposite-center k1 geometry). A simple cyclically-four-edge-connected order-18 cubic core of girth four is expanded at an independent pair to ordinary order 22 and two sterile triangles. Mark six distinct eligible links once each, avoiding triangles and their spokes. In the exact opposite-center order with 4,661 types, **all markings on the 582 types in blocks 0,8,16,24 admit an eight-edge acyclic matching** (sixteen matched endpoints induce a forest). The other 4,079 opposite-center types and all one-center k1 / k2 types remain outside this witness claim.

## Literal geometry and forest checks

The earlier arithmetic selector and projected receipts bind the exact types and their six-mark counts. The witness checker reconstructs each actual active expansion, its two triangles and the exact contraction and eligible mask. It verifies that the sole actual surviving square matches the projected core vertex set, that its exact four outside neighbors are distinct and exterior connected, and that the two spokes incident with the sterile triangles are at opposite square vertices. Deleting the four square interiors leaves 17 eligible links and exactly **one** opposite-spoke pair conflict, hence 11,011 post-square choices per type. Use the [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), the [clean pentagon pair conflicts](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), and the [old](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) hexagon comparisons on clean induced rings, old-chart priority. No extra module transfer is assumed.

The checker enumerates actual expanded rings by least-index edges and higher-index closing paths, rebuilds the exact square/pentagon conflict graph, enumerates all post-pentagon six-sets, and verifies every actual hex verdict. It compares each row's counts and exact mask/verdict fold in old core indices with the earlier projected receipts. Zero rows are discharged by the prior exact symbolic gates. At active indices 0 and floor(active/2) in each block, separately enumerate rings by minimum vertex, delete cuts literally, and check each raw mask against direct literal filter decisions. These 8 fixed audits check 434,112 raw masks total, not the full raw marking space.

For every direct case, rebuild the subdivided graph afresh, require eight actual edges with sixteen distinct endpoints, and count all edges induced by those endpoints. Check that this edge count equals sixteen minus the induced component count, exactly the forest criterion. A separate literal union-find audits each directly active type's first witness plus fixed dispersed indices. A cap, discrepancy, or missing witness stops the run rather than certifying it.

| Block | Half-open opposite-center ordinals | Types | Actual expansions | Post-pentagon | Old hex | Pure hex | Direct checked |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,145) | 145 | 119 | 80,308 | 76,788 | 1,526 | 1,994 |
| 8 | [1165,1310) | 145 | 116 | 111,826 | 110,008 | 719 | 1,099 |
| 16 | [2330,2476) | 146 | 128 | 115,667 | 113,463 | 643 | 1,561 |
| 24 | [3495,3641) | 146 | 103 | 82,876 | 79,880 | 1,173 | 1,823 |
| **Total** | | **582** | **466** | **390,677** | **380,139** | **4,061** | **6,477** |

There are 287 additional DSU checks, 6,477 greedy trials and 166,478 examined edges, zero fallback/nodes. Exact witness folds e6227c237e14a860, 586a0ddf9e2ad1c1, 1706d4a22b609eb9 and e5da13b25c892bac. Opposite-center remainder not witness-replayed: 4,079 types / 37,008 direct obligations.

## Replay

Use complete cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), plus prior projected receipt directory frozen-opposite-count-dir. Only the four IDs are accepted. Exact caps per block are never above 146 rows, 128 actual expansions, 115,667 literal post-pentagon decisions, 1,994 direct checks, 424 direct per type, and 108,528 raw audit decisions. One process, 180 MiB virtual memory / 40 CPU / 50 wall. Observed byte-identical replay 0.191 seconds after compilation.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_opposite_witness4.cpp -o verify_o22_t2_squarecore_exactone_k1_opposite_witness4
bash run_exactone_k1_opposite_witness4.sh cores.txt frozen-opposite-count-dir fresh-output-dir > exactone-k1-opposite-witness4-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactone_k1_opposite_witness4.cpp | 0a60fa9720c1dc674fe2bf5eb6e79f34519d8553eeb8b58f2909571ceacef1d2 |
| run_exactone_k1_opposite_witness4.sh | e0fdef790bea16b7afee3869be8396372db19d3fb3992991477bc773a27e9524 |
| exactone-k1-opposite-witness4-final.txt | 496c243de8f1ea8d262d0bf94e2092b03bd14da19f19118978943fa4da7526cd |
| Block 0 projected receipt | caae3e92b248f9ab4d4253d9014be825b24e327450daba6d2d0d18c6a0f95c02 |
| Block 8 projected receipt | 71c700be4b2cd52ef3a8baaf5f01ad9e48a5db2d12759e76c800cd6752e29ce5 |
| Block 16 projected receipt | 71faa747e2db78201aa7496a3360ae61b3b2efc246a407108bccac8df2d33bf0 |
| Block 24 projected receipt | a02b2cb80af2a04ea2759ac06e12c56d99047083ff7f6213fba594f347134960 |
| Block 0 witness receipt | e635f1e1bf7e592e9fc57e94b3efb7f32347e9bc8165005360a60aed5d31fd05 |
| Block 8 witness receipt | d6795c9b80da905555dc2bf5f52f3fb6dea5770afd5667b48b338e34421d4a56 |
| Block 16 witness receipt | d6b6234a22e8be4afb1246755c05e618554ba18de2d561ce1a9f23fe6d9beae1 |
| Block 24 witness receipt | 5961a955b96751406bf4d00cb2039cfd62f02b934bf4a675c2016c816f66f8c0 |
