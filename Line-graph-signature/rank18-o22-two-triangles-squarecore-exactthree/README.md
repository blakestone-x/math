# Exactly three surviving squares: symbolic count and fixed witness pilot

## Scope and statement

This concerns the rank-18 simple-short ordinary-order-22 seeds obtained by expanding an independent pair in a simple cyclically-four-edge-connected cubic order-18 core of **girth exactly four** into two sterile triangles. Sterile means no unit on the internal triangle links or its spokes. There are exactly six subdivision marks, one per marked link. Restrict to seeds with **exactly three squares after expansion**. The expanded seeds have two triangles; this is not a triangle-free lane.

The [pinned square-core census](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) gives **57,448** types in this stratum. This package counts all placements remaining after square and clean-pentagon transfers, but only proves the final direct-witness claim for a fixed **24** types. The other 565,049 square-core types (with other surviving-square counts), more or fewer triangles, and other ranks/orders are outside scope.

## Full symbolic square and clean-pentagon count

The [pinned order-18 smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) gives exactly 5,646 cores. For each, enumerate full automorphisms by bijection backtracking without rejecting anything other than through exact distance-shell invariance and assigned-edge equivalence. Choose the lexicographically minimum independent pair in each automorphism orbit, recovering 622,497 expanded seed representatives, in the census order. A core square survives exactly if it avoids the two centers: entering an expanded triangle would shorten the projected cycle below core girth four. This exact test selects the 57,448 types. There are 21 eligible links per type: the old core links not incident to either center. Counts across a type range over all labeled six-mark placements on the representative, not over their automorphism orbits.

Each surviving square is induced and clean: it has no chord, a repeated adjacent exterior neighbor would create a forbidden triangle meeting the square, and a repeated opposite neighbor would make a five-vertex shore of a forbidden nontrivial 3-cut. The four spokes cannot supply a disconnected exterior with at least three links per component. The [square port rule](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) deletes all internal links from the eligible marking domain and adds conflicts between opposite spokes.

For clean pentagons, the core projection is exact. If a cycle enters a chosen triangle, a one-link path through it yields a repeated exterior neighbor, and a two-link path yields a chord. Therefore each clean pentagon projects to an induced core pentagon avoiding both centers. The core exterior is connected by the same spoke bound (now five); expansion preserves exterior connectivity. A repeated core exterior neighbor is allowed exactly if it is a selected center, whose incident spokes now meet distinct ports. On these and only these pentagons apply the [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), previously used in the [triangle-containing three-triangle proof](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md): two internal marks conflict, and side (i) conflicts with spokes (i,i+1,i+3) modulo five. Ineligible spokes cannot take marks and impose no further conflict.

Survivors are exactly independent six-sets of the resulting conflict graph. Count them symbolically at both stages by either omitting a chosen conflicting link or including it and removing all its conflict neighbors. The branches are disjoint and complete, reducing the size of the remaining domain. Impossible cardinality gives zero; a conflict-free leaf gives a binomial coefficient. Memoization is reset between stages. No list of the full raw placements is generated.

| Stage | Placements | Types with survivors |
| --- | ---: | ---: |
| Raw cardinality, not scanned | 3,117,358,272 | 57,448 |
| After square gate | 6,460,054 | 56,383 |
| After clean-pentagon gate | 3,018,216 | 44,096 |

Thus **13,352** types are settled for every placement by these two local transfers alone. The maximum surviving placements per type is 462 at either stage. There are 34,812 clean pentagon incidences, on 28,766 types, at most three on a type. The symbolic count uses 814,468 recursion calls, maximum 62 per type, 15 memo entries per type and 2,559 hits. Exact per-type count fold: `f1c12becdf9637e8`. The 3,018,216 placements are still pre-hexagon; no full-stratum hex count or direct search was attempted.

## Fixed 24-type witness pilot

