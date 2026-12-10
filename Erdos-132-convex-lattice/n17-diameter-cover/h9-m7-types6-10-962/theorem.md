# Two more seven-diameter forests excluded at nine hull vertices

**Claim.** In a 17-point Erdős–Pach #132 counterexample with nine strict hull vertices and exactly seven diameter pairs, neither of these diameter forests can occur:

| Type in the pinned dihedral list | Diameter chords |
|---|---|
| 6 | 03, 04, 14, 15, 26, 27, 38 |
| 10 | 04, 05, 15, 16, 27, 37, 38 |

The other three degree-two types, 7, 8 and 9, are not excluded here.

## Reduction to two contact counts

[Batches 954 and 955](https://github.com/blakestone-x/math/blob/8a3cfcb424a24b7022a21b2619aba93f697db620/notes/Fathom-proof-batch-2026-12-10-955utc.md) leave precisely five degree-two forests at seven diameters, and only five or six doubles among the eight nonextreme sites. A double is an inner point at second-largest distance $d$ from two hull vertices, necessarily adjacent on the hull; every other nonextreme has one. The diameter multiplicity and pair budget imply the total number of $d$ pairs is between 18 and 21. Thus with $k$ doubles the number of hull $d$-chords is between $10-k$ and $13-k$.

The hull candidate pool consists of the chords passing the necessary disjoint diameter comparison: if a candidate $d$ chord does not cross a disjoint diameter, the two diagonals exceed their opposite-side sum and must both be diameters. For both given types there are seven such candidate pool edges whose indices are in the attached receipts, and 64 subsets with sizes four through seven.

## Complete hull projection and contact check

A preliminary chamber-free rank checker excludes a mask only if its finite tree of ordered chord ranks is exhausted with no completed label. Its componentwise diagonal comparison does not commit to an order among unequal sums in the top ranks. It leaves 18 masks for type 6, and 37 for type 10. Reflection $h\mapsto1-h\pmod9$ preserves type 10. An orbit is excluded if either mirror already fails; there are 22 representatives still to check. No unfinished run is treated as a contradiction.

For each retained representative, fix both top ranks and enumerate all remaining hull chord ranks 1–6 in both top-three sum chambers, by the exact rank rules of [batch 960](https://github.com/blakestone-x/math/blob/dba7d5d8367cb4ab6b23a14734a88afe17716b49/notes/Fathom-proof-batch-2026-12-10-960utc.md). All these runs finish. The completed hull words give the exhaustive possible third-distance hull marks. Feed that projection to the pinned [mixed support and affine checks](https://github.com/blakestone-x/math/blob/ceb53830120a59a93f2999e940e9e7b8e564d15d/notes/Fathom-proof-batch-2026-12-10-952utc.md) for every eligible pair of contact count and second-distance mask. In four type-6 rows the independently completed unrestricted third-rank search already excludes the entire sector, so no projection is needed in those rows.

| Type | Nonempty hull masks | Hull labels with chamber multiplicity | Distinct hull words | Eligible contact/mask rows | Coupled instances | Spoke leaves | Survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
| 6 | 9 | 111 | 71 | 15 | 1,911 | 18,181 | 0 |
| 10 | 8 | 248 | 142 | 13 | 346 | 433 | 0 |

These eliminate both remaining sectors of each of the two listed forests. Neither the entire nine-hull case nor the original problem is concluded.

**Replay.** Execute `python3 verify-coverage.py` to check the rank and mixed coverage invariants, or run the following exact searches. Work from this directory so the sibling files resolve.

- Preliminary: `node precheck.cjs TYPE 7000`, for each of types 6 and 10.
- Hull labels: for each mask in the relevant `allCompletedHulls` table, run `node rank-type6.cjs 6 500000 MASK` or `node rank-type10.cjs MASK`. A smaller equivalent budget suffices for the original type-6 runs outside mask 101.
- Mixed checks: for every listed row run `node projected-type6.cjs 6 K MASK` or `node projected-type10.cjs 10 K MASK`, except the four type-6 rows marked `R`, which replay as `node unrestricted-type6.cjs 6 K MASK`. Compare the exact `FINAL` and `terminal` counters. Presence of an output stub or budget error is not a certificate.
