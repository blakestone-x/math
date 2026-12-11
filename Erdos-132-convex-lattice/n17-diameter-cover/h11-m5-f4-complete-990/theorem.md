# Eleven hull vertices and five diameters: the four-tree case is excluded

**Theorem.** A hypothetical 17-point Erdős–Pach #132 counterexample with eleven strict convex-hull vertices and five diameter pairs cannot have four nontrivial diameter components. Here a nontrivial component has at least one edge; isolated hull vertices are allowed. The full 17-point problem is not resolved by this statement.

The graph of diameter pairs is a forest by the established 17-point reduction. Five edges in four trees have nine endpoints. The [eleven-hull geometric and exact rank framework](../h11-seven-diameters-complete-986/theorem.md) applies without a multiplicity-specific cap. In particular, a counterexample must have at least eighteen second-distance pairs. The six nonextreme sites can have only the conservative diameter-supported contacts considered by the pinned eleven-hull search. The independent Python generator counts the necessary hull diameter and second-distance markings, and maps the diameter orbits dihedrally to the JavaScript generator's independent raw index. This gives exactly 25 admitted four-tree types and 50,870 second-distance markings.

The four search shards below are the raw orbit index modulo four. Shards 2 and 3 were already closed in [batch 988](../h11-m5-m6-orbits-988/theorem.md); shards 0 and 1 finish the case. The ledger counts direct cases only after the grouped necessary filters.

| Shard | Diameter types | Markings | Direct cases | Direct exclusions | Exact retries | Retry visits |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 7 | 14,388 | 5,388 | 5,366 | 22 | 567,817 |
| 1 | 5 | 10,216 | 5,069 | 5,068 | 1 | 24,366 |
| 2 | 7 | 15,236 | 2,869 | 2,863 | 6 | 169,406 |
| 3 | 6 | 11,030 | 646 | 646 | 0 | 0 |
| **Total** | **25** | **50,870** | **13,972** | **13,943** | **29** | **761,589** |

All ten chambers in each of the 29 retries terminate, with max 18,127 visits in a chamber and no complete consistent rank word. No budget cutoff or unresolved word is counted as an exclusion, and no Gram step is needed.

Run `python3 audit-census.py 5 4` and compare its independent census against `census5.txt`. Run `python3 verify.py` to reconcile all exact ledgers and retries, or `python3 verify.py --replay` to rerun the source (Node.js, C++17 and Python 3). The sibling batch 986 engine sources are checked against SHA-256.
