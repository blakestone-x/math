# Seven inscribed vertices: strict surface-area exclusions via a concave Voronoi-edge bound

Toward [Freeman et al., Conjecture 1.2](https://arxiv.org/html/2212.12778v2), the conjectured regular pentagonal bipyramid maximizer among convex hulls of at most seven points on the unit sphere, whose area is $\frac54\sqrt{50-6\sqrt5}=7.560546\ldots$.

**Partial theorem.** For a full-dimensional inscribed seven-vertex polytope containing the origin (allowing boundary), the following cases have surface area strictly below the conjectured maximum:

| Simplicial type | Degree sequence | Certified upper bound |
|---|---|---:|
| T1 | (3,3,4,4,5,5,6) | 7.54634 |
| T2 | (3,3,4,4,4,6,6) | 7.46003 |
| T3 | (3,3,3,5,5,5,6) | 7.49698 |

Additionally, at most 12 actual edges, or a facet with at least five vertices, rules out a global maximizer; the 11- and 12-edge cases have independently replayed caps 7.489835 and 7.537773 respectively. Any global maximizer is full-dimensional and contains the origin, so these exclusions apply to global optimality.

The analytical contribution is a concave two-angle Voronoi-edge relaxation, with exact rational interval tangent certificates, handling perpendicular feet outside the relevant sectors. A projective ball automorphism resolves origin-boundary cases without changing the face lattice.

[Complete proof](proof.md) · [Audit receipts](audit.md) · [Exact interval verifier](check.js) · [Combinatorial flip check](flips.js)

This is **not the complete conjecture**. The octahedron-plus-stack (T4) and arbitrary combinatorial pentagonal bipyramid (T5), and remaining nonsimplicial cases with 13 or 14 edges and triangle/quadrilateral facets, require further work. Prior equifacetal and geometric bipyramid results are credited; no priority or external review claim. The inequality bounds origin-containing representatives, not arbitrary origin-outside shapes; the latter cannot be global maximizers.
