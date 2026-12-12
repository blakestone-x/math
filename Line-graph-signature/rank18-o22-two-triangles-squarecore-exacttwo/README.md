# Exactly two surviving expanded squares: symbolic square/pentagon count

## Scope and result

Start from the [pinned two-sterile-triangle square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md). The core is simple, cubic, cyclically-four-edge-connected, of order 18 and girth exactly four. Expand two independent centers to triangles. The resulting ordinary-order-22 seed has two triangles; neither an internal triangle link nor a spoke is markable. Choose exactly six distinct markable links to subdivide once. This result concerns the **192,209** types with **exactly two squares after expansion**. Other square strata, other triangle counts, and other ranks/orders are outside scope.

Of **10,430,029,176** possible placements on the pinned representatives, **266,999,055** survive the square gate and **82,696,404** survive both square and clean-pentagon gates. The latter occur on 171,333 types, at most 3,003 per type. Therefore **20,876** entire types are settled by the two earlier local transfers alone. The full raw space was not scanned; no hex search or matching was attempted, and this is not a full witness theorem for the stratum.

## Geometry: overlapping versus disjoint squares

A square in the expanded graph avoids both triangles and corresponds to a core square avoiding both centers: any visit to a triangle would shorten its projected square below core girth four. Distinct squares of the triangle-free cubic core can share zero or two vertices only. At any shared vertex they share an incident edge, because each uses two of the three incident edges. If they share three vertices, the induced subgraph on these three vertices is an identical length-two path in each square. The two alternative fourth vertices and the shared path then induce K_(2,3): the degree-three vertices are the endpoints of the common path; adjacency among the other three vertices would form a triangle. This five-vertex set has cut size three, forbidden by cyclically-four edge connectivity. Sharing all four vertices would give a chord or the same square. Thus a pair that shares two vertices shares exactly one edge.

In the shared-edge case, the union of their interiors comprises seven links all eligible before filtering. After deleting those links, each pair of opposite spokes of either square has a deleted link: at each endpoint of the shared edge, the next non-shared edge of the other square is one of the first square's spokes. Each opposite-spoke pair uses one of these two endpoints. Therefore no remaining opposite-spoke conflict exists and the square survivor count is exactly choose(14,6)=3,003 on each overlapping type. In the disjoint case the eight square interiors leave only thirteen links, so the square survivor count is at most choose(13,6)=1,716.

| Surviving square configuration | Types | Placements after square | Placements after pentagon | Types with any survivors |
| --- | ---: | ---: | ---: | ---: |
| Disjoint | 151,578 | 144,984,162 | 50,602,162 | 134,700 |
| Sharing an edge | 40,631 | 122,014,893 | 32,094,242 | 36,633 |
| **Total** | **192,209** | **266,999,055** | **82,696,404** | **171,333** |

## Symbolic count and independent audit

Regenerate the 5,646 cores from the [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md), and use exact automorphism backtracking to take the minimum independent pair of each orbit. The total 711,396 labeled pairs and 622,497 orbit representatives reconcile with the parent census. Select exactly the types with two surviving squares. Counts are markings on each fixed representative, not a second quotient by mark symmetry.

