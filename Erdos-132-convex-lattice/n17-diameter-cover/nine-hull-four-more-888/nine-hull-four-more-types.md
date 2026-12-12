# Four further low-hull diameter types excluded

## Scope

For a hypothetical 17-point Erdős–Pach #132 counterexample with exactly nine strict hull vertices 0,...,8 in cyclic order, none of the following can be its complete diameter graph:

1. m=8: 03,04,05,15,16,26,37,38.
2. m=8: 03,04,05,15,16,27,37,38.
3. m=8: 03,04,05,15,26,27,28,38.
4. m=7: 04,05,06,16,26,27,38.

This closes four explicitly named graph types, not all nine-hull cases. All four use the same lower multiplicity bound: each non-diameter distance occurs at least 18 times. No m=8-specific surplus bound is transferred to the m=7 case.

The proof uses the pinned [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md), the active-disk adjacency lemma from the first two nine-hull exclusions, and the [degree-two Hall-compression identity](../degree-two-hall-885/hall-compression.md). The one-site and paired radial necessary conditions are the same as in the [preceding third-tree certificate](../nine-hull-third-tree-885/nine-hull-third-tree.md), with the additional exact two-circle test described below.

## Second-distance reduction

Write D>d>t for the three largest distances. Nine-core implies that every hull center has a nonextreme d-neighbor, while there are no D or d edges between two nonextremes.

For each graph, the checker independently verifies:
- A graph-induced matching of two diameter edges, hence d>=D/sqrt(2).
- Maximum nonextreme d-degree two under the multi-ear and diameter-wedge tests.
- Exactly five possible consecutive d-doubles, after the common-diameter-center extreme-neighbor condition.
- At most six hull d edges, from the strict opposite-side quadrilateral test.

The allowed doubles and hull d pools are:

Type 1:
doubles 67,56,23,12,01;
hull pool 06,14,25,27,36,48.

Type 2:
doubles 67,56,23,12,01;
hull pool 06,14,17,26,28,48.

Type 3:
doubles 56,23,12,08,01;
hull pool 02,14,16,25,37,48.

Type 4:
doubles 78,67,34,23,08;
hull pool 03,15,17,28,37,48.

A double cannot be repeated: two radius-d circle intersections for hull centers separated by at most D are at least D apart, whereas any pair involving a nonextreme point is strictly shorter than D. Therefore the eight nonextremes supply at most 8+5=13 d incidences, and at least five of the six hull candidates must actually have length d. The only hull d assignments are the full six-edge pool and its six five-edge subsets.

The attachment multigraph Q has the chosen consecutive doubles as edges and the singleton attachments as loops. The exact Hall identity says every loop-free tree component must contain a hull D/d chord. For every double subset capable of reaching 18 d pairs, the checker asserts that at most one component contains such a chord. Every other component requires a singleton. Eight attachment slots then force exactly one chord-containing component, exactly one singleton on each other component, and no d-isolated nonextreme. Every singleton location in its component is tested.

All eight nonextremes consequently lie on the boundary of K=intersection B(H_i,d). They are in strict convex position, with cyclic order determined by the active center arcs and their transitions. This justifies the inner diameter-edge crossing condition used below.

## Third-distance search

For each of the seven d assignments, enumerate every t subset of its necessary hull candidate pool. The exact radial-sign enumeration retains all antipodal ties and all nonvertex hull-edge possibilities.

The one-site monotone upper-bound procedure starts with every candidate hull t-neighbor, prunes only known-rank violations of strict crossed-diagonal domination or radius-disk convexity, and retains every subset of the final candidate set with every compatible radial signature. This overcounts rather than assumes that all maximal neighborhoods occur.

For each possible pair of nonextremes, test both alternatives:
- Their distance is exactly t.
- Their distance is unspecified but at most the fifth ascending rank.

The relative perpendicular-bisector signs of the two known d/t profiles must be consistent with a line cutting the convex hull. Their radial signatures are coupled by enumerating every possible location and tie of the joining ray, reversed at the other endpoint. Known-rank crossed-diagonal and convex-disk triangle tests are applied to the resulting pair placements.

An inner t edge also requires an opposed hull witness bridge between its endpoints' d-neighbor sets, at hull length D or d. Any two disjoint inner t edges must cross in the already established inner cyclic order. The checker enumerates maximum subsets of the permissible bridge edges with that crossing property, including edges forced because the rank-at-most-five alternative is impossible. Each attachment pattern's initial bridge maximum is independently checked to be at most eight.

## Additional exact two-circle filter

For each partial selected inner t graph, construct three separate adjacency layers for the exact lengths D,d,t. For every pair of distinct centers A,B and every pair of these exact radii r,s, count their common neighbors in the respective radius layers. Three distinct common points are impossible: two circles with distinct centers have at most two intersections.

Only exact D,d,t edges populate these layers. Unspecified edges with an upper rank bound are never treated as equal-radius incidences. Because a detected three-point intersection persists when further edges are added, it is safe to prune a partial inner-edge selection immediately.

One example explains why the new filter is useful. In Type 1, the preliminary paired relaxation retained a pattern with hull d pairs 06,14,25,27,36 and hull t pair 48. Label the eight inner points in cyclic order, with d-neighborhood masks
[3,6,12,16,96,64,192,256].
Thus X_0 and X_1 are each d from hull point 1, and X_4 is t from hull point 4. The candidate five-edge inner t graph includes X_0X_4 and X_1X_4; hull pair 14 has length d. Hence hull point 4, X_0, and X_1 would all lie in both the radius-d circle about hull point 1 and the radius-t circle about X_4. This is impossible.

That example is not substituted for an exhaustion argument: the final checker resumes the complete profile search and applies the two-circle condition to every partial inner-edge choice.

## Exact replay

Run `node verify-nine-hull-four-more-types.cjs`.

All seven hull d assignments are exhausted for each of the four types. The totals are:

| Type | Surviving hull-t masks before coupling | Coupled attachment instances | Search nodes | Complete profile assignments | Survivors |
|---|---:|---:|---:|---:|---:|
| 1 (m=8) | 13 | 43 | 51,309 | 2,280 | 0 |
| 2 (m=8) | 14 | 44 | 19,436 | 398 | 0 |
| 3 (m=8) | 13 | 31 | 20,511 | 552 | 0 |
| 4 (m=7) | 13 | 43 | 5,233 | 22 | 0 |

The executable asserts the detailed seven-row output for every type, the six-edge hull pools, the five-double counts, and the initial degree and matching properties. All 161 coupled instances fail. This is a finite necessary-condition certificate, not an unrestricted or floating-point coordinate search.
