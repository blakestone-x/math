# Verification

Two independent internal analytic reviews reconstructed all claimed scopes.

- The fixed-family Gram construction, insertion word lengths, and adaptive breadth-first moment oracle were checked against Lu's exact source family. Rank deficiency returns failure. The quadratic constraint system always contains the true diagonal algebra on a promised graph, and equality of the dimensions certifies the recovered coordinate lines. Exact projection of the all-ones vector fixes their positive unit representatives. Bit complexity was checked using uniform bounds on the inverses of the integer word matrices, rational linear algebra and polynomial-time rational factorization.
- A separate analytic reconstruction checked the rank-sensitive Boolean bias bound, entropy estimate for robustness against every allowed row deletion, uniform binomial degree-class and two-sided tail estimates, covariance, seed stability, and the successive cut-exposure argument. All cut independence is conditional only on the graph outside a fixed candidate class; the simultaneous union bounds are established before adaptive selection of the actual degree class. Neither review used empirical reconstruction to support the probability theorem.

## Supplementary exact local checker

Run `node checker.js` with Node.js. The retained author diagnostic was independently replayed on December 30, 2026, returning:

```json
{"hiddenFixtures":320,"fullFeature":160,"deficientFeature":160,"rows":6886,"coordinateBasisEquations":42068,"inverseEntries":8160,"polynomials":33861,"truthValues":1065446,"polarRanks":33861}
```

The hidden-coordinate fixtures use exact unimodular transformations and rational rank calculations. The complete finite enumeration of nonzero squarefree degree-one/two Boolean polynomials (no constant, dimensions 1–5) checks support and the polar-rank bias inequality using exact integers. These are local mathematical diagnostics, not implementation or testing of the full decoder; the analytic proof establishes the asymptotic guarantee.

Primary source: [Lu, arXiv:2611.01838v1](https://arxiv.org/abs/2611.01838v1), especially Theorem B.1, Lemma B.6, Corollary C.2, and the paragraph on polynomial-time decoding following Proposition A.7. Earlier moment representation: [Lu–Li, arXiv:2607.21494v2](https://arxiv.org/abs/2607.21494v2). The source's identification and spanning construction are prior. The claim under review is the constructive polynomial-time decoder for the supplied profile, not a new identification theorem, reduced diameter, or arbitrary-graph guarantee.

No proof-assistant certification or external referee acceptance is claimed.
PDF SHA-256: 05187f3c8cd60c5c1fde2ce3569316a716aa404348bd29783a56b7bd5adbe135
TeX SHA-256: 4f1498400eb9c3d0469eeff9b8ebc22bd84934bab2f84e3a61aea0d1d1dfb049
