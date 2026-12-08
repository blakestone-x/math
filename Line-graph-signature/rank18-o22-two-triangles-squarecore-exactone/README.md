# Exactly one surviving expanded square: symbolic square/pentagon count

## Scope and result

Use the [pinned square-core expansion census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). Start from a simple cyclically-four-edge-connected cubic order-18 core of girth four and expand two independent vertices into sterile triangles. The ordinary seed has order 22 and exactly two triangles. Subdivide six distinct links once each, with triangle links and spokes ineligible. This result concerns only **270,896** types having **exactly one surviving expanded square**. Other counts of surviving squares, other triangle counts, other core girths and ranks are outside this result.

Of **14,699,900,544** possible labeled placements on the pinned representatives, **2,812,070,027** survive the square gate and **539,152,801** remain after clean pentagons, on 259,853 types. The two transfers already settle every marking on **11,043** entire types. This is symbolic count plus 16 fixed literal audits only: no full raw scan, hex partition or matching search was done. It gives no matching claim for the 539,152,801 remaining cases.

## Closed-form square gate

The surviving square cannot meet either designated triangle since contraction would shorten it below the core girth (four). Thus each expanded square comes from a core square avoiding the centers. It is induced; an adjacent repeated outside neighbor makes an intersecting triangle, and an opposite repeat makes a five-vertex nontrivial 3-cut. Four distinct spokes cannot supply two exterior components with at least three links each. This verifies the clean hypotheses of the [pinned square rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md).

There are 21 eligible links; deleting the four square interior links leaves 17. Let k be the number (0,1,2) of opposite-spoke pairs with both links eligible. The two possible conflict pairs are disjoint, since the square has four distinct spokes. Thus the square survivors per type equal choose(17,6) minus k times choose(15,4), plus choose(13,2) if k=2, by inclusion-exclusion. These are exactly **12,376 / 11,011 / 9,724** for k=0/1/2. The solver checks this independently against every symbolic count. In particular k=0 means the two centers occupy distinct square exterior neighbors at adjacent square vertices: both opposite pairs must be hit, and there are only two centers. This is a geometric subfamily, not a conclusion about the larger k strata.

| Eligible opposite pairs k | Types | Post-square placements | Post-pentagon placements | Types active after pentagon |
| ---: | ---: | ---: | ---: | ---: |
| 0 | 8,412 | 104,106,912 | 4,865,372 | 6,921 |
| 1 | 120,877 | 1,330,976,647 | 193,317,798 | 114,358 |
| 2 | 141,607 | 1,376,986,468 | 340,969,631 | 138,574 |
| **Total** | **270,896** | **2,812,070,027** | **539,152,801** | **259,853** |

## Exact counting and independent audit

Regenerate the 5,646 exact core inputs from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md). For each, enumerate its exact vertex-bijection automorphisms by exact row adjacency and distance-shell tests, and order the minimum independent pair representatives as in the original census. Reconcile all 711,396 labeled pairs and 622,497 full orbit representatives before accepting the exactly-one slice. This uses markings on each fixed type representative, not further quotienting by stabilizers.

A clean pentagon in the expanded graph cannot enter either triangle: one triangle edge gives a repeated exterior neighbor and two give a chord. Its core pentagon is induced, avoids the centers and has a connected exterior; any repeated outside core neighbor must be a chosen center so its triangle expansion separates the ports. Those and only those rings qualify for the [pinned clean-pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), tested in triangle-containing seeds in the [three-triangle certificate](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). Its forbidden pairs of internal marks and internal/spoke marks make a conflict graph together with the square constraints.

Symbolic counting branches on a conflicting link by omitting it, or choosing it and deleting all its conflict neighbors. The branches are disjoint and exhaust the independent six-sets; terminal conflict-free counts use a binomial coefficient. Memoization resets between the square and pentagon stages. The maximum number of survivors on one type is 12,376 at either stage. Total exact DP recursion calls 11,832,746, maximum 162 per type, maximum 77 memo entries with 108,191 hits. There are 240,637 types with a clean pentagon, 461,172 clean incidences and at most six per type. Complete per-type count fold 6d189ea9f9be942b; the source emits every row, including the exact zero rows.

Fix 16 midpoint ordinals floor((2j+1)*270896/32), j=0,...,15, in the exact-one order before counting marks. Expand only these 16 types, independently checking triangle contraction, markable links, cut classification and the exact square sets. In the audit program, enumerate actual expanded rings by two independent methods (least vertex and least edge) and test the geometry. All 54,264 raw six-sets per fixture are checked with literal square and pentagon rules; their individual acceptance must agree with the optimized conflict graph, and their totals must match the core-route symbolic count. The 868,224 literal audits gave 167,167 post-square and 48,743 post-pentagon on 15 active types, no disagreement, fold f411c4266796b233. No hexagon or matching work is included.

## Replay

Use the exact complete cores.txt output SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084. Keep assertions enabled.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactone.cpp -o count1
g++ -O3 -std=c++20 -Wall -Wextra -pedantic audit_o22_t2_squarecore_exactone.cpp -o audit1
(ulimit -Sv 184320 -t 40; timeout 50s ./count1 cores.txt > exactone-count-final.txt)
(ulimit -Sv 184320 -t 40; timeout 50s ./audit1 exactone-count-final.txt > exactone-audit-final.txt)
sha256sum exactone-count-final.txt exactone-audit-final.txt
```

Hard per-stage bounds: 180 MiB address space, 40 CPU and 50 wall seconds. The counter caps 711,396 labeled pairs, 270,896 exactly-one rows, 16 actual expansions, 60 million recursion calls (100,000 per type and at most 100,000 per-type memo entries); the audit caps 868,224 literal raw masks. Observed final replay 1.125 and 0.038 seconds after compilation. The large row stream may be regenerated instead of committed.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exactone.cpp | 98cc3a8651578e772518d78afe81b5f51487bd7ae231e454f29579048bf36cfc |
| audit_o22_t2_squarecore_exactone.cpp | 448313c725d17e6b825b5b87749cf037727ebde36f6e6eb3413daecf4695846f |
| exactone-count-final.txt | 7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0 |
| exactone-audit-final.txt | f36809a47f7d2ee0f565ba7379348c7755a6eaf30246513e43a757baab2b7204 |
