# Seven diameter pairs are impossible with an off-boundary nonextreme at nine hull vertices

**Theorem.** In a 17-point counterexample to the first question of Erdős–Pach #132 with nine strict hull vertices, if a nonextreme point lies in the interior of the intersection of the second-distance disks, the diameter graph must be the unique eight-edge path. This packet excludes all five seven-diameter types, not the eight-edge type or the entire nine-hull case.

Let D>d>t denote the three greatest distances in a hypothetical 17-point counterexample to Erdős–Pach #132, with nine strict hull vertices H. Write K=∩_{h∈H} B(h,d) for the intersection of the closed disks. By [the boundary alternative](https://github.com/blakestone-x/math/blob/97b50c1c5668262b5a561ae5534d6aa26e8ce547/notes/Fathom-proof-batch-2026-12-10-896utc.md) and [the four-and-four exclusion](https://github.com/blakestone-x/math/blob/eb63f0e792bdbecd57e1fc197bbeabeaebc1c524/notes/Fathom-proof-batch-2026-12-10-932utc.md), an off-boundary point would be unique. Seven other nonextreme sites then each attach at distance d to two consecutive hull vertices. Their two attachment paths cover the hull and have four and five vertices, respectively. The off-boundary point has no d-spoke and no inner t-edge. [Batch 935](https://github.com/blakestone-x/math/blob/a585af4ba52849ad38b70caf80bf45017d428e0e/notes/Fathom-proof-batch-2026-12-10-935utc.md) and its cited dependencies leave precisely seven or eight diameter pairs.

Use cyclic hull labels 0,…,8. The [independent diameter census](https://github.com/blakestone-x/math/blob/3f4adc69d124d28dff81bea7229ef8d1aef32d9d/Erdos-132-convex-lattice/n17-diameter-cover/nine-hull-four-four-forces-path-931/verify-diameter-census.cjs) gives five possible seven-edge diameter supports (program indices 0,1,4,5,6) and one eight-edge support (index 3). No other diameter type needs a realizability decision in this case.

For each type regenerate the hull d marks using crossing inequalities. Enumerate the seven selected consecutive spokes' support edges by subset, retaining exactly the (4,5) partition and the pair-count bounds of batch 935. The numbers of distinct hull d masks are 64,64,162,64,64,154 in the type order just given. Counting different attachments separately gives 136,178,504,178,178,596 marked inputs. In each instance the seven boundary points are strictly convex in support order; the eighth, Z, is treated independently, without assigning it a cyclic position among the seven.

Run the full two-pass necessary-condition search of batch 932, on the actual two attachment blocks. In the unary screen a hull t mask must admit enough t edges using inner and spoke upper bounds. For each joint marked choice surviving the weak coupled screen, restart the enumeration, searching all third-distance graphs with the stronger polar-rank, congruent-segment parity and mixed convex-polygon restrictions of batch 932, not just a previously found witness. In particular, distinct unconstrained short edges are never equated. A search budget in a lower-distance polygon admits the test upon exhaustion; the hard node limit for the enclosing finite enumeration instead aborts the program without a row ledger.

One optional pruning improvement: at the start of each joint search form a graph of potential internal t-edges on the seven boundary sites. For i,j retain their pair only if there are supports a of i, b of j with ab a hull D/d pair, and the previously established block and mixed-polygon constraints have not forbidden ij. These are necessary conditions from the earlier search. Any set of actual internal t-pairs is a family of mutually intersecting chords (incident or crossing) in boundary order, since t is the largest possible inner distance. Enumerating the maximum size of such a family gives an upper bound for all recursive completions of the spoke masks. Replacing the former coarse upper bound 7 by this number can only remove impossible completions.

The five covered types have 418 hull d masks, 1,174 marked attachments and 43,264 distinct hull t masks in total. The 12,352 joint choices leave 38 at the weak stage and zero at the strong stage. The separate census script regenerates diameter and distance-mask incidence counts using nine rotations of the length-four block rather than the main attachment generator. The census includes type 3 (the remaining eight-edge possibility), but this proof does not exclude it.

Replay the five concluded types with:
```sh
for type in 0 1 4 5 6; do node verify-common-boundary.cjs "$type"; done
python3 independent-census.py
```

An optional numeric lower/upper argument to the Node checker replays a half-open range of masks for one type. The exact integer/Boolean implementation needs no numerical coordinates.
[
 {
  "type": 0,
  "dm": 64,
  "attachments": 136,
  "masks": 5728,
  "bis": 5728,
  "simple": 1158,
  "joint": 1490,
  "pass": 0,
  "pre": 8
 },
 {
  "type": 1,
  "dm": 64,
  "attachments": 178,
  "masks": 7456,
  "bis": 7456,
  "simple": 1135,
  "joint": 1657,
  "pass": 0,
  "pre": 4
 },
 {
  "type": 4,
  "dm": 162,
  "attachments": 504,
  "masks": 16416,
  "bis": 16416,
  "simple": 2999,
  "joint": 5862,
  "pass": 0,
  "pre": 2
 },
 {
  "type": 5,
  "dm": 64,
  "attachments": 178,
  "masks": 6080,
  "bis": 6080,
  "simple": 1195,
  "joint": 1732,
  "pass": 0,
  "pre": 16
 },
 {
  "type": 6,
  "dm": 64,
  "attachments": 178,
  "masks": 7584,
  "bis": 7584,
  "simple": 1102,
  "joint": 1611,
  "pass": 0,
  "pre": 8
 }
]
