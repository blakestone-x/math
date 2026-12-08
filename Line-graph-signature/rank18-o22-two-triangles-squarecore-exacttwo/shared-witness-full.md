# Complete shared-edge stratum for exactly two surviving squares

## Theorem

Let a simple cyclically-four-edge-connected cubic order-18 core of girth four be expanded at two independent centers into sterile triangles, giving an ordinary-order-22 seed K. Sterile means no subdivision on a triangle's internal links or spokes. Require exactly two surviving squares in K, sharing an edge. Subdivide exactly six distinct eligible links, once each. **Every resulting graph has an eight-edge acyclic matching**, whose sixteen matched endpoints induce a forest.

This is the complete **40,631-type shared-edge exactly-two-square stratum** of the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). It does not cover the 151,578 disjoint-square types, other triangle counts, other core girths, or unrestricted rank 18. The expanded seed has two triangles and hence does not have girth four.

## Coverage

The [immutable core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts the eligible order-18 cores by exact canonical adjacency. Expanded isomorphism contracts both designated triangles, so choosing the minimum unordered center pair in each exact automorphism orbit yields precisely the unmarked expanded types. Every marking on each representative is covered; choosing marks is not quotiented again.

Any expanded square avoids both designated triangles, because otherwise its projection would shorten below core girth four. Intersecting squares share exactly one edge: cubic degree forces a common edge at each shared vertex, and sharing two edges gives the common two-link path plus two fourth vertices, an induced K_(2,3), forbidden by its nontrivial three-edge cut. Their six-vertex union is an induced theta with paths of lengths 1,3,3. An extra internal link would make a triangle or third surviving square. There are four spokes with distinct core exterior neighbors (a repeat would make a cut of size at most three on the theta plus that neighbor), and connected exterior (a disconnected exterior would need at least six spokes). Expanding outside centers preserves connectedness and distinct neighbors. At least two spokes are eligible. The [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges any interior square mark or opposite marked spokes. Here every opposite-spoke pair already uses one interior link of the other square. Deleting the seven interior links therefore leaves 14 usable links and 3,003 square survivors per type.

Use the pinned [pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) only on clean induced pentagons. Reject precisely its forbidden pairs and count the independent six-sets left by the conflict graph. Increasing link order generates each independent six-set exactly once, removing conflicting neighbors after each choice. For clean hexagons, a cycle through one triangle edge has repeated exterior neighbors, while a two-edge triangle path has a chord. Thus clean hexagons project to induced core hexagons avoiding both centers with connected exterior; repeated exterior core neighbors are allowed exactly when they are selected centers, which split their spoke attachments. The prior count-only package independently classifies all remaining masks by the [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) (exact internal marks and chart subset of spoke marks) and the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) when the old chart does not already apply. These are known local transfers, not a new theta assumption.

For every post-pentagon-active type in the witness replay, build an actual substitution graph. Check literal triangle contraction, markable links, the two actual squares' common theta, its seven interior links, four distinct spokes and connected exterior. Derive actual rings by the least-edge method, which restores each shortest-index edge to paths of higher-index edges. Recompute the square/pentagon conflict graph, reproduce exact counts, and enumerate every literal surviving mask through that graph. Check all actual hexagon decisions; translate them to core link order and require each exact post-pentagon row, count, mask/decision fold, and marked/eligible theta-spoke histograms to agree with the pinned count receipts. Post-pentagon-zero types need no literal expansion: the exact symbolic gates already discharge them. Two fixed active types per interval also receive a second minimum-vertex cycle enumeration, literal cut deletion, and a literal raw-mask check of every gate.

For each case not discharged, rebuild the full subdivided graph afresh, check that the eight selected edges exist and use sixteen distinct endpoints, and count **all** edges induced by those endpoints. The graph is a forest exactly if that count equals sixteen minus its component count. A separate literal-edge DSU repeats the forest audit at the first witness of each direct-active type and at dispersed indices. This checks a concrete witness, not just a claimed successful search. Caps, geometry mismatches and failed witnesses all abort.

| Stage | Placements |
| --- | ---: |
| Raw cardinality, not scanned | 2,204,800,584 |
| After square rule | 122,014,893 |
| After clean pentagon (independent actual checks) | 32,094,242 |
| Old clean hexagon discharges | 26,022,801 |
| Pure clean hexagon discharges after old chart | 1,570,536 |
| Direct acyclic matching witnesses freshly checked | **4,500,905** |

The replay covers 40,631 rows, 36,633 actual expansions and 31,193 directly active types. It performs 32,257 extra DSU audits, 6,945,792 literal mask checks confined to 128 fixed audit types, 4,501,144 greedy trials and 120,329,175 examined edges. No fallback and no exact fallback nodes. Thus the local transfers and the actual witnesses exhaust every marking of every representative.

## Hash-bound replay

The 64 prescribed half-open intervals have endpoints floor(j*40631/64). Four earlier witness receipts for 0,16,32,48 are used read-only, and the other 60 are run sequentially. Before proceeding, the driver checks the complete count aggregate's hash and each count receipt's SHA; the original type IDs are strictly increasing with no overlap, and the exact contiguous interval partition has no gaps. Per-type and per-block counts are asserted on accepted receipts, with exact aggregate checks only after all 64. Per block: at most 611 actual expansions, 702,169 post-pentagon visits, 146,562 direct witnesses, 3,003 per type, 108,528 literal raw audits, 4 million symbolic calls and 2 million fallback nodes. One subprocess at a time, 155 MiB address space, 60 CPU and 70 wall seconds. Final 60-block replay 8.956 seconds after compilation. Full raw mask spaces were not enumerated.

Input cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and exacttwo-shared-hex-full-final.txt from the preceding count-only replay SHA-256 7f3637a04a5da2046b934f559acf3e428b53b5d2675b5ee38dae7e60086192fb. The directories frozen-four-count, remaining-count, and frozen-four-witness are produced by the respective sibling count pilot, complete count replay and witness pilot. The Python driver checks every individual count receipt against the complete count aggregate and each earlier witness receipt against the four hashes below.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exacttwo_shared_witness_rest.cpp -o verify_o22_t2_squarecore_exacttwo_shared_witness_rest
(ulimit -Sv 158720; python3 run_exacttwo_shared_witness_rest.py cores.txt exacttwo-shared-hex-full-final.txt frozen-four-count remaining-count frozen-four-witness fresh-empty-dir ./verify_o22_t2_squarecore_exacttwo_shared_witness_rest > exacttwo-shared-witness-full-final.txt)
sha256sum exacttwo-shared-witness-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exacttwo_shared_witness_rest.cpp | 4507e282a06ad49ea81565e59eeab0b35ce207f6f3ba994f866f16f81835fda1 |
| run_exacttwo_shared_witness_rest.py | e3b89659e4a035312d62ae70c6581716dfd6e2d497adf79e1de94232ad079c21 |
| exacttwo-shared-witness-full-final.txt | 24c2b2ddd6ea095be2f9e9e48da958a129ab69fe3aaba35cbf08b136c76cf736 |
| Frozen witness block 0 | 2df60caadba4f59062e3a0bda821274dbb9bbf2db4651402d47b7313bfc73568 |
| Frozen witness block 16 | 48b38469b0e3890ce012c546bcc7ce93b8745125a724352b6e6c569f4e95f4cf |
| Frozen witness block 32 | 96b90933ae055473f363765a6dbccf9ed2f4eec33ed8c846b68b866163dfd51f |
| Frozen witness block 48 | 3821f43484966ef5bbecc9084f19a132cdf7f954432547e4a3760bf46486ab41 |

The frozen four witness source and driver hashes are respectively 8fbf1e46841d95d8bdb2ced63338f5c1a27965ad0e1fd8f7fa5b2902711ddb49 and 4c6007373ddb30a9c7258dfb34c41521fe2a366b8100ad276c2a9c399e6f6b79. Their already audited aggregate SHA-256 is 721d86899107938381e01d6dd3eeda723758104ca6020dbebf83eb1d0e0661cd. The complete shared witness aggregate binds both actual verdict and witness folds and SHA-256 of every stdout receipt. Large projected mask receipts need not be committed, since all can be regenerated with those pins.
