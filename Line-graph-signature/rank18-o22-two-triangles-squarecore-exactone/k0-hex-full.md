# Complete k=0 projected hexagon count for exactly one surviving expanded square

## Scope and result

In the [pinned square-core expansion census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), start with a simple cyclically-four cubic order-18 core of girth four, expand two independent centers into sterile triangles, and require exactly one surviving expanded square. Ordinary order is 22. Subdivide six distinct eligible links once each; internal triangle links and triangle spokes are ineligible. **This count-only result covers the 8,412-type k=0 subfamily**, where neither pair of opposite square spokes has both links eligible. It does not cover k=1/2 or any other strata/ranks. No literal graphs are expanded and no matching is searched here.

| Stage | Exact placements |
| --- | ---: |
| Raw cardinality, not scanned | 456,468,768 |
| After square gate | 104,106,912 |
| After clean pentagons | 4,865,372 |
| Discharged by old clean hexagon | 4,773,708 |
| Discharged by pure clean hexagon after old chart | 34,380 |
| Direct obligations, **not attempted** | **57,284** |

Post-pentagon cases occur on 6,921 types; direct obligations occur on 4,704 types, at most 487 each. Known local transfers fully discharge all markings of the other 3,708 types. Among post-pentagon-active types, there are 6,454 with a clean hexagon and 17,384 clean hex incidences. Out of scope: k=1 has 120,877 types / 114,358 post-pentagon-active / 193,317,798 projections; k=2 has 141,607 types / 138,574 active / 340,969,631 projections.

## Geometric and computational exactness

The [immutable smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) and exact automorphism quotient of independent center pairs give the inherited type ordering. Any surviving square avoids both chosen centers (otherwise it would contract below core girth). Its square exterior neighbors are distinct and its exterior is connected, as proved in the sibling symbolic count. Eligibility excludes square spokes ending at selected centers. With two centers total, defeating both opposite-spoke conflicts is exactly the condition that the two centers occur at the distinct outside neighbors of **adjacent** square vertices. Each checker row verifies that precise label geometry. The [square transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes all four internal links, leaving 17 eligible links without further square conflicts, so every type has 12,376 post-square markings. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) defines an exact conflict graph whose independent six-sets account for all post-pentagon markings. The checker re-derives every per-type pre-hex row including zero rows.

A clean induced expanded hexagon cannot meet a triangle: one internal triangle edge gives two identical exterior neighbors; a two-link triangle path has a chord. Its core projection is an induced hexagon avoiding both centers, with connected exterior (contraction of the exterior triangles preserves connectivity) and every repeated core outside neighbor a chosen center (expansion splits the ports). The checker tests these exact geometry conditions and uses the old and pure hexagon transfers below only then. It visits each exact post-pentagon six-set once in increasing edge order. An [old-chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) pattern must match the internal marks exactly, and its spokes must be a subset of the actual marked spokes. Otherwise test the [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). These transfers are local and do not require the expanded seed to be triangle-free. No additional square-plus-triangles transfer is assumed.

## Exact replay and bounds

Partition by 32 half-open intervals with endpoints floor(j*8412/32). Verify original exact-one symbolic rows, interval counts and row SHA-256, and independently recompute every pre-hex row and receipt fold. Four SHA-bound earlier count receipts (blocks 0,8,16,24) are used read-only; the 28 other blocks run sequentially with exact individual source-row and interval caps, at most 263 rows, 231 active types, 257,602 projected masks per block and 12,376 per type. The aggregate checks every row and all fixed pilot receipts; it records exact types, totals and per-block SHA/folds. One process, 180 MiB/40 CPU/50 wall. Observed finalized count replay 1.411 seconds after compilation; all 28 receipt files byte-identical on rerun.

Potential later witness workloads, **not run here**: max 231 actual active expansions per block, 257,602 literal post-pentagon decisions, 2,679 direct per block, 169 direct-active types/block, 487 direct/type. Keeping only the four frozen spread shards initially would require 861 actual expansions, 583,189 literal decisions and 6,372 direct witnesses total, with maxima 219 / 187,333 / 2,134 per block and 265 direct/type.

Inputs: cores.txt from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; sibling exactone-count-final.txt SHA-256 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0; exactone-k0-block-bounds-final.txt SHA-256 3ec3205b62f2f09a4cafddad2dd137c1cb0e20626e2750ceb1704a6522671bfe; and frozen-four from the sibling spread pilot.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone_k0_hex_rest.cpp -o count_o22_t2_squarecore_exactone_k0_hex_rest
(ulimit -Sv 184320; python3 run_exactone_k0_hex_rest.py cores.txt exactone-count-final.txt exactone-k0-block-bounds-final.txt frozen-four fresh-empty-dir ./count_o22_t2_squarecore_exactone_k0_hex_rest > exactone-k0-hex-full-final.txt)
sha256sum exactone-k0-hex-full-final.txt
```

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone_k0_hex_rest.cpp | c9faef35feb48ddd4e7228913fdf16fc6eefab347b3fbba02e69f337693a0ec0 |
| run_exactone_k0_hex_rest.py | 893481969e360bfdab5774ee3f03f5cbf17489c7ab6636eafa1eda4748f4a659 |
| exactone-k0-hex-full-final.txt | 8ba6c7d4648166f5e72acfcec57a3d8ecd74c6e2fe807bf1c1df4335a157a8cf |
| Frozen receipt 0 | 00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa |
| Frozen receipt 8 | 325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330 |
| Frozen receipt 16 | 53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0 |
| Frozen receipt 24 | 849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08 |
