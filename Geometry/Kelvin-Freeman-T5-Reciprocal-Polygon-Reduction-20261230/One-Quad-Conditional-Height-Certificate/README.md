# Freeman: one-quadrilateral boundary exclusion

**Scope:** a unit-sphere seven-vertex polyhedron containing the origin with the specified one-quad graph has surface area at most 7.5605. This is below the regular pentagonal bipyramid, approximately 7.560546. Together with previous graph exclusions, all nonsimplicial origin-containing types are excluded. Strict T4 and T5 remain unresolved.

See paper.tex for the statement/proof; manifest.json records each exact checker version and expected result. Run `node replay.js` from this folder (Node.js, no external dependencies). Eight universal BigInt and sixteen local dyadic chart checks passed, 747,740 local nodes in one unified final checker. The original wider-domain passes are retained as development history; the two genuine failed branches were repaired with coupled chord and cluster height bounds. Independent internal audits passed; external review and priority remain provisional.

## Proof dependencies
- [Voronoi-edge bound and T1–T3 / lower-edge-count exclusions](../../Kelvin-Seven-Vertex-Inscribed-Area-Exclusions-20261228/README.md), including the origin-containment argument and flip checker.
- [Reciprocal-polygon reduction and boundary classification](../README.md).
- [Exact two-quadrilateral certificate](../Double-Quad-Hyperbolic-Cycle-Certificate/README.md).

The unified final checker has been independently replayed by two nonauthors, and the interval arithmetic and geometric/graph reduction have separate analytic audits. The historical mixed-version runs overlap the final run; node counts are not added.
