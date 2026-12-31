# Verification record

**Analytical status:** Two independent nonauthor reviews passed for the all-graph sparse theorem; two separately passed the triangle-free bounded-codegree theorem and the triangle-free sparse mechanism. Reviews checked the source paired skeleton and interface matchings, actual conflict cap from the initial Hall orientation, high-donor elimination, all interface-mark degree increments, strict survival threshold of unmarked center groups, absence of new conflicts after matching reassignment, and compatible donor-receiver perfect matchings. They independently verified the simultaneous valid attachment of distinct fresh leaves, preservation of exact edge partition and tree count, all degree formulas, and odd-order pendant padding. No external peer review or formal proof verification is claimed.

**Source and prior:** Botler et al. arXiv:2612.45471v1, Problem 3, Lemma 5, Theorems 4 and 6, Section 4. Earlier Chung, Botler, and Botler–Hoffmann tree-partition bounds and the source skeleton are credited, along with classical Hall and density estimates. Recent and older literature searches and mathematical proof registries found no identical O(√m) general edge-partition theorem, nor the displayed codegree-sensitive extension. This does not establish absolute novelty.

## Graph-level finite diagnostic

Run `node graph-checker.js`.

Actual original V8 terminal output:

```json
{"cases":28649,"byN":[[2,1],[3,4],[4,38],[5,728],[6,26704]],"random":1170,"special":4,"initial":53096,"transfers":3500,"nonempty":3,"maxgroup":2000,"highest":101,"first":29250,"second":15725}
```

The counts by n are all connected labeled simple graphs on 2–6 vertices (27,475 total). The seeded random suite contains 30 connected graphs per order 7–45 (1,170 total). Four special windmills of 100, 500, 1,000 and 2,000 triangles exercise large transfer groups. The diagnostic constructs and checks the paired skeleton, capacitated orientation, both interface-reallocation phases, actual conflict caps, surviving group size, compatible Hall matching, endpoint absence, exact edge partition, tree connectivity/acyclicity, all degree bounds and odd leaf deletion. The maximum group size reached is 2,000. The four special fixtures are not included in the exhaustive or random counts. Numerical square-root calls in this diagnostic are finite small-integer thresholds; the proof establishes bounds analytically.

## Abstract incidence-level diagnostic

Run `node group-checker.js`.

Actual original V8 terminal output:

```json
{"cases":3000,"original":1059950,"surviving":5345,"transfers":338636,"maxsize":178,"markDegree":82}
```

This separately tests deterministic random abstract conflict-incidence systems with bounded donor group count, verifies marked-interface degree bounds, strict surviving-group size, group perfect matching avoiding self and repeated donor-to-receiver pairs, and terminal no-repeat conditions. It is not a graph-level test or a formal proof. Do not combine these counts with the graph fixture counts, with earlier C4-free diagnostic counts, or with independent review totals. Both code files are supplemental diagnostics.
The direct algebraic triangle-free sparse corollary 14⌈√(m′/2)⌉+9 was separately analytically confirmed: use the general Hall edge-density bound D0, actual conflicts ≤D0 by distinct outgoing incidences at either root, then instantiate the independently audited repair bound D+13c+9 with D=c=D0. This is not a third source claim.

Independent root Node.js executions of both included diagnostics reproduced the exact original JSON counts and exited successfully. The tests remain finite diagnostics, not the proof.
