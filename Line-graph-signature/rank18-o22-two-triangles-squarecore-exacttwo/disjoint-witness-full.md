# Complete disjoint-square stratum at rank 18 (exactly two surviving squares)

## Theorem

Start from a simple cyclically-four-edge-connected cubic order-18 core of girth four. Expand two independent centers into triangles by attaching each center's three old links to distinct triangle ports. The resulting ordinary seed K has order 22 and exactly two triangles. Require exactly two squares in K and require them vertex-disjoint. Subdivide exactly six distinct links once each, none on a designated triangle or one of its spokes. **Every resulting graph has an eight-edge acyclic matching; the sixteen matched endpoints induce a forest.**

This covers **all 151,578 disjoint-square types** in the [pinned square-core exactly-two sterile-triangle census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). Combining with the separate completed 40,631-type shared-edge theorem covers all **192,209 types with exactly two surviving squares** in this census, with 17,344,061 directly verified matching obligations across the two branches. It does not cover other triangle counts, ranks, core girths, or the zero/one-square types. The expanded seed here has triangles, hence its girth is not four.

## Proof and exact witness certificate

The [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts the simple cyclically-four-edge-connected cores of the required order and girth. An isomorphism of expanded seeds contracts the two intrinsic triangles and preserves the unordered center pair, and conversely lifts uniquely on their ports. Choosing the least center pair per exact automorphism orbit gives the inherited type order. Contraction takes an expanded square to a core square avoiding both centers: using a triangle would shorten it below core girth four. The 151,578 disjoint rows are therefore selected exactly. Markings are counted on each fixed type representative without a further stabilizer quotient.

Every surviving square is induced with connected exterior and four distinct exterior neighbors. Adjacent repeated outer neighbors would create a triangle meeting the square, and an opposite repeat would make a forbidden nontrivial five-vertex 3-cut; four spokes cannot supply two exterior components. The [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes any marking on the eight distinct square interior links or a pair of opposite spokes of either square. Spoke links that meet both squares retain one edge ID, so constraints are not duplicated as marking variables. Use the [pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) only on clean induced pentagons, using its actual internal and internal/spoke conflict pairs. Each surviving six-set is generated once by increasing link index and deletion of its conflicting neighbors.

The count-only prerequisite partitions the exact post-pentagon rows using a projection of clean hexagon geometry to the core. A one-edge path through one of the expanded triangles means a repeated outer neighbor, and two triangle edges mean a chord. A clean hexagon therefore avoids the triangles. Its exterior's connectivity is preserved by their contraction, and exterior duplicate neighbors in the core are permitted only at chosen centers, whose expansions split their ports. Apply the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) using exact internal marks and the chart's spoke subset, and then the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). These existing local comparisons transfer an eight-edge acyclic matching on discharges. No special cancellation of opposite-spoke conflicts, as in the shared-edge geometry, is assumed.

The independently expanded verifier checks each actual nonzero type's two triangle vertex sets, exact contraction and eligible link set. It verifies the two **actual** square vertex sets, disjointness, the eight separate interior edges, actual clean geometry and the two opposite-spoke conflict pairs, keeping a cross-square spoke as one link. Enumerate actual rings by deleting their least edge and closing a path of higher-index links; rebuild the literal expanded conflict graph anew. Generate its exact post-pentagon masks, check each actual square/pentagon condition and actual hexagon verdict, and compare the translated mask/decision fold and exact per-type counts with the immutable projected receipt. Zero rows are already discharged by the exact symbolic gates. Two fixed actual post-pentagon-active types per block receive a second independent ring enumeration by minimum vertex, literal cut deletions, and direct raw mask checks of every gate. These 256 designated types are the only raw-mask audits.

For each remaining case, independently rebuild the full subdivided graph, verify all eight chosen edges exist and use sixteen distinct endpoints, and count **all** edges induced by those endpoints. The induced graph is a forest exactly when that count equals sixteen minus the number of its components. Independently reconstruct a literal edge list and check it again by DSU for the first direct witness in each type and at dispersed fixed witness indices. A cap, geometry disagreement, or failed witness causes immediate incomplete status, not an alleged counterexample.

| Stage | Placements |
| --- | ---: |
| Raw cardinality (not scanned) | 8,225,228,592 |
| After square gate | 144,984,162 |
| After clean pentagons (actual geometry replayed) | 50,602,162 |
| Discharged by old hexagon chart | 34,574,455 |
| Discharged by pure hexagon after old chart | 3,184,551 |
| Direct acyclic matching witnesses freshly verified | **12,843,156** |

Exactly 151,578 types, 134,700 actual expanded graphs, 114,965 directly active types, 118,007 extra DSU checks, 13,891,584 raw decisions on the fixed audit types, 12,843,917 greedy trials, 341,116,625 greedy edge inspections; zero fallback and zero exact nodes. Every marking belongs to a proved local transfer or an independently verified induced forest.

## Reproducible frozen partition

The 128 intervals are [floor(j*151578/128), floor((j+1)*151578/128)). Four independently checked witness receipts (0,32,64,96) are read-only inputs; the other 124 are run sequentially. The Python driver hashes the complete prior count aggregate, all its individual count receipts and the frozen witness receipts. It requires ordered nonoverlapping IDs, exact no-gap ordinal intervals, exact authoritative row/count caps and literal verdict folds. A second post-run scan confirmed all 128 stdout receipt SHA-256 hashes and every interval and aggregate count. The final aggregate records witness and verdict folds and per-receipt hashes, so large projected receipt streams are regenerated rather than committed.

One worker at a time, 155 MiB / 60 CPU / 70 wall per block. Hard exact limits per block are at most 1,132 actual expansions, 560,606 literal post-pentagon cases and 174,401 direct witnesses; direct limit 1,176 per type and exact pre-hex caps (never more than 1,716 square survivors). Each block also caps 108,528 literal audit masks, four million symbolic calls and two million exact fallback nodes. Observed 124-block remainder and aggregate validation: 23.845 seconds after compilation.

Use cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 and the complete count-only aggregate exacttwo-disjoint-hex-full-final.txt SHA-256 061d2f74bbced6112a1b810a9086ad2fc2a28d30a6040bdf45a2451d2d9d44e8. The prior count-pilot, count-full and witness-pilot sibling replays respectively produce the fixed-four count receipts, remaining count receipts, and fixed-four witness receipts.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exacttwo_disjoint_witness_rest.cpp -o verify_o22_t2_squarecore_exacttwo_disjoint_witness_rest
(ulimit -Sv 158720; python3 run_exacttwo_disjoint_witness_rest.py cores.txt exacttwo-disjoint-hex-full-final.txt frozen-four-count remaining-count frozen-four-witness fresh-empty-dir ./verify_o22_t2_squarecore_exacttwo_disjoint_witness_rest > exacttwo-disjoint-witness-full-final.txt)
sha256sum exacttwo-disjoint-witness-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exacttwo_disjoint_witness_rest.cpp | 7bd38a43dfa83d56ffd1a7d9857df1f9a137f05a07e8df8b520bd4121e9011d4 |
| run_exacttwo_disjoint_witness_rest.py | f92472dd7accade3e5edbac6d4616fe2282fb050c3e34264d18086f84dba3d76 |
| exacttwo-disjoint-witness-full-final.txt | 0c487453bff16e027bd8871eb0463d794977c7ba6fe3f62101cbe04f534bb5af |
| Frozen witness block 0 | d27e264d93dcbd5d7469c842c3c093398aea6420d700b2a0f3810271106dc9d3 |
| Frozen witness block 32 | 8ad783d9536d63524737b275d811ae9c66954479e99d620099141bc5df52e246 |
| Frozen witness block 64 | 5b77598b56a5502b06743ef35dbc6efe1ba081bae9227d49fad270e273966c8b |
| Frozen witness block 96 | d760bae882dbbddc77c175e712d4266528d1d70ab04c1347ea9ed78c8fef75ea |

Frozen four witness checker 39aae9cc673fc0d8992b8340460cafe3bf2d7f3de5f7aecb4d5aa8b38737873b; runner 386595c00505cd21e3ad70759516d3e008caca58b19b3631e6f6304b7267524a; aggregate d906aaeef089c0faa540887b5895daa78f336518f6981dfc1665c92e3ab627fb.
