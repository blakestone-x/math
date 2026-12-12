# Exact sizing of the opposite-center k=1 geometry

## Scope and result

In the [pinned square-core expansion census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), expand two independent vertices of a simple cyclically-four-edge-connected cubic order-18 core of girth four into sterile triangles. The ordinary seed has order 22 with exactly two triangles; triangle links and spokes are ineligible when six distinct links are subdivided once. Select the exactly-one-surviving-square, k=1 types (one opposite square-spoke pair has both links eligible) with **both centers among the exterior neighbors of the square, occupying opposite spoke positions**.

This selection is exact: **4,661** types on **2,645** cores, **51,322,271** placements after squares, **2,909,141** after clean pentagons, on **3,878** active types, max **11,011** per type. The raw cardinality **252,924,504** was not scanned. The other k1 geometry remains 116,216 types, 110,480 active and 190,408,657 post-pentagon cases. This sizing does not classify any new marking beyond the sibling symbolic count: no hex, literal expanded graph or witness was computed.

## Exact selector and proof

An expanded square cannot enter either designated triangle, since the projection would shorten below core girth four. Thus the square is a core square avoiding the centers. The core square is induced. Its exterior neighbors are distinct: a repeat at adjacent vertices makes a triangle in the core; at opposite vertices it gives a forbidden nontrivial five-vertex 3-cut. Hence each square has exactly two possible pairs of opposite exterior neighbors. The selector enumerates core squares by closed paths, independently cross-checks their exact vertex sets by common neighbors of opposite vertex pairs, examines only those two center candidates per square, rejects adjacent centers, and rejects candidates leaving any other square unhit. There cannot be duplicate retained pairs on two different squares, since each retained pair permits exactly one surviving square. Conversely, every pair in this geometry appears among those two candidate pairs and survives the rejection tests.

This produces 13,925 squares over the 5,646 cores in the [pinned exact core catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), hence 27,850 candidate pairs. Exactly 2,231 are rejected for adjacency and 20,447 further ones for a second surviving square, leaving 5,172 labeled candidates. Intersect candidate keys (core ID, pair mask) with the pinned exact-one orbit representative rows. Being opposite exterior neighbors of the unique surviving square is invariant under every core automorphism, so intersecting with canonical orbit representatives preserves each orbit exactly once. This selects 4,661 representatives and the same 2,645 active cores. Each retained row is independently checked for its two affected square vertices being opposite and for leaving exactly one square. Other k1/k2 types are only read from frozen symbolic rows, not subjected to any expansions, matching or projected mask scanning.

On these opposite centers, only the other two square spokes are eligible, and they too are opposite. The [square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) removes all four square interior links and forbids both of the two eligible spokes marked simultaneously. Thus every counted pre-pentagon row is choose(17,6)-choose(15,4)=11,011, matching the authoritative count. The post-pentagon tally is a sum of preexisting exact rows, not a new mask run. Geometrically, the square and its two attached sterile triangles form an induced ten-vertex module with six external spokes, of which only the two opposite square spokes are eligible and at most one can be marked after the square rule. This last observation is not a claimed clean-boundary transfer: some external neighbor coincidences could matter to any new module argument.

## Deterministic budget and proposed next pilot

Select 32 half-open intervals with endpoints floor(j*4661/32) from those rows in their original census order. Write exact source row SHA, row count, active count and pre/post-pentagon sums for every block. Exact maxima: 146 rows, 137 active types, 1,607,606 post-square, 151,612 post-pentagon and 11,011 per type. Proposed next **count-only hex** pilot is only j=0,8,16,24, not attempted in this package:

| Block | Interval | Types | Post-pentagon active | Post-pentagon projections |
| ---: | --- | ---: | ---: | ---: |
| 0 | [0,145) | 145 | 119 | 80,308 |
| 8 | [1165,1310) | 145 | 116 | 111,826 |
| 16 | [2330,2476) | 146 | 128 | 115,667 |
| 24 | [3495,3641) | 146 | 103 | 82,876 |
| **Total** | | **582** | **466** | **390,677** |

## Replay

Inputs: cores.txt SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084, and exactone-count-final.txt SHA-256 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0.

```sh
(ulimit -Sv 184320 -t 20; timeout 30s python3 select_exactone_k1_opposite.py cores.txt exactone-count-final.txt > exactone-k1-opposite-selector-final.txt)
sha256sum select_exactone_k1_opposite.py exactone-k1-opposite-selector-final.txt
```

Hard arithmetic work caps: 5,646 cores, 13,925 core squares, 27,850 opposite-center candidates, 270,896 source rows and exact asserted counts throughout. Final sizing replay 1.743s, byte identical. Selected original row stream SHA-256 c1612f4da20d0cdd9e869ae33e7f935fb539b5a72efef59bd96558e336322277. Full selector source SHA-256 7bfb8008b558e58f9b27a7926adffc073f896a1b1ab738564e5c71d5c1f3ddef; full selector output including block budgets SHA-256 54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66. Large row streams need not be committed because they regenerate to those hashes.
