# Complete separated-active h15 three-diameter partition

**Combined theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have exactly three diameter pairs and pairwise-nonadjacent diameter-active vertices.

The current packet directly excludes13 path-plus-edge types. This index additionally invokes the exact published matching and P4 packets. It is not a claim about adjacent active endpoints or other multiplicities.

## Exhaustiveness

The nine-rank cap rule and separation force every diameter chord to have cyclic step six or seven. Its possible neighbors occupy a consecutive four-vertex block, so separation forces maximum diameter degree two.

A graph with three edges, no isolated vertices in its active set, and maximum degree two can only be three disjoint edges, P4, P3 disjoint union K2, or C3. The triangle is impossible: its three cyclic hull gaps would each have to be at least six (each gap connects a diameter pair whose cyclic step is at least six), but they sum to15.

The direct enumeration of three-subsets of the30 eligible hull chords yields exactly:

|Graph shape|Labeled sets|Dihedral types|
|---|---:|---:|
|Three disjoint edges|140|7|
|P4|75|4|
|P3 disjoint union K2|360|13|
|Total|575|24|

Each row is independently matched as an exact set of canonical edge lists against the corresponding subset of the general123-type diameter census. This is not merely a comparison of counts.

## Literal published-source checks

`pinned-shapes.json` preserves the three published `independent.json` lists fetched at the exact revisions below. The checker compares their canonical edge sets to the matching and path sets above. The four matching types containing a step-six chord and the three all-step-seven matching types form a disjoint union of all seven matching types.

- Four matching types with a step-six chord: [`../n19-nine-h15-m3-step6-1028/theorem.md`](../n19-nine-h15-m3-step6-1028/theorem.md), commit `391ddbd1a7c3cf6673fd9dc82a051131f0828544`.
- Three all-step-seven matching types: [`../n19-nine-h15-m3-step7-1030/theorem.md`](../n19-nine-h15-m3-step7-1030/theorem.md), commit `2cac7cb407b873ef8e0c6d002b5ff573217b37f2`.
- Four P4 types: [`../n19-nine-h15-m3-p4-separated-1047/theorem.md`](../n19-nine-h15-m3-p4-separated-1047/theorem.md), commit `e341bc511a417b4cc8540adc7b65b1fd09ac8c72`.
- Thirteen P3-plus-edge types: [the current theorem](theorem.md), with complete fresh replay.

The published lists were read literally from `Erdos-132-convex-lattice/<directory>/independent.json` at each pinned revision. Their stored metadata and exact canonical partition are rechecked offline. All dependency results are scoped to n19 exactly-nine, h15; no n17/n18 count is imported.

Every direct packet includes all nonmaximal full second-distance masks, retains unresolved grouped masks, and excludes those residuals with unbudgeted complete terminal searches. This index imports no unfinished search.

The complete24-type separated three-diameter subgroup is therefore excluded. A full h15 separated-active theorem would additionally need its lower and higher multiplicity dependencies; this index deliberately does not assert that further synthesis.
