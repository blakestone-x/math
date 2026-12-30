# Verification

Independent internal analytic review and an exact author diagnostic support the complete stated two-coordinate theorem.

An analytic reconstruction verified the dual-torus ellipse formulation and its converse, the support-segment reduction preserving the outer radius, normalization by log-scale convexity, the trust-region formula, and the incompatibility of the two derivative ratios at an interior stationary point. The boundary reduction, exact fixed-radius scalar optimization and global maximum were checked, including both endpoint radii. For equality, strict log-scale convexity rules out shrinking the support segment, and the inner-radius maximizing direction forces the original second ellipse to be a segment. The resulting orthogonal axes give the stated pair up to coordinate permutations and phases.

## Exact supplementary checks

Run `node checker.js` with Node.js. The retained author diagnostic was replayed on December 30, 2026, with output:

```
{ perpendicularRationalPairs: 14641, branchIdentities: 5445,
  stationarityRatioChecks: 1280 }
```

Exact BigInt rational arithmetic checks the squared global bound on a rational grid, the piecewise branch identities, and the strict derivative-ratio comparison on the specified parameter grid. These are corroborations of the algebra only, not a proof by enumeration.

Primary source: [Li–Zhao–Li, arXiv:2612.38658v1](https://arxiv.org/abs/2612.38658v1), §7, first open question. The source's exact lower-bound witness, value and dual support formula are prior. The manuscript determines sharpness, the fixed-radius optimum and equality cases for complex ℓ1² with circle maxima; no higher-dimensional or other circular-mean assertion. No external referee acceptance or proof-assistant certification is claimed.
PDF SHA-256: b0deb15f19dcbc7525423de8f9775fe9e8bc8ff04b5d3c656c978c779135500e
TeX SHA-256: 81c8b1b0a46eb736d384a68e518fe3779afba576e1b662eff33a8c8f158ce6f5
