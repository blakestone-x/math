# Exactly one square, both opposite-spoke conflicts absent: four projected hex shards

In the [pinned two-sterile-triangle square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), take the exactly-one-surviving-square stratum. Mark six eligible links, once each. This count-only package selects the special geometry k=0, meaning neither opposite-spoke pair of the surviving square survives the triangle mark-eligibility restrictions. Its 8,412 types are an exact subfamily of the 270,896 exactly-one-square census types. Exactly four fixed intervals j=0,8,16,24 with endpoints floor(j*8412/32) are counted here. **No actual expansion or matching is run**; no other intervals or k=1/2 are evaluated. The 6,372 directly admitted masks below are unsearched.

The core has order 18 and girth four; expanding two independent centers into sterile triangles gives ordinary order 22. The surviving square necessarily avoids both centers. Its distinct four exterior neighbors label its spokes, which are forbidden if ending at a center. Thus k=0 is equivalent to the centers being at the exterior neighbors of two adjacent square vertices: hit one spoke of each opposite pair with exactly two centers. The checker validates this adjacency for every pilot row. The [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes four square interiors and there is no opposite-spoke conflict left on the 17 eligible links, so there are 12,376 square survivors per type. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) is then used to build the exact conflict graph. This is the sibling symbolic count, independently re-derived on each selected row. No additional marked-square-plus-triangles transfer is assumed.

A clean induced expanded hexagon cannot enter a triangle: one triangle edge produces repeated exterior neighbors, and two give a chord. Its exact core projection is an induced hexagon avoiding both centers, with connected exterior, and with all repeated exterior core neighbors among the centers (which split those outer attachments into distinct ports). Therefore clean hexagon geometry and mask labels can be evaluated in the core; enumerate all post-pentagon independent six-sets by increasing eligible link index. Apply the [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md), with exact internal marks and the indicated subset of marked spokes, before the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). Reconcile every row including zero counts, and retain the per-type mask/decision fold in the receipt.

| Block | Half-open ordinals | Types | Post-pentagon | Old hex | Pure hex | Direct obligations |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,262) | 262 | 91,354 | 88,815 | 1,079 | 1,460 |
| 8 | [2103,2365) | 262 | 187,333 | 185,122 | 722 | 1,489 |
| 16 | [4206,4468) | 262 | 135,559 | 133,277 | 993 | 1,289 |
| 24 | [6309,6571) | 262 | 168,943 | 165,718 | 1,091 | 2,134 |
| **Total** | | **1,048** | **583,189** | **572,932** | **3,885** | **6,372** |

Post-pentagon masks occur on 861 types; the unsearched direct masks occur on 568 types, at most 265 per type. Remaining unseen within k=0: 7,364 types, 6,060 active and 4,282,183 projected masks. Entirely outside scope k=1: 120,877 types, 193,317,798 post-pentagon; k=2: 141,607 types, 340,969,631 post-pentagon.

## Exact replay

Use cores.txt from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and sibling exactone-count-final.txt SHA-256 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0.

```sh
python3 exactone_k0_block_bounds.py exactone-count-final.txt > exactone-k0-block-bounds-final.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k0_hex4.cpp -o count_o22_t2_squarecore_exactone_k0_hex4
(ulimit -Sv 184320; python3 run_exactone_k0_hex4.py cores.txt exactone-count-final.txt exactone-k0-block-bounds-final.txt fresh-empty-dir ./count_o22_t2_squarecore_exactone_k0_hex4 > exactone-k0-hex4-final.txt)
```

Only the listed four blocks run; exact maxima 262 rows, 219 active types, 187,333 visits per pilot shard, and 12,376 per type. The 32-interval symbolic budget sheet independently caps all potential shards at 263 rows, 231 active, and 257,602 projections, but supplies no proof for the other 28. One worker at a time, 180 MiB/40 CPU/50 wall. Byte-identical pilot replay 0.604 seconds.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k0_hex4.cpp | 7a5ada546d755b7337cc9d4378e0fafdde2e572162df531997e700302968f486 |
| run_exactone_k0_hex4.py | 1f2fd8e3baeff69f01f957882d9520265673c786e49779786d13fb9109960e22 |
| exactone_k0_block_bounds.py | ff4efba12467a07d71067155f03a568451b0a778859a69065be8ebee529f796d |
| exactone-k0-block-bounds-final.txt | 3ec3205b62f2f09a4cafddad2dd137c1cb0e20626e2750ceb1704a6522671bfe |
| exactone-k0-hex4-final.txt | e94c3ce4c204725270d230d4d7ed5b2dbba478379e1402a6398954584dcca44a |
| Block 0 receipt | 00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa |
| Block 8 receipt | 325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330 |
| Block 16 receipt | 53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0 |
| Block 24 receipt | 849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08 |
