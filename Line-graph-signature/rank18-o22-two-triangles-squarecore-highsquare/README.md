# Complete rank-18 high-square stratum for two sterile triangles

## Theorem and precise scope

Take a simple cyclically-four-edge-connected cubic core (J) of order 18 and girth **exactly four**, and choose two independent vertices. Replace each chosen vertex by a triangle, attaching the three original incident links to distinct ports. Let (K) be the resulting cubic ordinary seed, of order 22 and with exactly two triangles. Require at least four squares in (K) (not merely in (J)). A sterile triangle has neither its internal links nor any spoke marked. Subdivide exactly six distinct remaining links of (K), once each. **Every resulting graph has an eight-edge acyclic matching:** the induced graph on its sixteen matched endpoints is a forest.

The cases are exactly the **7,795** types in the [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) with four, five or six surviving expanded squares. The [pinned smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) gives all 5,646 eligible cores with exact canonical adjacency equality. Different representatives of a center-pair orbit lead to isomorphic expanded seeds; every mark placement is covered on the fixed representative, without quotienting markings. The remaining **614,702** square-core expansion types, other core girths, other ordinary orders, and other triangle counts are outside this theorem. In particular this is not an unrestricted rank-18 result.

## Geometric and combinatorial coverage

A square of (K) necessarily avoids the designated triangles: a visit would shorten it to a cycle of length below four when contracting the triangle, contradicting the core girth. Conversely every core square avoiding the centers survives. For clean cycles of length at least four, the parent proof gives a stronger equivalence. A one-link path through a triangle exposes the same unused exterior vertex at its two ends; a two-link path leaves a chord. Consequently a clean induced ring in (K) comes from an induced core cycle avoiding the centers. Its exterior is connected exactly when the core exterior is connected, and its outside neighbors are distinct exactly when any repeated exterior core neighbor is a chosen center (its triangle expansion provides distinct ports). The count program computes these core predicates literally with exact edge masks. All induced cycles of lengths 4–6 in this cyclically-four order-18 core have connected exterior: a disconnected exterior would have at least two components, requiring at least three outgoing links each; a 3-cut would force each to be a singleton, giving a graph of order at most eight.

Every square is clean in the expanded graph. It cannot have a chord or share an edge with a triangle. A repeated exterior neighbor at opposite positions would create a five-vertex 3-cut side; these expansions have no nontrivial 3-cut other than a designated triangle side, by the pinned contraction/expansion argument. Exterior connectivity follows from the four spokes. Thus the [square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) discharges any internal mark or opposite marked spokes. The [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) discharges two internal marks or its specified internal/spoke pairs only on a clean induced pentagon. Use the [old chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure four-plus internal-mark filter](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) only for clean induced hexagons, with the old chart taking priority. The chart fixes the internal marks exactly; marked spokes may include the listed subset. All four local comparisons transfer an eight-edge matching within this rank; none requires global absence of triangles.

Treat the eligible links as a conflict graph after removing square interiors. Opposite-square spokes conflict, as do exactly the listed clean-pentagon pairs. Independent six-set counting by a choose-or-omit recursion gives the exact square and pentagon survivor counts. Each such six-set is then generated once by choosing remaining eligible edges in increasing index order and deleting a choice's conflict neighbors. The count program processes **exactly 18,189** post-pentagon masks, with no raw marking scan and no actual expansions or matching search. It records every type, including zero rows, and the exact old/pure/direct counts and local verdict fold. Counts agree with all 16 [sibling pilot](pilot.md) fixture rows.

| Stage | Placements |
| --- | ---: |
| Raw cardinality over all 7,795 types (not scanned) | 422,987,880 |
| After squares | 27,776 |
| After clean pentagons | 18,189 |
| Old clean hexagon discharges | 4,029 |
| Pure clean hexagon discharges, after old chart | 3,550 |
| Direct witness checks, all passed | **10,610** |

The separate witness pass trusts only a SHA-256-matched count manifest, recomputes each type's entire row and verdict fold, and enforces separate per-type budgets for square/pentagon survivor visits and each further verdict. No witness may be counted outside this manifest. It actually expands all 2,937 types with nonempty post-pentagon masks, literally verifies both triangles and exact contraction of their links, and checks equality of the core-to-expanded eligible link map. An independent cycle enumeration uses the least numbered edge and longer-edge closing paths in the expanded graph. Every post-pentagon mask is translated from core links to expanded links and checked against the literal square/pentagon gates and the resulting hexagon verdict, **18,189 of each check**. Eight active-type ordinals \(\lfloor j\cdot2937/8\rfloor\), \(j=0,\ldots,7\), were predeclared for full literal raw sweeps; they are stratum indices 3, 962, 1783, 3142, 4075, 4838, 5979, and 6915. These 434,112 raw decisions use direct subset tests on the chart and also literal cut deletion audits on all eight expanded fixtures.

For every remaining case the witness stage validates eight actual distinct matching edges. It rebuilds the subdivided graph afresh, checks that the sixteen endpoints induce exactly \(16-\#\mathrm{components}\) edges over **all** induced links, and hence that this graph is a forest. There are 2,053 additional literal-edge union-find audits. All 10,610 witnesses were found with no exact fallback, across 2,051 active direct types, with 10,615 greedy trials and 315,597 examined edges. Witness fold `1f1353ea5232dc39`; manifest fold `a0c9dd1e26999d8f`; exact post-pentagon verdict fold `d251bc56b102c7a`.

This completes the theorem because every placement is either a proved local transfer case, or has a directly checked witness. A failed search, cap, malformed manifest or failed audit terminates instead of treating a missing witness as a mathematical counterexample.

## Replay and bounds

Use assertions enabled. Input `cores.txt` is the complete smoothing catalogue output with SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`. The sibling high-square pilot count fixture `highsquare-pilot-count-final.txt` must have SHA-256 `031ad6a181625e9813ff541bc5e2821794cbd0965d00beb746bb6de21e565104`.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_highsquare_full.cpp -o verify_o22_t2_squarecore_highsquare_full
bash run_highsquare_full.sh cores.txt highsquare-pilot-count-final.txt
```

The shell runner independently hashes the inputs, generated manifest, and witness output. Both phases are single process with 100,000 KiB virtual memory, 15 CPU seconds, and 20 wall seconds; full replay observed 0.597 s excluding compilation. The verifier hard-caps 711,396 labeled pairs, 7,795 stratum rows, 2,937 active types, 18,189 generated post-pentagon placements and at most 28 per type, no more than 10,610 direct witnesses, 434,112 prescribed literal raw decisions, three million symbolic square/pentagon calls, and two million exact-fallback nodes. The count manifest is deterministically regenerated; its full contents need not be committed.

| Artifact | SHA-256 |
| --- | --- |
| `verify_o22_t2_squarecore_highsquare_full.cpp` | `ff4369af2da577836597e8a36e0bc524e12c5de12e91fa2a1f0df0ab08fc5cba` |
| `run_highsquare_full.sh` | `08ded6279b15d88ca9dda80b3cedb59b2228aed20474044e12634b9301a48670` |
| `highsquare-full-count-final.txt` | `043af3d577e568b4a059370c886d584da9ef97a95fa7761da07cf12fd8204930` |
| `highsquare-full-witness-final.txt` | `10d08d746fbe401577acbbeacb6c10b83122646155605fe747cac63e09cd689f` |
