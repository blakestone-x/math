# Witness closure on four shared-edge exact-two squares blocks

## Theorem and bounded scope

In the [pinned square-core two-sterile-triangle census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), start with a simple cyclically-four-edge-connected cubic core of order 18 and girth four. Expand an independent center pair into sterile triangles, yielding an ordinary-order-22 seed with exactly two triangles. Require exactly two surviving expanded squares that share one edge. Mark exactly six distinct eligible links (no mark on a triangle or its spoke), each by one subdivision. **Every marking has an eight-edge acyclic matching on the four prescribed shared-edge shards** j=0,16,32,48 in the shared64 order, with endpoints floor(j*40631/64).

This witness result covers **2,539 types**, not the remaining 38,092 shared-edge types (4,244,693 direct obligations in the full count) or any disjoint-square witnesses. It is not unrestricted rank 18.

## Proof and independent literal audit

The pinned [core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), earlier exact-two symbolic rows and frozen four count receipts cover these precise types. The two surviving squares form an induced theta of path lengths 1,3,3, with all seven interior links unmarked after the square gate. Its four spokes have distinct outside neighbors and connected exterior; the exact center-outside incidences determine the two, three or four eligible spokes. The [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges all interior marks and opposite marked spokes. The [clean pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) gives the exact internal and incidence conflicts, and the [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure-hex rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) apply only to clean induced hexagons, old-chart priority. No new theta transfer is presumed. The count receipts classify marks through the portable projected core geometry. A typed zero row is already settled by the prior certified symbolic gates.

The witness procedure is independent of the core projection for the actual marking decisions. For each active type, expand both centers, check the literal triangles and contraction, and rebuild the exact eligible-link map. Enumerate actual rings by deleting their least numbered edge and following higher-edge paths. Recompute the square/pentagon conflict graph and its two exact counts. Generate every literal post-pentagon mask once and reevaluate its square, pentagon and clean-hexagon verdict on those expanded rings. Check exact per-type counts, per-type mask and decision folds in core index order, and the receipt's eligible/marked theta spoke histograms. The actual expanded theta (seven interior links, four distinct outer attachments) also ties to the core geometry. Twice per fixed shard (active indices 0 and floor(active types/2)), independently enumerate rings by minimum vertex, delete candidate cut edges literally, and check the direct square/pentagon/hex mask predicates against the optimized predicates on all 54,264 raw masks of the type. These are 8 bounded literal audits and 434,112 raw decisions, not a raw scan of the 2,539 types.

For every untransferred case, the witness program accepts only eight real edges with sixteen different endpoints. It reconstructs the literal subdivided graph again and checks that the **full** induced graph on those endpoints has sixteen minus its number of components edges, equivalent to being a forest. An additional literal-edge union-find check is performed on the first direct witness per active type and on fixed separated indices. A cap, mismatch or absent matching aborts.

| Block | Types | Active expanded | Post-pentagon | Old hex | Pure hex | Direct checked |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 634 | 557 | 407,238 | 317,634 | 19,883 | 69,721 |
| 16 | 635 | 567 | 503,135 | 407,836 | 24,428 | 70,871 |
| 32 | 635 | 575 | 512,120 | 447,849 | 22,473 | 41,798 |
| 48 | 635 | 543 | 427,116 | 326,523 | 26,771 | 73,822 |
| **Total** | **2,539** | **2,242** | **1,849,609** | **1,499,842** | **93,555** | **256,212** |

Every one of these 256,212 direct masks passed the fresh forest check, including 1,972 extra DSU audits. There were 256,219 greedy trials and 6,861,723 edge inspections, no exact fallback or fallback node. Witness folds in block order: cc689596ebd494d7, 25c6e10e6bdaa8b2, 2efbccdd8db710ec, 37e19bf7c6475743.

## Replay

Use cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 and the frozen shared count-only directory with the exact four receipt files listed below. The runner accepts only the four fixed shards and verifies hashes before running each. Replaying the witness program has exact per-row and per-block caps, no more than 575 active expansions, 512,120 literal post-pentagon decisions and 73,822 direct checks per block; 108,528 literal raw audit decisions; two million fallback nodes. One process at a time, 155 MiB virtual memory, 60 CPU and 70 wall seconds. Actual four-block replay 0.526 seconds excluding compilation.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exacttwo_shared_witness4.cpp -o verify_o22_t2_squarecore_exacttwo_shared_witness4
bash run_exacttwo_shared_witness4.sh cores.txt frozen-shared-count-dir fresh-output-dir > exacttwo-shared-witness4-final.txt
sha256sum exacttwo-shared-witness4-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exacttwo_shared_witness4.cpp | 8fbf1e46841d95d8bdb2ced63338f5c1a27965ad0e1fd8f7fa5b2902711ddb49 |
| run_exacttwo_shared_witness4.sh | 4c6007373ddb30a9c7258dfb34c41521fe2a366b8100ad276c2a9c399e6f6b79 |
| exacttwo-shared-witness4-final.txt | 721d86899107938381e01d6dd3eeda723758104ca6020dbebf83eb1d0e0661cd |
| shared64-0-hex-final.txt | da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30 |
| shared64-16-hex-final.txt | 9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165 |
| shared64-32-hex-final.txt | 82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7 |
| shared64-48-hex-final.txt | 63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691 |
| shared64-0-witness-final.txt | 2df60caadba4f59062e3a0bda821274dbb9bbf2db4651402d47b7313bfc73568 |
| shared64-16-witness-final.txt | 48b38469b0e3890ce012c546bcc7ce93b8745125a724352b6e6c569f4e95f4cf |
| shared64-32-witness-final.txt | 96b90933ae055473f363765a6dbccf9ed2f4eec33ed8c846b68b866163dfd51f |
| shared64-48-witness-final.txt | 3821f43484966ef5bbecc9084f19a132cdf7f954432547e4a3760bf46486ab41 |
