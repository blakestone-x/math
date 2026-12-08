# Four fixed witness blocks for exactly two surviving disjoint squares

## Scope

In the [pinned square-core exactly-two-sterile-triangle census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), expand an independent center pair of a cyclically-four-edge-connected simple cubic order-18 core of girth four into sterile triangles, yielding ordinary order 22. Require exactly two squares in the expanded graph, vertex disjoint. Mark six distinct eligible links by a single subdivision, excluding each triangle and its spokes. **All markings on 4,736 types in the four prescribed disjoint128 blocks 0,32,64,96 have an eight-edge acyclic matching.** The other 146,842 disjoint types and their 12,469,299 count-only direct obligations are not proved here. The separate shared-edge theorem and other square strata are outside this package.

## Actual geometry and exact audit

The source types and four SHA-bound count-only receipts are as pinned by the prior symbolic/hex pilot. Each active seed is constructed literally, checking both triangles, contraction to the exact old links, and the eligible link mask. The two actual squares have exactly the expected core-projected vertex sets, each has distinct exterior neighbors and connected exterior, and their interiors comprise eight separate links. Delete those links and apply both squares' [opposite-spoke conflicts](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) independently. A spoke shared by both squares retains its single actual link ID; no shared-edge theta simplification is used. Independently enumerate actual rings by their least edge followed by higher-edge closing paths. Apply the [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) only when its actual geometry qualifies. Generate every surviving mask from the resulting conflict graph, independently check the literal geometry, and compare the actual [old](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) clean hexagon verdict counts and fold with the pinned core-projected receipt for each row. Old chart takes priority; its inside mask is exact and its spokes need only be a subset of those marked. Zero post-pentagon rows were settled by the earlier exact symbolic gates.

Every remaining mask is solved by a concrete eight-edge witness. Rebuild the full subdivided graph afresh, verify that all eight edges exist and involve sixteen distinct endpoints, count all edges induced by those endpoints, and check equality to sixteen minus the number of components: exactly the forest condition. A second literal-edge union-find audit runs at the first witness of each directly active type and at fixed separated indices. Two fixed post-pentagon-active ordinals per block (first, and floor(active/2)) also get a second ring enumeration, literal cut deletion, and explicit raw-mask decisions for all gates. These 8 local sweeps cover 434,112 raw masks, not a whole-shard raw scan. Stop on a missing witness, cap, or any geometry/count disagreement.

| Block | Half-open disjoint ordinals | Types | Actual expansions | Post-pentagon | Old hex | Pure hex | Direct verified |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,1184) | 1184 | 1034 | 377,292 | 225,807 | 29,598 | 121,887 |
| 32 | [37894,39078) | 1184 | 1014 | 260,677 | 135,764 | 17,468 | 107,445 |
| 64 | [75789,76973) | 1184 | 974 | 308,996 | 220,638 | 21,087 | 67,271 |
| 96 | [113683,114867) | 1184 | 998 | 307,112 | 210,848 | 19,010 | 77,254 |
| **Total** | | **4,736** | **4,020** | **1,254,077** | **793,057** | **87,163** | **373,857** |

The witness replay has 3,566 additional DSU audits, 373,862 greedy trials, 9,886,172 examined edges and no exact fallback/no exact fallback nodes. Exact witness folds in block order: 1379bf1268d87388, 3d77d8a0dab0cb19, b78f62bc1d3fd5a3, 138ff7548f5755b. Every marking is thus either a proved transfer or a checked forest matching in this bounded pilot.

## Hash-bound replay

Use the complete immutable core output cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 and the frozen disjoint count receipts from the earlier four projected blocks. Hard per-block budgets: exactly the original post-pentagon/direct totals, maxima 1,034 actual expansions, 377,292 post-pentagon, 121,887 direct, 108,528 literal raw audits. Per type the direct limit is 1,176; the exact per-row projected limit is at most 1,176 on block 0 and at most 1,386 for the others. One worker, 155 MiB address space, 60 CPU seconds and 70 wall seconds per block; observed pilot replay 0.680 seconds after compilation.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exacttwo_disjoint_witness4.cpp -o verify_o22_t2_squarecore_exacttwo_disjoint_witness4
bash run_exacttwo_disjoint_witness4.sh cores.txt frozen-disjoint-count-dir fresh-output-dir > exacttwo-disjoint-witness4-final.txt
sha256sum exacttwo-disjoint-witness4-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exacttwo_disjoint_witness4.cpp | 39aae9cc673fc0d8992b8340460cafe3bf2d7f3de5f7aecb4d5aa8b38737873b |
| run_exacttwo_disjoint_witness4.sh | 386595c00505cd21e3ad70759516d3e008caca58b19b3631e6f6304b7267524a |
| exacttwo-disjoint-witness4-final.txt | d906aaeef089c0faa540887b5895daa78f336518f6981dfc1665c92e3ab627fb |
| disjoint128-0-hex-final.txt | e257ce25bdb92307b2d8c71fe7843a2e08b480772acde52edf1ffd75729536a0 |
| disjoint128-32-hex-final.txt | ae9f338029c95c64c3d7afa2043c22eaf194296f5b496e27cf3f9a6a965ecd57 |
| disjoint128-64-hex-final.txt | 11107f9422b28e6c82bf3e8d520de932b63ef4caf0539f39c8cc1a385ee0e778 |
| disjoint128-96-hex-final.txt | 29aa539831f1440f8c6100e522b53c975321181e42730e5358d6adeababa089f |
| disjoint128-0-witness-final.txt | d27e264d93dcbd5d7469c842c3c093398aea6420d700b2a0f3810271106dc9d3 |
| disjoint128-32-witness-final.txt | 8ad783d9536d63524737b275d811ae9c66954479e99d620099141bc5df52e246 |
| disjoint128-64-witness-final.txt | 5b77598b56a5502b06743ef35dbc6efe1ba081bae9227d49fad270e273966c8b |
| disjoint128-96-witness-final.txt | d760bae882dbbddc77c175e712d4266528d1d70ab04c1347ea9ed78c8fef75ea |
