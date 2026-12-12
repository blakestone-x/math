# No diameter five-cycle in the strict long-middle degree-four case

**Corollary.** Let a seventeen-point planar set determine at most eight distances, with diameter graph of vertex-cover number at least four. If a degree-four diameter center has successive neighbor-arc gaps ((a,b,a)) with (0<a<b), its diameter graph has no five-cycle.

A diameter crossing with at most one new anchor distance is excluded by the [long-middle scarcity proof](../d4-symmetric-long-middle-one-novel/README.md) and its [primary ledger](../d4-symmetric-long-middle/README.md). With exactly two new distances, [the reflected reduction](../d4-symmetric-long-middle-both-shared-two/README.md) and [long-middle full-palette proof](../d4-symmetric-long-middle-requires-three/README.md) together rule out double contacts under these hypotheses. With three new distances the [exact double-contact partition](../d4-symmetric-long-middle-shared-two-two-plus-three-double/README.md) contains 126 necessary rows:

| Novel incidences at the two endpoints | Rows | Exclusion |
| --- | ---: | --- |
| 1+2 | 76 | [Disjoint full palette](../d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md) |
| 1+3 | 7 | [Rational support eliminations](../d4-symmetric-long-middle-shared-one-one-plus-three-double/README.md) |
| 2+2 | 42 | [Balanced full palette](README.md) |
| 2+3 | 0 | [Two common nonunit labels are impossible](../d4-symmetric-long-middle-shared-two-two-plus-three-double/README.md) |
| 3+3 | 1 | [Reflected double contact](../d4-symmetric-long-middle-reflected-three-double/README.md) |

Thus no true crossing can have two extreme contacts. The [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) makes the graph after removing the center bipartite, so a diameter five-cycle must use the center. Its neighbors on the cycle must be the extreme anchors, since both interior anchors are leaves. The remaining three-edge path between the extremes would contain a true crossing with two extreme contacts, which was excluded.

This eliminates five-cycles, not the remaining long-middle geometry or longer diameter cycles.
