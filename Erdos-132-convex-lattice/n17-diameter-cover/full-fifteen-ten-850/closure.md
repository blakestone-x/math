# Erdős–Pach #132: the entire fifteen-hull, ten-diameter case is impossible

**Theorem.** No 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) can have fifteen strict convex-hull vertices and exactly ten diameter pairs. There is no maximum-diameter-degree assumption, no connectedness assumption, and no assumption excluding isolated second-distance chords.

1. At most eight distinct distances are possible by multiplicity. The [longest-side cap lemma](../altman-isolated-chords-803.md) therefore limits diameter edges to physical hull steps 6 or 7, and forces the two neighboring step-7 edges around each step-6 unit. In particular, the maximum diameter degree is at most four.
2. The [local forest certificate](bridge/local-forest-bridge.md) imposes only these edge conditions and the crossing-or-incidence condition. All 32,538 labeled ten-edge masks are acyclic, in two exact replays. With at most 15 active hull vertices, the resulting forest has at most five nontrivial components.
3. In the subcubic case, [one component](../../../notes/Fathom-proof-batch-2026-12-10-831utc.md), [two and three](../../../notes/Fathom-proof-batch-2026-12-10-849utc.md), [four](../../../notes/Fathom-proof-batch-2026-12-10-843utc.md), and [five](../../../notes/Fathom-proof-batch-2026-12-10-836utc.md) were excluded separately. These proofs cover both presence and absence of isolated second-distance chords.
4. [The degree-four certificate](degree-four-exclusion.md) independently enumerates all 107 remaining diagram types. Just three labeled second-/third-distance patterns survive the hull constraints; none allows even one of the required nonextreme profiles among all 275,792 signed radial orders.

Both new forest checks and the degree-four enumeration matched independent runs. This closes the exact hull/diameter-count pairing, not the general 17-point problem or other hull and diameter counts.
