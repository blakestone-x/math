# At fifteen hull vertices a nineteen-point counterexample needs at least four diameter pairs

**Theorem.** A nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with exactly fifteen strict extreme vertices has at least four diameter pairs. At fourteen strict extreme vertices, exactly three diameters cannot form a matching with exactly one cyclic adjacency among its six active endpoints.

The new computations assume exactly nine distances and at least twenty occurrences of the second-largest distance. These conditions are necessary for any nineteen-point counterexample: Hopf–Pannwitz supplies the rare diameter, the pair budget excludes ten or more distances, and [batch 1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md) accounts for eight or fewer, including the cited seven-distance upper bound. This does not exclude fifteen hull vertices altogether or solve the nineteen-point case.

## Complete fifteen-hull partition, exactly three diameters

The inherited nine-rank cap/crossing census and fresh degree classification give the following disjoint and exhaustive partition. In particular no triangle appears in the necessary cyclic census; the three-edge forest shapes are exhausted by the listed families.

| Diameter graph or matching subclass | Types | Exclusion |
|---|---:|---|
| Three-edge star | 2 | [1045](../n19-nine-h15-m3-star-1045/theorem.md) |
| Three-edge path | 11 | [1091](../n19-nine-h15-m3-p4-complete-1091/theorem.md) |
| Two-edge path and a disjoint edge | 55 | [1090](../n19-nine-five-endpoints-and-h13-m4-1090/theorem.md) |
| Matching, zero active cyclic adjacencies | 7 | [1030](../n19-nine-h15-m3-step7-1030/theorem.md) |
| Matching, exactly one active cyclic adjacency | 19 | [1043](../n19-nine-h15-m3-adj1-all7-1043/scope-index.md) |
| Matching, at least two active cyclic adjacencies | 29 | Present replay |
| Total | 123 | No remaining three-diameter type |

Together with the [unique-diameter exclusion](../n19-nine-h15-m1-1024/theorem.md) and [complete two-diameter exclusion](../n19-nine-h15-m2-contact-1026/theorem.md), any fifteen-hull counterexample needs at least four diameter pairs.

For fourteen strict extreme vertices the new evidence excludes the 19 exactly-one-adjacency matchings, disjoint from the four [zero-adjacency matchings](../n19-nine-h14-m3-separated-1032/theorem.md). The 45 matching types at that hull size with at least two adjacencies are not part of this packet. The [scope ledger](scope.txt) records actual diameter triples and graph classes, with a separate census and receipt cross-check in `scope.py`.

## Off-hull bound for the matching

Write d for the second-largest distance; k=19−h is the number of nonextremes. Each nonextreme's d-neighbors are diameter-active: the closed radius-d disk around any inactive site contains the set, and strict convexity makes every nonextreme other than its center strictly interior. Thus all off-hull d-pairs join a nonextreme to an active hull vertex.

If a is active with its unique diameter partner b, each nonextreme d-neighbor of a must lie in b's open ear (the hull portion outside the convex hull of all strict extremes other than b). Otherwise it is strictly inside the radius-d disk about a. The open ears of nonconsecutive vertices are disjoint. No three different ears in these hull sizes can have a common point, because among three distinct cyclic vertices at least two are nonconsecutive. Consequently a nonextreme has at most two contacts, and if it has two, their partner vertices b,c are consecutive.

The radius-d circles about those two centers a,a' have at most one intersection in the b,c open-ear overlap. Indeed each diameter has cyclic step at least h−10≥4; b,c are consecutive, so the four consecutive hull sites consisting of b,c and their immediate outer neighbors omit both centers. Those four sites lie in one open side of line aa', and so both ear triangles lie on that side. Two equal circles have at most one common point on one open side of their center line. Thus at most one double-contact site is supported by each consecutive active pair. With t cyclic adjacencies among active vertices, at most k+min(k,t) d-pairs are off hull. In the h15 replay the inherited [signed-ear triangle-or-cap pair bound](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) is also checked and the smaller of the two bounds is used. No claimed mark-dependent pruning is needed.

## Exact replay and results

Enumerate all full hull masks with at least twenty minus the corresponding off-hull bound many marked d-chords. The Python and independent JavaScript programs agree on dihedral scope and the exact raw counts. The inherited strict convexity and SSS checks process disjoint chunks of at most 20,000 masks. Grouped survivors are deduplicated; an explicitly checked d-cycle of length nine disjoint from a diameter cover of size at most four invokes the inherited sharp twelve-site cap. All other survivors are checked in all ten consecutive-gap sign chambers by the exact rank engine. Only fully closed computations are counted.

| New sector | Types | Hull masks | Grouped visits | Residual rows | Unique terminals | Explicit C9 | Ranked masks | Rank visits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| h14, matching with exactly one active adjacency | 19 | 1,702,245 | 930,194 | 15,718 | 7,968 | 560 | 7,408 | 637,792 |
| h15, matching with at least two active adjacencies | 29 | 4,053,838 | 714,814 | 923 | 569 | 54 | 515 | 30,448 |

All 79,230 ranked chambers close in the forward traversal with no cutoffs or retries. For a matching of three edges a chosen cover has only three vertices; the C9 certificate's more permissive cover bound is harmless. The forward receipts are separated into the following disjoint commands (Python 3 and Node required):
```
python3 scope.py 14
python3 scope.py 15
python3 h14/verify.py --pilot
python3 h14/verify.py --rest
python3 h15/verify.py --range 0 70000
python3 h15/verify.py --range 70000 500001
```
The h14 split is at 55,000 masks inclusive for the pilot; the h15 ranges are half-open. Forward proof checks are reported, not independent proofs of the inherited rank engine.
