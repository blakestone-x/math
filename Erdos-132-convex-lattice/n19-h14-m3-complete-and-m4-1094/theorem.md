# Two higher-hull reductions for the nineteen-point Erdős–Pach problem

**Theorems.** Any nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with fourteen strict extreme vertices needs at least four diameter pairs. At fourteen strict extreme vertices the diameter graph with exactly four edges cannot have five active endpoints. At fifteen strict extreme vertices it cannot be a three-edge star plus a disjoint edge.

The exact computations assume nine positive distances and at least twenty second-distance pairs, as required of any nineteen-point counterexample by [batch 1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md) and the pair count. Neither result resolves the full nineteen-point case.

## Fourteen hull vertices: the complete three-diameter census

The three-diameter census has 182 necessary cyclic types. Its disjoint graph families and matching subdivisions are:

| Family | Types | Exact proof |
|---|---:|---|
| Three-edge star | 6 | [1033](../n19-nine-h14-m3-stars-1033/theorem.md) |
| Three-edge path | 21 | [1036](../n19-nine-h14-m3-p4-long-1036/scope-index.md) |
| Two-edge path and a disjoint edge | 87 | [1090](../n19-nine-five-endpoints-and-h13-m4-1090/theorem.md) |
| Matching, no active hull adjacency | 4 | [1032](../n19-nine-h14-m3-separated-1032/theorem.md) |
| Matching, exactly one active hull adjacency | 19 | [1092](../n19-h15-m3-complete-1092/theorem.md) |
| Matching, at least two active hull adjacencies | 45 | Present proof |

The h14 matching proof applies the minimum of two bounds: the counting of unique-partner ears yields k+min(k,t) off-hull second-distance pairs, as established in [1092](../n19-h15-m3-complete-1092/theorem.md); the signed-ear pair count with the triangle-or-cap refinement is inherited from [1088](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md). Here k=5 is the number of nonextremes and t is the count of cyclic adjacencies among diameter-active hull vertices. Neither bound supposes the geometric realizability of the retained markings.

Together with the earlier complete [one-diameter](../n19-nine-h14-m1-1024/theorem.md) and [two-diameter](../n19-nine-h14-m2-twoadj-1030/scope-index.md) exclusions for fourteen strict extreme vertices, this gives at least four diameter pairs. At fifteen vertices the same necessary minimum already follows from 1092.

## Four diameters: five active endpoints at hull 14 and star-plus-edge at hull 15

The h14 census retains 932 four-edge graphs. The 88 with five active endpoints are all checked here. The signed-ear pair bound is used for each. For stars the minimum with k+1=6 is also taken: a nonextreme contacting a diameter leaf is in the hub ear, and the fixed-extreme-ray argument from [1049](../n19-nine-h15-m4-star-1049/theorem.md) allows at most one double contact total. The diameter-step restriction at hull 14 makes the leaves nonadjacent to the center, as required by that lemma.

At h15 the full four-edge cyclic census contains 631 necessary types. All 31 with six active endpoints and a degree-three vertex form a three-edge star plus a disjoint edge. This packet checks all 31 with the signed-ear bound. This is disjoint from the [five-endpoint exclusion in 1093](../n19-h15-m4-five-endpoints-1093/theorem.md); the six-endpoint degree-two sectors are not claimed here.

## Exact checks

The raw full-mask enumeration is performed independently in Python and JavaScript, agreeing on canonical cyclic shape, contact bound and mask count. Necessary rank constraints propagate on complete disjoint chunks of up to 20,000 masks. C9 witnesses, when present, are checked explicitly against the published circle bound; remaining masks close in all ten exact rank chambers. No incomplete bounded attempt is counted.

| New sector | Types | Full masks | Grouped visits | Residual rows | Unique terminals | C9 | Ranked masks | Initial rank visits | Retry visits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| h14, three diameters, matching with ≥2 adjacencies | 45 | 4,258,470 | 2,626,358 | 119,180 | 56,137 | 3,285 | 52,852 | 6,184,026 | 0 |
| h14, four diameters, five endpoints | 88 | 389,281 | 510,402 | 30,470 | 14,114 | 285 | 13,829 | 1,636,756 | 5,690 |
| h15, four diameters, star and disjoint edge | 31 | 765,530 | 137,024 | 140 | 75 | 0 | 75 | 3,250 | 0 |

The sole initial cutoff (h14 four diameters) closes on explicit retry. The ledger verifies the exact type sets and records only complete forward inspections, not new independent proofs of the inherited engine.

```
python3 scope.py h14-m3
python3 scope.py h14-m4
python3 scope.py h15-m4
python3 h14-m3/verify.py --range 0 60000
python3 h14-m3/verify.py --range 60000 500001
python3 h14-m4/verify.py --range 0 90000
python3 h15-m4/verify.py --range 0 100000
```
The last two ranges are the full respective scopes because their independent maxima are below the split thresholds.
