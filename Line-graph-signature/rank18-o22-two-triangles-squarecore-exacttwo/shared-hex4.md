# Exactly two overlapping squares: four fixed shared-edge hexagon count shards

In the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), start with a cyclically-four-edge-connected cubic order-18 core of girth four and expand two independent centers to sterile triangles. The ordinary seed has order 22 and exactly two triangles. Exactly six eligible links are marked by a single subdivision. Select seeds with exactly two **surviving expanded** squares sharing an edge. The sibling exact-two symbolic count has 40,631 such types. This package tests only four fixed shared-order intervals j=0,16,32,48 with endpoints floor(j*40631/64). There is no witness search, no actual graph expansion, no full raw mask scan, and no other shared or disjoint hex stage in this package.

## Geometry specific to the marked shared-edge motif

Two distinct squares of a triangle-free cubic core that share any vertex must share an edge, since their two incident-edge pairs at that vertex overlap. Three shared vertices would induce the two-edge common path and two distinct alternative fourth vertices. Together these are an induced K_(2,3), a five-vertex shore of a nontrivial 3-cut, contrary to cyclically-four-edge connectivity. Sharing all four vertices would instead make a chord (triangle) or the same square. Thus the two surviving squares in this lane meet in one edge, and their union is a theta with path lengths 1,3,3 on six vertices, avoiding both centers.

This theta is induced: the degree-three branch vertices have no room for more internal links; extra links among the four other vertices either produce a core triangle or create a third square avoiding both centers and therefore surviving expansion. Exactly four spokes leave it. If two shared a core exterior neighbor, adjoining this neighbor to the six vertices would leave a cut of size at most three on a shore of size seven, again forbidden. The core exterior is connected because each component requires at least three links, and there are only four. Expansion preserves the connected exterior and distinct exterior neighbors. Each chosen center in the exterior can prohibit at most its one spoke; equivalently two, three or four spokes are eligible. The checker validates these facts on every pilot type directly in the core.

The square gate deletes all seven theta interiors. Each opposite-spoke pair on either square includes one of the other square's interior links, already deleted, since it contains one endpoint of their shared edge. Thus the 21 eligible links minus seven interiors are entirely conflict-free after the square gate, with exactly choose(14,6)=3,003 survivors per type. No extra theta mark transfer is assumed in the hex count. The pinned [square](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) and [clean pentagon](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) filters are used unchanged.

A clean induced hexagon cannot enter an expanded triangle: one internal triangle link yields duplicate exterior neighbors, and a two-link path leaves a chord. Its exact core projection is an induced ring avoiding both centers with connected exterior, with any repeated exterior core neighbor split by being a chosen center. Hence the [old exact hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure four-plus rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) can be evaluated on every post-pentagon independent six-set without constructing an expanded graph. Old chart takes priority. All projected rows and zero counts tie exactly to the prior symbolic count. A cap or mismatch aborts.

| Shard | Half-open shared ordinals | Types | Post-pentagon | Old hex | Pure hex | Direct obligations |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 0 | [0,634) | 634 | 407,238 | 317,634 | 19,883 | 69,721 |
| 16 | [10157,10792) | 635 | 503,135 | 407,836 | 24,428 | 70,871 |
| 32 | [20315,20950) | 635 | 512,120 | 447,849 | 22,473 | 41,798 |
| 48 | [30473,31108) | 635 | 427,116 | 326,523 | 26,771 | 73,822 |
| **Total** | | **2,539** | **1,849,609** | **1,499,842** | **93,555** | **256,212** |

There are 2,242 active post-pentagon types and 1,910 direct-active types, with max 3,003 direct per type. The remainder of this pilot is exactly 38,092 types, 34,391 post-pentagon-active and 30,244,633 projected masks. Other disjoint types were counted by a separate package, not here.

| Marked theta spokes in a post-pentagon mask | Old | Pure | Direct, not attempted |
| ---: | ---: | ---: | ---: |
| 0 | 150,990 | 20,359 | 18,064 |
| 1 | 582,458 | 39,645 | 82,289 |
| 2 | 579,618 | 26,685 | 106,125 |
| 3 | 174,538 | 6,584 | 45,373 |
| 4 | 12,238 | 282 | 4,361 |

In the pilot 166 / 1,141 / 1,232 types have respectively 2 / 3 / 4 eligible theta spokes. The counting executable streams exact verdicts and row/net outcomes; this is not evidence that all markings in any still-active type have witnesses.

## Replay

Verify the complete [smoothing core file](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, exacttwo-count-final.txt SHA-256 12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca, plus exacttwo-block-bounds-final.txt SHA-256 35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exacttwo_shared_hex4.cpp -o count_o22_t2_squarecore_exacttwo_shared_hex4
(ulimit -Sv 153600; python3 run_exacttwo_shared_hex4.py cores.txt exacttwo-count-final.txt exacttwo-block-bounds-final.txt fresh-empty-dir ./count_o22_t2_squarecore_exacttwo_shared_hex4 > exacttwo-shared-hex4-final.txt)
```

One worker at a time, 150 MiB/30 CPU/40 wall, exact interval and row caps including <=702,169 post-pentagon visits per shard, <=3,003 per type, and no witness code. Observed all four plus hashing 0.562 seconds.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exacttwo_shared_hex4.cpp | 94b323560658165aa3641bbdde6e4f5b4104e0e8674dfe2791069bbee56f7be2 |
| run_exacttwo_shared_hex4.py | faf7e0edeccb47cf418076be432a2d6fd886ea52f1168ba3ed776b5d055b2abc |
| exacttwo-shared-hex4-final.txt | f065aa9498e9ea843311afb851aada1d9c1dca42a3637af42ea5d7bbedf886a3 |
| Shard 0 receipt | da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30 |
| Shard 16 receipt | 9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165 |
| Shard 32 receipt | 82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7 |
| Shard 48 receipt | 63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691 |
