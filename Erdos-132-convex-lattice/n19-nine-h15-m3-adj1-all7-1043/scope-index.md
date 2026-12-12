# Complete one-adjacency three-diameter matching subgroup at fifteen hull vertices

**Combined theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have a three-edge diameter matching whose six endpoints have exactly one adjacent pair in hull order.

This is not a full three-diameter theorem. Other endpoint adjacency patterns and nonmatching diameter graphs are separate.

## Exhaustive disjoint partition

Disjoint diameters cross, and a matching on six cyclic endpoints pairs opposite endpoints. There are1050 six-subsets of the fifteen-cycle with exactly one adjacent pair, giving38 dihedral forced-matching shapes. The diameter cap bound prohibits cyclic steps below five; a step-five diameter forces two near-full additional diameters sharing endpoints and is impossible in a matching. Thus every matching chord in the claimed subgroup has step six or seven.

Exactly19 of the38 endpoint shapes have all steps at least six. Partitioning by the number of step-six chords gives:

|Step-six chords|Types|Proof|
|---|---:|---|
|3|1|Published1031|
|2|6|Published1033|
|1|9|Published1041 scope index, with1034 and1039 dependencies|
|0|3|Current all-step-seven packet|

The generic123-type three-diameter graph census independently selects the identical19 canonical matching types and the identical four subsets. `verify.py` checks exact set equality for each part, not merely the counts1+6+9+3=19. Only hull rotations and reflection identify types.

## Pinned dependencies

- Three step-six chords: [`../n19-nine-h15-m3-adj1-step6-1031/theorem.md`](../n19-nine-h15-m3-adj1-step6-1031/theorem.md), commit `d7021f4474c8997f2935514f8189eebb13d95035`.
- Exactly two: [`../n19-nine-h15-m3-adj1-two6-1033/theorem.md`](../n19-nine-h15-m3-adj1-two6-1033/theorem.md), commit `0b4f91f0b4f78e1b704e8a192be52a45a868a5d9`.
- Exactly one, all nine types: [`../n19-nine-h15-m3-adj1-one6-gap2-1041/scope-index.md`](../n19-nine-h15-m3-adj1-one6-gap2-1041/scope-index.md), commit `1752c42b74b9a3b96b7f6e9555cf26845fd7bd50`.
  - Its disjoint two-type proof is pinned at `b10a3a960a6da3eaa5158193d89c3f9838e16a0b`, [`../n19-nine-h15-m3-adj1-one6-disjoint-1034/theorem.md`](../n19-nine-h15-m3-adj1-one6-disjoint-1034/theorem.md).
  - Its incident gap-three proof is pinned at `4430989c11f9d99e8f464ec8ffd6a05ee700bc6a`, [`../n19-nine-h15-m3-adj1-one6-gap3-1039/theorem.md`](../n19-nine-h15-m3-adj1-one6-gap3-1039/theorem.md).
- Zero step-six chords: [the current theorem](theorem.md), with complete standalone replay.

All four parts use the same proved bound of at most five off-hull second-distance pairs, hence at least fifteen hull pairs. Nonmaximal full masks are included. Every surviving grouped mask in the referenced packets is explicitly retained and then excluded by a complete unbudgeted terminal search. No unresolved cutoff is imported.

|Step-six chords|Types|Full masks|Grouped visits|Terminal masks|Terminal visits per order|
|---|---:|---:|---:|---:|---:|
|3|1|35,228|80|0|0|
|2|6|459,024|7,888|0|0|
|1|9|1,466,111|131,664|18|334|
|0|3|967,334|338,700|200|20,536|
|Total|19|2,927,697|478,332|218|20,870|

The theorem makes no assertion about other active-endpoint adjacency counts, shared-endpoint diameter graphs, or different hull sizes.