Each expanded square is clean: an opposite repeated exterior neighbor would create a forbidden nontrivial five-vertex 3-edge cut; adjacent repeat would create a triangle touching the square. Four spokes cannot support two exterior components. Thus the [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges internal marks and opposite marked spokes. A clean expanded pentagon must avoid the two triangles: use of one triangle edge gives a repeated exterior vertex, or two give an internal chord. A clean pentagon thus corresponds exactly to an induced core pentagon avoiding both centers, with every repeated core exterior neighbor contained in the selected center pair (whose expansion splits the ports). Connectedness of the exterior is preserved by expansion and confirmed from the core. The [clean pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), used with triangles in [the earlier sterile-three-triangle proof](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md), discharges two internal marks or the specified internal/spoke pairs. Unclean pentagons are ignored.

Square interior removals and both gates' conflict pairs define a graph on eligible links. For each stage count six-sets by an exact recursion branching on a conflicting link: omit it, or choose it and remove its conflict neighbors. These are disjoint exhaustive cases; an impossible cardinality gives zero and a conflict-free remainder gives a binomial coefficient. No list of full raw placements is generated. The exact count programs log one row per type, including zero rows, with overlap, both counts, exact IDs and center mask. There are 138,015 types with a clean pentagon, 203,929 incidences and at most five on a type. Call total 5,176,960, max 104/type, 36 memo entries max, 28,981 memo hits. Full count fold 2532c40cebccdbbb.

For an independent audit, fix the midpoint ordinal floor((2j+1)*192209/32) for j=0,...,15 in the inherited exact-two order. Construct only these sixteen seed expansions. The construction checks literal triangle contraction, eligibility, square survival and cut classification. The audit independently identifies their actual triangles and all actual four/five-rings by two enumerations (least vertex and least edge). Its literal filter computes the two decisions on every raw six-set; they must agree per mask with separately constructed conflict graphs, and per type with the symbolic counts on the core. Exactly 868,224 such raw decisions; 21,677 square and 11,975 pentagon survivors and all 16 fixture rows matched. The final exact per-mask fold is d537dc89e2d43eed. No hexagon or witness routine is used by this package.

## Exact count-only sharding budgets

These are proposed split sizes only; no shard ran a hex filter. The block manifest stores exact row SHA, type count, active count, and square/pentagon totals per half-open ordinal interval. The easy-to-review geometry split keeps disjoint and shared-edge classes separate.

| Projected split | Blocks | Max rows | Max post-pentagon active types | Max post-pentagon cases |
| --- | ---: | ---: | ---: | ---: |
| All types | 128 | 1,502 | 1,446 | 957,201 |
| Disjoint only | 128 | 1,185 | 1,132 | 560,606 |
| Shared edge only | 64 | 635 | 611 | 702,169 |

## Replay

Use the complete smoothing output cores.txt, SHA-256 75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084. Keep assertions enabled.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exacttwo.cpp -o count2
g++ -O3 -std=c++20 -Wall -Wextra -pedantic audit_o22_t2_squarecore_exacttwo.cpp -o audit2
(ulimit -Sv 153600 -t 30; timeout 40s ./count2 cores.txt > exacttwo-count-final.txt)
(ulimit -Sv 153600 -t 30; timeout 40s ./audit2 exacttwo-count-final.txt > exacttwo-audit-final.txt)
python3 exacttwo_symbolic_block_bounds.py exacttwo-count-final.txt > exacttwo-block-bounds-final.txt
```

Shell limits are 150 MiB, 30 CPU seconds and 40 wall seconds per stage; observed 0.515/0.027 seconds for count/audit, excluding compilation. The count caps 192,209 rows, 711,396 labeled pairs, 16 actual pilot expansions, 30 million DP calls and 100,000 per type; the audit caps 868,224 raw decisions. Exact output assertions and a SHA check on the block-plan input fail closed. The large count stream need not be committed because it can be regenerated byte identical.

| Artifact | SHA-256 |
| --- | --- |
| count_o22_t2_squarecore_exacttwo.cpp | 0770bf4d085381b6e4e66b699993b395a2c186cb1b1d302a3c24e8e410ee651d |
| audit_o22_t2_squarecore_exacttwo.cpp | a856084f2852c8f21fe322f1171f4b51a7f3a4a530b19464a21167019b866245 |
| exacttwo-count-final.txt | 12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca |
| exacttwo-audit-final.txt | eea10889f48cf81660048487a246e0a9aa8aa805786edf3d979955d90396c2d5 |
| exacttwo_symbolic_block_bounds.py | f227cd902a1bf443b276bfe2e7a50fd80b9508cf61deea4efd96fa946561a8ac |
| exacttwo-block-bounds-final.txt | 35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b |
