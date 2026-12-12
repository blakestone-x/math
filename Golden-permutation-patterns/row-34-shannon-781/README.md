# Exact Shannon splitting of replacement cubes for row 34

We improve the mathematically verified frontier from 771 to **819 of the 1,122** insertion-and-cut addresses strictly below the feasible incumbent **13,184,901,083**, leaving 303. The two leading exclusion counts are distinct: all 69 selected prior survivors were checked, 48 fell below the incumbent. The verified full-circle exclusions are exactly 10, 12, 13, 16, 17 within this ledger. Circle 10 was already empty **before** this check when the [batch 768](https://github.com/blakestone-x/math/blob/143fb65cbd5245a2230e68f8770ec7c1312e7549/notes/Fathom-proof-batch-2026-12-09-768utc.md) pair and triple ledgers are intersected; it is not a new result. The global winner remains open.

## Why the upper bounds are valid

Use the same fixed row-33 parent and SHA-pinned earlier caps as batch 768. Each insertion has 33 binary coordinates describing old labels selected along with the new maximum. For each novel standardized pattern, choose its least label bitmask. The unchanged replacement generator from [batch 768](https://github.com/blakestone-x/math/blob/143fb65cbd5245a2230e68f8770ec7c1312e7549/Golden-permutation-patterns/row-34-triple-interior/triple.cpp) prescribes Boolean cubes of impossible least masks. Each either swaps up to three selected labels simultaneously for unselected labels, with all positional and value comparisons preserved and the greatest changed label removed, or deletes the inserted maximum by replacement to give a pattern already counted in the old rotation. For an order-preserving match, the forbidden-between constraints enforce every comparison with any unchanged selected label. Removing a cube contained in another preserves their union.

Count the union by splitting on a free coordinate present in the current cubes. On the zero branch discard all cubes that require one; erase the coordinate in the others. On the one branch do the symmetric operation. Partial assignments on the two branches are disjoint and exhaustive. If some cube has no remaining literal, the whole current subcube is covered: with r free bits and s assigned one bits its contribution in weight j is the binomial coefficient C(r,j−s). If no cube remains, coverage is zero. At the budget limit uncovered branches are omitted, weakening only the bound. In these runs **every** tree finishes below the 40,000,000 node budget: maximum 6,046,353, total 276,675,192. Thus each recorded layer count is exact for its selected cube union, not a claim about all duplicate patterns.

Subtract this union from the number of masks at each cardinality to upper-bound how many distinct novel patterns can arise there. Intersect that cap with the previous cardinality cap and the upper bound (feasible inserted ranks) times j! from the pinned replay, and then add the old rotation cap. Taking the smaller final cap per address preserves all earlier exclusions. Selected addresses were the 60 lowest-capped prior survivors, excluding the incumbent, together with the surviving addresses on each nonzero circle with at most two such survivors. Their union is 69.

## Reproduction

With the exact [batch 768 data pin](https://github.com/blakestone-x/math/tree/143fb65cbd5245a2230e68f8770ec7c1312e7549/Golden-permutation-patterns) available, place `shannon.cpp` and `replay.py` next to one another. Run:

```
python3 replay.py /path/to/Golden-permutation-patterns --frontier
```

The reference output contains the prior fully excluded circles, each selected address's previous cap and new cap, and the final counts. `shannon.layers` contains the exact residual layer vectors for a separate aggregation replay with `--from-raw shannon.layers`; `shannon.stats` records address, width, cube count and recursion visits. Raw layers were generated in five disjoint native processes and separately aggregated with exact BigInt factorials, binomial bounds, and cap arithmetic. No GitHub changes were made by the verifier.
