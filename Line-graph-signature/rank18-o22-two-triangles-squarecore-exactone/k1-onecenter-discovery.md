# One-center k1 discovery: the exact 55-type three-spoke fan

## Scope and arithmetic result

In the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), take exactly one surviving square after independent center-pair expansion into two sterile triangles. Both triangle links and spokes are ineligible; mark exactly six distinct eligible links, each once. Ordinary order 22 comes from a cyclically-four cubic order-18 core of girth four. In the **one-center k1** branch, exactly one chosen center a is a square exterior neighbor; the other center b is outside those four neighbors. k1 records that exactly one opposite square-spoke pair still has both links eligible.

The **fan3** subfamily is where b neighbors all three other exterior neighbors of the surviving square. The frozen rows yield exactly **55 types, on 54 cores, all 55 post-pentagon-active**. Their preexisting post-pentagon counts sum to **6,731**, max **435** per type. Post-square counts sum to 605,605; raw marking cardinality 2,984,520, not scanned. This package is discovery/sizing only: no new mask, expanded graph, hexagon or witness was computed.

| Second center's neighbors among the other three square spokes | Exact one-center types | Active | Preexisting post-pentagon projections |
| ---: | ---: | ---: | ---: |
| 0 | 64,510 | 61,503 | 125,269,953 |
| 1 | 46,595 | 44,112 | 61,783,782 |
| 2 | 5,056 | 4,810 | 3,348,191 |
| 3 | **55** | **55** | **6,731** |
| **Total** | **116,216** | **110,480** | **190,408,657** |

Other small geometry buckets identified but not evaluated: distance from b to the square 2, one other square neighbor and two common a/b neighbors gives 251 types, 9,460 projections; distance 2, two other square neighbors and one common neighbor gives 523 types, 29,847 projections. Full center4 (two common neighbors) is 1,460 types, 484,777 projections. These are exact sums of unchanged rows, not new filter results.

## Exact selection and portable geometry

The [pinned core list](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) exhausts all 5,646 exact core graphs. A surviving expanded square is a core square avoiding the centers; meeting a triangle would shorten it below core girth four. Each core square has four distinct outside neighbors (an adjacent repeat gives a triangle and an opposite repeat gives a forbidden 5-vertex 3-cut). Enumerate squares as pairs of opposite vertices and their two common neighbors. Independently obtain fan3 candidates by selecting the first center a among those outside neighbors, intersecting the neighborhoods of the other three for candidates b, rejecting any b in or touching the square and any adjacent pair a,b, and rejecting pairs leaving a second square alive. This finds 58 labeled fan3 pairs on exactly 54 cores. Separately scan the pinned prior exactly-one rows and classify each unique surviving square by literal old core adjacency; one-center k1 is the complement of the independently pinned opposite-center k1 selector within k1. The two fan3 definitions agree on every selected orbit row, and every labeled candidate core contributes at least one exact orbit. Classifying fan3 is invariant under core automorphisms, so intersecting with the exact canonical prior type order cannot lose an orbit.

The fan3 core module consists of the four square vertices, the three other exterior neighbors and center b. This induced subgraph has eight vertices and ten links: four square links, three square-to-intermediate links, and three links from those intermediates to b. Extra links among the intermediates cause a triangle through b; another square link or square-to-intermediate link is a chord or repeated square exterior neighbor; b has no link to the square. The four external links go to distinct exterior vertices, since adding a repeated outside neighbor would give a forbidden nontrivial cut of size at most three on nine vertices. The exterior is connected because each component requires at least three of the four spokes. This also forces a,b to have no common neighbor in the fan3 case (a is already the unique neighbor reached from the fourth square vertex; any common neighbor would be one of the intermediates, generating a repeated module neighbor).

Expand b inside the module, adding two vertices and three internal links without changing its four ports, and expand a outside. The resulting induced ten-vertex module still has four distinct ports and connected exterior. After the already pinned [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), only the three square-to-intermediate internal links can be marked inside the module; they contain one forbidden opposite pair. Three exterior links are eligible; the fourth reaches the sterile a triangle, and the port-neighbor uniqueness keeps the other three distinct from it. These are exact geometric facts, not an asserted compound transfer. The selected row SHA-256 is c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd. The 16 interval budget maxima are 4 types and 1,042 projected masks, .435k max per type, so all 55 are a small feasible conditional next count scope. No such count was attempted here.

## Safe batching for later broad arithmetic

The frozen one-center rows have monotone core IDs. Divide into 1,024 logical equal ordinal intervals: exact maximum 114 types, 114 post-pentagon-active, 496,219 projected masks and 17 distinct cores per block. Preserve the independent original-row SHA of every block. To avoid 1,024 whole-core rescans, load the frozen rows and catalogue once into an indexed driver and bundle adjacent blocks into sequential packed subprocess jobs containing only their necessary core entries and row ranges. Each worker precomputes core cycle data once per core in its pack. For monotone core IDs, if a core is in two adjacent nonempty packs its rows straddle that boundary; each boundary straddles at most one core. Thus total core incidences across B contiguous packs are bounded by C+B-1. Here C=5,196 cores have one-center rows. Exact arithmetic results from the frozen rows:

| Adjacent logical blocks per packed job | Packed jobs | Core incidences | Max rows/job | Max projected masks/job |
| ---: | ---: | ---: | ---: | ---: |
| 8 | 128 | 5,316 | 908 | 2,467,697 |
| 16 | 64 | 5,256 | 1,816 | 3,872,897 |
| 32 | 32 | 5,226 | 3,632 | 7,191,682 |

The logical-block per-type/mask caps and independent receipt identities remain unchanged inside the pack. A future worker can require per-pack sums and exact smaller per-block counts, timing/memory limits, and atomic acceptance of each receipt; these computations have **not** been run here. The budget table is only arithmetic from prior counts.

## Replay

```sh
(ulimit -Sv 184320 -t 20; timeout 30s python3 discover_exactone_k1_onecenter.py cores.txt exactone-count-final.txt exactone-k1-opposite-selector-final.txt > exactone-k1-onecenter-discovery-final.txt)
sha256sum discover_exactone_k1_onecenter.py exactone-k1-onecenter-discovery-final.txt
```

Inputs: cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084; symbolic exactone count 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0; opposite selector 54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66. Source SHA-256 8a8d6fb0d976450304a636ccbf819f61d552243bbfde3ef23c8fa5bc24b1a915; output SHA-256 d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62. Observed 2.020 seconds. The final report includes the 55 selected source rows and the exact block row-hash/budget tables. No new expanded geometry or six-mark work is in this replay.
