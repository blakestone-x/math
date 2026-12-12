# Complete opposite-center k1 exactly-one-square stratum

## Theorem

Let J be a simple cyclically-four-edge-connected cubic order-18 core of girth four. Expand two independent centers into sterile triangles (internal links and spokes ineligible for subdivision). The ordinary-order-22 seed K has exactly one surviving square; its two chosen centers are at opposite exterior neighbors of this square. Choose six distinct eligible links to subdivide once each. **Every resulting graph has an eight-edge acyclic matching; its sixteen matched endpoints induce a forest.**

This covers the complete **4,661-type opposite-center k1 geometry** of the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The other 116,216 one-center k1 types, k2, other ranks/orders and unrestricted rank 18 are outside scope. The expanded seed has two triangles and therefore does not have girth four.

## Coverage and proof

The [immutable core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts eligible cores by exact adjacency. Expanded isomorphisms contract intrinsic triangles to the unordered center pair and lift with their exterior ports fixed; thus automorphism-orbit representatives in the core give exactly all types. A square meeting an expanded triangle would contract below the core girth, so the surviving square always avoids both centers. Geometric selection requires both chosen centers at outside neighbors of opposite square vertices. The sibling exact selector checks all such candidate pairs by exact core square enumeration, rejecting adjacent centers or pairs leaving a second square unhit, then retaining exact old orbit rows. No marking quotient is needed: all markings of each representative are covered.

The sole square is clean: its induces no chord; a repeated exterior neighbor would give a triangle or a forbidden five-vertex 3-cut; four spokes cannot feed two exterior components each requiring at least three incident links. Two opposite spokes are ineligible (ending at the chosen centers); the other two eligible spokes are also opposite. The [square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes four interior links and forbids the one surviving opposite-spoke pair, hence exactly choose(17,6)-choose(15,4)=11,011 six-marks survive per type. On clean induced pentagons apply the [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) via its exact forbidden internal/internal and internal/spoke pairs. The resulting valid mark sets are exactly independent six-sets, generated uniquely by increasing link order and deletion of conflict neighbors.

A clean expanded hexagon cannot enter a designated triangle: one triangle edge gives a repeated exterior neighbor, and two leave a chord. Its projected core ring is induced, avoids the centers and has connected exterior; repeated exterior core neighbors are allowed only if they are the centers and are then split into distinct triangle ports. This proves the earlier projected check of the [old clean hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) (exact internal marks and chart-required subset of marked exterior links), followed by the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). These are local transfers of an eight-edge matching; no new square-plus-triangles comparison is assumed.

The literal witness verifier independently constructs each actual active expansion and checks both triangles, exact core contraction and eligible links. Its unique actual clean square, two opposite ineligible spokes ending at actual triangle ports and remaining opposite-spoke conflict are verified explicitly. The actual ring enumeration uses the least edge and paths of larger edges. Rebuild the literal square/pentagon gates and independently enumerate all post-pentagon masks. Run the actual hexagon tests, translate the marks to old core link indices and reconcile each row's exact counts and per-mask verdict fold to the pinned count receipt. Zero rows are already discharged by the prior exact symbolic conflict gates. At two prescribed active types per block, a second minimum-vertex cycle enumeration, literal cut deletion, and direct raw-mask predicates independently audit the gates.

For every not-transferred mask, independently reconstruct the subdivided graph, check eight real matching edges and sixteen distinct endpoints, and count **all induced edges on those endpoints**. Require that the induced count equals sixteen minus the number of induced components, precisely the forest test. Literal-edge DSU repeats this check for the first direct witness of each type and fixed separated indices. An exhausted cap, failed geometry check or unwitnessed mask aborts rather than certifying a case.

| Stage | Exact placements |
| --- | ---: |
| Raw cardinality (not scanned) | 252,924,504 |
| After square gate | 51,322,271 |
| After clean pentagons, literal geometry replayed | 2,909,141 |
| Old clean hex discharges | 2,832,371 |
| Pure clean hex discharges after old chart | 33,285 |
| Direct acyclic matching witnesses freshly verified | **43,485** |

The witness stage covers 4,661 rows, 3,878 actual expansions and 2,145 directly active types, with 2,145 extra DSU audits, 3,472,896 literal raw checks confined to 64 designated types, 43,486 greedy trials, 1,112,747 examined edges and zero fallback/exact nodes. Thus every marking is a proved transfer or a concrete independently verified induced-forest matching.

## Replay

The 32 intervals are [floor(j*4661/32),floor((j+1)*4661/32)). Four frozen witness receipts (0,8,16,24) are read-only and the other 28 are run sequentially. The driver checks the full count aggregate SHA, each individual count receipt SHA, exact block/row budgets, increasing original type IDs and complete disjoint coverage. Hard maxima per block: 146 rows, 137 actual expansions, 151,612 literal post-pentagon visits, 2,890 direct, 424 direct/type, 108,528 raw audits, four million symbolic calls and two million exact fallback nodes. One subprocess at a time, 180 MiB / 40 CPU / 50 wall. Final replay 0.890 seconds excluding compilation; all 28 receipts byte-identical.

Inputs: complete cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084 and sibling exactone-k1-opposite-hex-full-final.txt SHA-256 3c735729f616ce466ecdc2a9ca729db18916daffe64da0c32438c4542b40c93d. The prior count pilot, full count and witness pilot give respectively frozen-four-count, remaining-count and frozen-four-witness directories. All count receipt SHA values are in the count aggregate; witness receipt SHAs below are checked by the driver.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactone_k1_opposite_witness_rest.cpp -o verify_o22_t2_squarecore_exactone_k1_opposite_witness_rest
(ulimit -Sv 184320; python3 run_exactone_k1_opposite_witness_rest.py cores.txt exactone-k1-opposite-hex-full-final.txt frozen-four-count remaining-count frozen-four-witness fresh-empty-dir ./verify_o22_t2_squarecore_exactone_k1_opposite_witness_rest > exactone-k1-opposite-witness-full-final.txt)
sha256sum exactone-k1-opposite-witness-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| verify_o22_t2_squarecore_exactone_k1_opposite_witness_rest.cpp | 10fe020c7fe660244419e082ff108878edd86a88d71047dcb82184dcef28cb6a |
| run_exactone_k1_opposite_witness_rest.py | 5dbc0a0617dcad9f7aece7457ee4b4416f65265786cba20f4f1a01ff7c09fa50 |
| exactone-k1-opposite-witness-full-final.txt | 762908cd9f8c97876c49bdab34bd7f449f4db2543b3949a9bc70e0f1f820a9e9 |
| Frozen witness block 0 | e635f1e1bf7e592e9fc57e94b3efb7f32347e9bc8165005360a60aed5d31fd05 |
| Frozen witness block 8 | d6795c9b80da905555dc2bf5f52f3fb6dea5770afd5667b48b338e34421d4a56 |
| Frozen witness block 16 | d6b6234a22e8be4afb1246755c05e618554ba18de2d561ce1a9f23fe6d9beae1 |
| Frozen witness block 24 | 5961a955b96751406bf4d00cb2039cfd62f02b934bf4a675c2016c816f66f8c0 |

Frozen four checker SHA 0a60fa9720c1dc674fe2bf5eb6e79f34519d8553eeb8b58f2909571ceacef1d2; runner e0fdef790bea16b7afee3869be8396372db19d3fb3992991477bc773a27e9524; aggregate 496c243de8f1ea8d262d0bf94e2092b03bd14da19f19118978943fa4da7526cd. The complete witness aggregate binds each stdout SHA and actual verdict and witness folds; large separate receipts regenerate.