Before measuring any mark count, take stratum ordinals \(\lfloor j\cdot57448/24\rfloor\) for \(j=0,\ldots,23\) in the inherited census order. Construct only these actual expansions. On each, audit their exact contracted old links, two triangle vertex sets, eligible marking mask, and cut class, and verify the projected square set. Then count square/pentagon survivors again in the **actual expanded graph** and match the exact core counts per fixture. Enumerate the admitted masks by increasing edge index; check old clean hex patterns followed by the pure four-plus internal mark rule, only in clean induced hexagons. These are the [pinned old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md). The old chart specifies the exact internal mask and permits additional spokes.

On every third fixture (eight fixed types) a second ring enumerator uses the least numbered edge and closing paths made of higher numbered edges. It enumerates all 54,264 raw six-sets per audited fixture. For each raw set its explicit square-interior/opposite-spoke tests equal the optimized square conflict decision; among square survivors its explicit internal-pair and internal/spoke tests equal the pentagon conflict decision. Among their survivors, the direct hex subset checks equal the hex chart table verdict. These **434,112** literal bare-mask checks are bounded calibration, not a scan of the 3.12 billion full raw cases. Each filter's per-type totals agree as well.

| Pilot stage | Placements |
| --- | ---: |
| Raw cardinality of the 24 fixtures | 1,302,336 |
| After square gate | 2,704 |
| After clean pentagons | 1,643 |
| Old clean hex discharged | 975 |
| Pure clean hex discharged, after old chart | 196 |
| Direct matching checks, all passed | **472** |

For each remaining pilot mask, rebuild the subdivided graph, check all eight chosen edges really exist and have sixteen distinct endpoints, and check the whole induced graph on those endpoints has \(16-\#\mathrm{components}\) edges. This is equivalent to a forest. Also repeat with a literal induced-edge union-find verifier for the first witness on each active type (15 such audits). There were 472 greedy trials, 13,426 examined edges and no fallback. Witness digest: `ebe7f48504c25dda`. No direct proof for the other types is claimed. Halting without a witness would not count as a conjecture counterexample.

## Reproducible replay

Use `cores.txt` from smoothing `--complete`, SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`. Keep assertions on.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_exactthree.cpp -o count3
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_exactthree_pilot.cpp -o pilot3
(ulimit -Sv 100000 -t 15; timeout 20s ./count3 cores.txt > exactthree-count-final.txt)
(ulimit -Sv 100000 -t 15; timeout 20s ./pilot3 --count exactthree-count-final.txt > exactthree-pilot-count-final.txt)
(ulimit -Sv 100000 -t 15; timeout 20s ./pilot3 --pilot-witness exactthree-count-final.txt exactthree-pilot-count-final.txt > exactthree-pilot-witness-final.txt)
```

The count and pilot caps are 100,000 KiB, 15 CPU seconds, 20 wall seconds; single-process observed replay times 0.247 s, 0.009 s and 0.006 s excluding compilation. The count caps 711,396 labeled pair visits, 24 actual expansions, four million conflict-DP calls, and 100,000 calls/memo entries per type. The pilot caps 50,000 generated post-pentagon masks and 50,000 direct witness checks, 434,112 literal raw marks, and two million exact fallback nodes, before stopping incomplete.

| Artifact | SHA-256 |
| --- | --- |
| `count_o22_t2_squarecore_exactthree.cpp` | `ab87f574b48cfe7781cd25f9fa76d02e9babf2815a5c0089de43c323ccbed59d` |
| `verify_o22_t2_squarecore_exactthree_pilot.cpp` | `c7838e3c50430d9d626fb23fef891aef3f5ee9395b5ac2569439340c030f35d2` |
| `exactthree-count-final.txt` | `c51e3909e65cb6a841bc8bc5d7ad176d67306b63fc4ce7d42df96534dc681c52` |
| `exactthree-pilot-count-final.txt` | `6acb46b76db1ecfe0036f0bc93f16994c5381cd109cb59d93d603853436c7e95` |
| `exactthree-pilot-witness-final.txt` | `7cedb705151772f802a4bf41a2bc4800b6c49fd48bd2589f9516a846001e1350` |
