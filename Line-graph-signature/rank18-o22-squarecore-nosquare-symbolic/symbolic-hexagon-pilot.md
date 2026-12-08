# A core-only symbolic pilot for the no-surviving-square stratum

This is a **symbolic counting** result for a fixed 64-type sample, not a direct-witness result. No new acyclic matching was searched for; no full-stratum all-hexagon count was attempted. The parent [square-core census and 32 witness fixtures](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) contains the exact 622,497 expanded types and the distinction from the earlier high-girth **contracted-core** lane. In the present stratum, the contracted core has a square, but the two distinguished vertices hit all its squares, so the expanded graph has no square. The expanded graph still has exactly two triangles.

## Geometry and ordering

For a clean induced cycle of length at least four in the expansion, no expanded triangle can meet the cycle: a single internal triangle edge gives duplicate exterior neighbors, while a two-edge path gives a chord. For a core cycle avoiding the centers, inducedness is unchanged; connectedness after deleting the cycle is preserved by contracting exterior triangles. Any induced 4-, 5-, or 6-cycle in the cyclically-four order-18 core has connected exterior anyway: there are at most six boundary links, so two exterior components would need three each. Each such 3-cut would have to be trivial, making both components singletons and forcing order at most eight, a contradiction. The remaining distinctness test is exact: every core exterior vertex touched by multiple spokes must be a chosen center, in which case its spokes lead to distinct expanded ports. A spoke ending at a center is never markable. Enumerate all core cycles of fixed length by increasing minimum root and one orientation; keep induced ones and check exterior connectivity by a literal search.

Use the same canonical core-ID and lexicographic orbit-representative order as the parent census. Filter the list to the 94,149 no-surviving-square types (core squares all hit by the chosen pair). Select zero-based ordinals `floor(j * 94149 / 64)`, \(j=0,\ldots,63\), fixed before counting marks. In addition, independently reconstruct all 32 earlier literal-filter fixture counts (including their square-present types) to cross-check the new geometry/Boolean representation. The previously witnessed fixtures are calibration only, not extra witness claims for the new 64.

## Symbolic gates

Use variables for the 21 markable core links. A forbidden cube \((A,B)\) specifies all links in (A) must be present and all in (B) absent to trigger that particular transfer. A clause with an unmarkable required-present link is discarded; unmarkable required-absent links can be erased. Square-interior singleton and opposite-spoke pair cubes implement the square transfer. The pair cubes from clean pentagons are exactly the ten pairs of distinct internal links and the listed internal/spoke pairs from the parent proof. For a clean hexagon, each of the 171 dihedrally labeled old-chart patterns contributes one cube: required present are its internal and spoke marks, required absent are exactly its other internal marks. The allowed extra spokes simply do not appear in the cube. For the pure clean hexagon, forbid each four-subset of its internal links with no required absent mask. These are exactly the same gate semantics as the parent local charts.

The recursion counts fixed-weight choices avoiding all cubes. A cube subsumed by another is erased. On branching at one link, drop cubes incompatible with its new value, remove its literal in surviving cubes, and reject if any resulting cube is empty. Branches with impossible remaining cardinality give zero, and when no feasible cube constrains the remainder, return the ordinary binomial coefficient. If cardinality forces all or none of the remaining variables, directly test that one assignment against the current cubes. This recurrence is a proof by induction in the number of undecided links; its branch sets are disjoint, and no list of six-mark masks is generated. Count sequentially after square, pentagon, old-hexagon and pure-hexagon constraints. A difference of two counts is the corresponding discharge count with priority exactly as in the literal pilot.

## Results and bounds

| Stage | Count |
| --- | ---: |
| Fixed 64-type raw cardinality (not scanned) | 3,472,896 |
| After square gate (vacuous here) | 3,472,896 |
| After clean pentagon gate | 378,396 |
| Discharged by old clean hexagon | 362,267 |
| Discharged by pure clean hexagon after old gate | 3,039 |
| Remaining direct obligations, **not checked here** | 13,090 |

All 64 types have at least one direct obligation; the minimum and maximum per type are 1 and 1,654. There are 165 clean pentagons on 61 sampled types and 176 clean hexagons on 63 types, counted with type multiplicity. Hash-fold over exact ordinals, center pairs and filter counts: `cf6ae137cf3be4a4`. The symbolic solver, counting also the 32 earlier cross-checks, used 245,909 nodes and 7,080,228 clause visits, at most 13,953 nodes for one type. Its run was 0.439 seconds with a single process. Hard ceilings: no more than 64 newly counted types plus exactly 32 literal-fixture reconciliations, 35 million symbolic node entries, 500,000 per type, 220 million clause visits, 10 CPU seconds, 15 wall seconds and 100,000 KiB address space. The pilot's work is not a scalable full-hexagon bound, so those remaining types were not attempted.

## Replay

The input is the parent census' regenerated complete core list (hash `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`), plus prior `squarecore-pairs-final.txt` and `squarecore-pilot-count-final.txt` (hashes `b3a5aec92e398680ab7198caae6cac11fbc608c01186fd0013daf36657bcaccd` and `0b73bd578399c4d47ba17dd1448613d1d4eca542a622fa7370653374de352946`).

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_nosquare_symbolic.cpp -o count64
(ulimit -Sv 100000 -t 10; timeout 15s ./count64 --pilot-no-square cores.txt squarecore-pairs-final.txt squarecore-pilot-count-final.txt > nosquare-pilot-final.txt)
sha256sum count_o22_t2_squarecore_nosquare_symbolic.cpp nosquare-pilot-final.txt
```

Expected source SHA-256: `cda264b9fca43908e980dfa212667b4929ad44365c94d16adc53bcfebb63c909`. Expected output SHA-256: `38f498598a2b3b7619d751a4cd9f771f1bb418780cc93ca94204bb119ac6ee91`.
