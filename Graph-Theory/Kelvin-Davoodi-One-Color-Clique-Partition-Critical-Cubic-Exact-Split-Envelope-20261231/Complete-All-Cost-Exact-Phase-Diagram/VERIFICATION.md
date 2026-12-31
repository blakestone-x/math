# Verification and reproduction

The theorem has passed two independent nonauthor mathematical audits and independent exact replays. It is not machine-formalized or externally peer-reviewed.

## Reproduction

From this directory:

```sh
node certificate.js
python3 independent-certificate.py occupancy-certificates.json
python3 check-patterns.py certificate.js
```

No external packages or LP solver are required for these three checks. The primary JavaScript uses exact BigInt fixed-point interval operations at scale \(2^{48}\). The independent Python uses scale \(2^{52}\), independently directed operations, exact midpoint-based choices, and different bisection aspect ratios. The certificates bound a complete rectangle, not samples on a grid. Floating-point values in the primary checker only choose which candidate integer to try; all acceptance tests use exact outward bounds. Depth and node-budget exhaustion fail closed.

## Actual observed primary terminal

- 75 initial rectangles covering \(107/100\le c\le91/50\), \(0\le p\le1/2\).
- 49,817 visited nodes, 24,946 leaves, maximum depth 20.
- 299 mass/row exclusions, 1,042 analytic equality-chart leaves, 23,605 strict expectation exclusions, zero unresolved or pending.
- 47 multiple-occupancy patterns, 127 exact type-pair rational coefficient identities.
- The final strict production checker excludes split chart index one; its replay passed with the identical full terminal counts.

## Actual independent Python terminal

- 75 initial rectangles, 55,553 visited nodes, 27,814 leaves, maximum depth 20.
- 302 mass/row exclusions, 1,108 chart leaves, 26,404 strict expectation exclusions, zero unresolved.
- 47 occupancy patterns and 341 individual-edge coefficient identities.
- A second independent direct expansion of the rational type combinations checked 47 patterns, 341 individual-edge coefficients, and 292 actual clique subsets.
- Independent unchanged primary-code replay reproduced the exact terminal counts.

These are two different exact coverage implementations with their own node totals, not added or disjoint numerical experiments.

## Mathematical scope and source checks

The independent auditors reconstructed the support reduction and Bernoulli budget, the ordered overlapping/disjoint repeated-pair count, the exact multiplicity excess identity, the rational clique coefficients and partition multiplicities, the safe monotonicity substitutions in mass and objective, the analytic split equality charts, the complete interval coverage and root accounting, and the explicit analytic cost threshold \(91/50\). Separate independent checks verified the exact ordered phase thresholds and finite-attainment characterization.

Primary source: Davoodi, [arXiv:2612.47431v1](https://arxiv.org/abs/2612.47431v1), Appendix A. Its repeated-pair formulas, weighted simplex reduction, Bernoulli bound and initial split construction are prior. The classical Erdős–Goodman–Pósa bound and Erdős–Faudree–Ordman near-complete split lower bound are credited. Immutable predecessors: [critical cubic law](https://github.com/blakestone-x/math/tree/7b53b5b4836faae4d8fc16a6a55a9a24dad2b82d/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231) and [first split transition](https://github.com/blakestone-x/math/tree/14b8622d130a535656deabb388b981a2cfac4ccb/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231/Exact-First-Transition-Diffuse-Extremizers-Spherical-Simplex).

No assertion is made that the complementary two-color conjectures follow. Internal audits and complete reproducible arithmetic coverage are distinct from an independent journal referee or a proof-assistant certificate.


Coordinating final replay: after the chart guard excludes j=1, the primary Node output was structurally identical to the supplied JSON (75 roots, 49,817 nodes). The separate Python implementation reproduced every printed count (75 roots, 55,553 nodes); the only textual difference was a terminal blank line. The labeled expansion checker reproduced 47 patterns, 341 edge identities, 292 clique subsets. The nine-page manuscript was compiled twice and every page rendered and visually inspected. Phase polynomial identity, exact remainder and endpoint signs were checked independently by symbolic rational algebra. The original source's strict inequalities were reread for the finite-attainment extension.
