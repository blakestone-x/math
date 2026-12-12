# Rank 18 square-core expansion lane: at least four surviving squares

This freezes the **whole-stratum symbolic square/pentagon count** and a **16-type witness pilot** as separate claims. Of the 622,497 expanded isotypes in the [pinned exactly-two sterile-triangle square-core lane](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md), select the 7,795 with at least four squares **in the expanded graph**. Its contracted core has order 18 and girth exactly four; the expanded seed has ordinary order 22 and exactly two triangles. Square survival means the core square avoids both centers. The other 614,702 square-core isotypes, earlier core-girth-at-least-five results, different triangle numbers, and other ranks/orders are outside scope.

## Full symbolic square/pentagon count

Regenerate the 5,646 core inputs from the [pinned order-18 smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md). As in the parent census, take exact vertex-bijection automorphisms and the lexicographically least representative of each independent center-pair orbit. Across all 622,497 representatives, keep only those with four through six surviving squares. Use the same global ordering and its induced stratum ordering.

There are 21 eligible links per type, the core links not incident to the centers. All surviving squares meet the [square gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) geometry: they are induced with distinct exterior neighbors and connected exterior. The parent clean-cycle projection shows that an induced pentagon in the expansion can be clean only if it avoids both triangles (one internal triangle edge would give a repeated exterior neighbor; two would give a chord). Its corresponding induced core pentagon must avoid both centers; a repeated external neighbor in the core is permitted only if that vertex is expanded, splitting its ports. This test is exact, and the connected exterior condition is checked on every induced core cycle. In fact a disconnected exterior would require at least six spokes, three for each component, so cannot occur for a square or pentagon.

Delete the internal links of every surviving square and add opposite-spoke conflicts for their remaining eligible links. For each clean pentagon add conflicts between two internal links or between internal side (i) and an incident spoke indexed (i,i+1), or (i+3) by cycle order modulo five. This is the pinned [pentagon gate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), previously applied to triangle-containing seeds in the [three-triangle proof](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md). Counting six-mark sets surviving each gate is exactly counting independent six-subsets of the eligible-link conflict graph. The recursion branches on a conflicting link: either omit it, or choose it and delete its neighbors; the cases partition the independent sets. If no conflicts remain, the count is a binomial coefficient. Memoization is reset between the two stages. This counts all cases without visiting raw masks.

| Surviving expanded squares | Types | Post-square placements | Types active | Post-pentagon placements | Types active |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 7,420 | 27,776 | 4,243 | 18,189 | 2,937 |
| 5 | 372 | 0 | 0 | 0 | 0 |
| 6 | 3 | 0 | 0 | 0 | 0 |
| **Total** | **7,795** | **27,776** | **4,243** | **18,189** | **2,937** |

The raw cardinality is \(7795\binom{21}{6}=422{,}987{,}880\), **not scanned**. The two gates alone settle every placement on 4,858 types. Maximum 28 surviving placements per type at either gate. Symbolic recursion uses 39,666 calls, at most 14 per type; per-type fold `77c421b71869e287`. Exactly 2,154 types have at least one clean pentagon, with 2,268 incidences and max two per type.

## Fixed 16-type pilot

Take zero-based ordinals \(\lfloor j\cdot7795/16\rfloor\), \(j=0,\ldots,15\), in the above stratum order, fixed before observing counts. These are the only constructed expansions in the symbolic stage. The construction is literally contracted back to the exact core, the two triangle sets, marked-edge eligibility, and expansion cut class are independently checked, and full square sets match the core projection. The pilot then computes actual expanded rings, separately regenerates square/pentagon counts and compares them with the symbolic core counts. The [old hexagon chart](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [pure four-plus mark hexagon rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) apply only to clean induced expanded hexagons; the old chart takes priority. Every other pilot type is also checked by a separate least-edge cycle enumeration and direct literal mask decisions, 8 fixture sweeps and 434,112 raw decisions in total.

The 16 fixtures have 868,224 raw placements, 28 survive square, 12 survive pentagon, 1 is discharged by old hex and 2 by pure hex; the last **9** all have direct eight-edge matchings. Rebuild the literal subdivided graph independently and verify the candidate edges are real and disjoint and the full induced graph on sixteen endpoints has \(16-\#\mathrm{components}\) edges. Two additional DSU audits, no exact fallback. Witness digest `1dae3f6376777ba8`. This pilot makes no witness claim for any other fixtures.

All passes are single-process with hard shell caps 100,000 KiB, 15 CPU seconds, and 20 wall seconds. The structural pass caps 711,396 pairs, 16 constructed expansions, three million counting calls globally and 100,000 calls/memo entries per type, and 15 seconds internally. The pilot also bounds post-pentagon and direct visits by the pilot raw size, literal raw visits by 434,112, and fallback nodes by two million; no cap reached. Observed times 0.202 s, 0.008 s, 0.005 s respectively, excluding compilation.

## Replay

Input `cores.txt` is the complete smoothing output, SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_highsquare.cpp -o count
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_t2_squarecore_highsquare_pilot.cpp -o pilot
(ulimit -Sv 100000 -t 15; timeout 20s ./count cores.txt > highsquare-count-final.txt)
(ulimit -Sv 100000 -t 15; timeout 20s ./pilot --count highsquare-count-final.txt > highsquare-pilot-count-final.txt)
(ulimit -Sv 100000 -t 15; timeout 20s ./pilot --pilot-witness highsquare-count-final.txt highsquare-pilot-count-final.txt > highsquare-pilot-witness-final.txt)
```

| Artifact | SHA-256 |
| --- | --- |
| `count_o22_t2_squarecore_highsquare.cpp` | `40bbaf40475cc2300be90bf3ad6de636928194f6a270c9cd9de50c43a8d9cc90` |
| `verify_o22_t2_squarecore_highsquare_pilot.cpp` | `b2894f39e6c4c2a65cfe548993c42dbb8cd58994d4823ff5bc081038bd789a5e` |
| `highsquare-count-final.txt` | `38baf0059145980614a9697a0723470262e74e033f60023d170d002484b0e350` |
| `highsquare-pilot-count-final.txt` | `031ad6a181625e9813ff541bc5e2821794cbd0965d00beb746bb6de21e565104` |
| `highsquare-pilot-witness-final.txt` | `18117edbc51d00f7c17f14127c2bc11bc26a5f61abc3b037998a3255b9bed8da` |
