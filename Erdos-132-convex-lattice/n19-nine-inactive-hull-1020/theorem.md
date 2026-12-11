# Analytic inactive-hull crossing restrictions for n19 nine distances

Let H be the strict hull, h=|H|, A its diameter-active sites, a=|A|, and B=H\A. Write d for the second-largest length. The [unmarked fourteen-core obstruction](../n19-nine-core14-lowhull-1017/theorem.md) proves
 alpha(G_d[B]) <= h-6.
Indeed, nonextreme sites have neither D nor d between them and have no d-edge to a diameter-inactive hull site. An independent(h-5)-subset of B, together with all19-h nonextremes, would be a forbidden fourteen-site core.

## Crossing lemma

Every distance-d edge xy with x,y∈B crosses every diameter edge uv. All four endpoints are distinct strict hull vertices. If these disjoint edges did not cross, they would be opposite sides of their convex quadrilateral. Both diagonals have an endpoint in B, so both have length at most d. But the sum of the diagonals of a strict convex quadrilateral exceeds the sum of either pair of opposite sides, here D+d>2d. Contradiction.

Fix a diameter edge uv. The graph G_d[B] is therefore bipartite according to the two open halfplanes bounded by its line. No other strict hull vertex lies on that line. Each side is an independent set, hence each contains at most h-6 vertices of B. Thus
 |B|<=2h-12, and a>=12-h.

Concrete consequences are:
- h=6: all six hull sites are D-active;
- h=7: at least five are D-active;
- h=8: at least four are D-active;
- h=9: at least three are D-active, excluding a single-diameter graph.

Each diameter pair has two endpoints, so m_D ≥ ceil(a/2). In particular h=7 requires at least three diameter pairs, and h=8 or 9 requires at least two.

More precisely, by König's theorem for this bipartite graph,
 nu(G_d[B]) = |B|-alpha(G_d[B]) >= 6-a.
When this lower bound is nonpositive it is vacuous.

## Consequence for diameter cycles

If G_d[B] has any edge xy, every diameter edge crosses xy by the same crossing lemma. Thus the diameter graph itself is bipartite, partitioned by the line xy. In particular it has no odd cycle; it is a forest. Indeed, select the vertices of any putative diameter cycle. Its cycle already has as many diameter edges as vertices, so Hopf–Pannwitz excludes extra diameter chords. The induced diameter graph is exactly that cycle, which must be odd by the standard odd-cycle clause of the planar diameter-graph lemma. A bipartite diameter graph therefore has no cycle.

If a<=5, then |B|=h-a>h-6, so the independence bound forces G_d[B] to have an edge. Hence a<=5 forces a diameter forest. Equivalently, every cyclic diameter graph in the n19 nine-distance branch has at least six active vertices. The forest conclusion uses only the general diameter-graph cycle property, not an n18 forest theorem.

For the cycle property one may cite Lemma8(3) and its sources in Amit–Claude, *The largest planar seven-distance sets*, v3, https://hexagonmath.org/pdf/2610.00534v3 . All remaining deductions above are elementary and independent of the two-marked computational extension.
