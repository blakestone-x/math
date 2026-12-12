# Fourteen hull vertices and seven diameters: a forest or an alternating heptagram

Suppose that nineteen planar points with exactly fourteen strict hull vertices are a counterexample to the two-rare-distances assertion of Erdős–Pach #132, and exactly seven pairs attain their diameter. The diameter graph on its active vertices has maximum degree at most four. It is either a forest on at least eight active vertices or, up to hull rotation and reflection, the **single alternating seven-cycle**: with hull vertices numbered from zero to thirteen, take all seven even vertices and join indices differing by six modulo fourteen. That cycle has not been excluded. These results do not settle the seven-diameter branch or all nineteen points.

The [six-diameter exclusion](../n19-h14-m6-complete-1351/theorem.md) is a separate result. Here both the Python and JavaScript fourteen-hull enumerators from [batch 1248](../n19-h14-m6-eight-and-twelve-endpoint-1248/theorem.md) are run with **seven** diameter edges. They implement the necessary crossing, cyclic-step and extremal-ear restrictions as in [1184](../n19-h14-m5-complete-1184/theorem.md). Those restrictions, the simultaneous spoke caps, the second-distance mask test and the ten-chamber rank engine depend on the actual edge set, not on a hypothesis of exactly six edges. The only changed parameters and selectors are displayed in the replay script. No six-edge result is applied to a seven-edge graph.

**Census.** The two enumerators give identical sets of 18,969 dihedral orbits. There are none on fewer than seven active vertices. We selected all types on seven active vertices or with a vertex of degree at least five. Per-subsector initial counts are:

|Active vertices|Maximum degree|Types|Raw second-distance masks|
|---:|---:|---:|---:|
|7|2|29|13,019|
|7|3|123|4,324|
|7|4|40|791|
|7|5|3|3|
|8|5|53|6,670|
|8|6|1|86|
|9|5|57|24,311|
|10|5|12|4,508|

The union has 318 types and 53,712 necessary raw masks. This proof excludes 317 types, not 318. The untested exception is Python index 18967 (zero based), explicitly the seven edges (0,6),(0,8),(2,8),(2,10),(4,10),(4,12),(6,12), and accounts for 1,471 raw masks. Its status is not inferred from any partial computation.

**Exclusions.** For all 317 other types, the Python mask generator checked the raw count and cap against the independent JavaScript census. The simultaneous spoke bound removed 26,677 of 52,241 raw masks. On the 25,564 retained masks, grouped propagation made 31,678 visits, yielding 7,003 chamber rows and 3,319 distinct terminal masks within types. No nine-cycle shortcut was needed. In ten chambers each, all 3,319 terminal inputs closed; 51 first-pass cutoffs were resolved by the larger budget. Solver visits were 567,760 first-pass and 237,775 on retry, with no final cutoffs. The preserved sorted per-type blocks contain every one of the 94 cumulative fresh terminal checkpoints, not just a final exit status.

**Why a cycle is confined to the seven-endpoint case.** Every vertex of the diameter graph is strict on the hull and disjoint diameters cross. Every simple cycle is odd. The triangle case is immediate. For a cycle of length k≥4, denote its vertices in graph order by v₀,v₁,…,vₖ₋₁. The disjoint end edges v₁v₂ and vₖ₋₁v₀ cross, so v₂ and vₖ₋₁ must be on the same open side of the line v₀v₁ (otherwise those end edges cannot cross). The k−3 intervening edges of the path from v₂ to vₖ₋₁ all cross v₀v₁ and switch sides. Hence k−3 is even. This is the standard convex diameter-cycle parity argument. No edge of another component can cross all edges of an odd cycle, since its line would give a bipartition of that cycle. Thus any diameter graph with a cycle is connected on its active vertices and has at most seven such vertices (a connected cyclic graph has at least as many edges as vertices). The complete seven-endpoint census and exclusions leave precisely the alternating seven-cycle as a necessary cyclic pattern.

**Replay.** With Python 3.10+ (assertions enabled) and Node, run:
```
python3 -B replay.py
python3 -B replay.py --full
```
Default: reconstruct both entire orbit censuses, all 318 selected JS raw counts, the 317 complete original type blocks and totals, and two fresh representative checks (including a successful retry). Full: recompute all 317 closed types from an empty terminal cache and compare every per-type block exactly. For nonstandard directories use `--base PATH` for batch 1248's twelve-endpoint source; `--extract NEW_DIR` exposes the unmodified raw-mask census and sorted per-type receipt. Source hashes and archived receipt hashes are pinned.
