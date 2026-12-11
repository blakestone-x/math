# An eleven-vertex partial pair of staggered hexagons

**Theorem.** Let a planar set with at most nine distances contain eleven of the twelve vertices of two concentric regular hexagons inscribed in a common circle, where their relative phase, after choosing orientation and labeling, lies strictly between 0 and π/6. Every other site is on the circle or at its center. Such a configuration cannot be a nineteen-point counterexample to Erdős–Pach #132.

Reflecting in a line that bisects the starting phase swaps the hexagons. A subsequent rotation by a multiple of π/3 can send any omitted index to the last vertex of the second hexagon. Thus choose this missing index, leaving the entire first hexagon and five vertices from the second.

The rational circle parametrization and exact primitive anchor equations are those of the [complete two-hexagon proof](../n19-nine-twohex-1017/theorem.md). Removing the one site does not remove any old lengths: the intact hexagon still supplies its three internal angles, and each cross-angle type is represented from every vertex of the other hexagon by one of the six vertices of the intact hexagon. Thus all nine physically distinct old lengths in the open phase interval are present. Any further point has only old distances to every site of this eleven-point core.

The first three vertices of the intact hexagon are the anchors. The exact checker runs all 729 old assignments with the deleted site **not imposed as a distance constraint**. It allows the missing site, since it lies on the common circle. All other candidates are excluded or belong to the core, its center, or the six reflected moving-hexagon sites, all of which lie on the common circle. The six residual rational-coordinate functions are verified by exact polynomial identities. No sampled phase or assumed algebraic conjugate enters.

A nineteen-point completion therefore has at least eighteen cocircular sites. The [seventeen-circle classification](../n19-nine-circle17-1016/theorem.md) gives a regular nineteen-gon or a regular eighteen-gon with center, neither a counterexample.

## Scope and replay

Run `python3 verify.py` with SymPy. This is the open-phase two-coset branch only, not an eleven-circle theorem. Indeed, Kneser gives |H|≥3 for an eleven-site angular subset with at most nineteen differences. If it occupies j≥2 cosets of H, the necessary inequalities j|H|≥11 and (2j−1)|H|≤19 permit only j=2 and |H|=6. The two regular hexagons then supply twelve slots of which eleven are occupied. Phase π/6 is a single regular-grid case and is not part of the open-phase calculation.
