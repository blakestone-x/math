# Verification, dependencies and reproduction

## Pinned mathematical inputs

The present result uses two previously audited results. It does not rely on an unreviewed stronger uniform local radius.

1. Exact symmetric (D_{2d}) optimum and root isolation, pinned revision
[`00d4a4ad279fc038834101ba399c4a806ceaa3d5`](https://github.com/blakestone-x/math/tree/00d4a4ad279fc038834101ba399c4a806ceaa3d5/Geometry/Kelvin-HoehnerLedford-Eight-Vertex-Area-Ten-Remaining-Types-20261230/D2d-Symmetric-Optimizer).
2. Shared-half-chord exact local maximum, anisotropic radius (0.016) for outer--outer edges and (0.010) for others, pinned revision
[`7a542abae342403f083e67402795edee0d61e702`](https://github.com/blakestone-x/math/tree/7a542abae342403f083e67402795edee0d61e702/Geometry/Kelvin-HoehnerLedford-Eight-Vertex-Area-Ten-Remaining-Types-20261230/C-Shared-Half-Chord-Local-Maximality/Integrated-Anisotropic-Extension).
Base local proof:
[`b2dfec6ac258301c65f1093a78fef8ecaffa2fb0`](https://github.com/blakestone-x/math/tree/b2dfec6ac258301c65f1093a78fef8ecaffa2fb0/Geometry/Kelvin-HoehnerLedford-Eight-Vertex-Area-Ten-Remaining-Types-20261230/C-Shared-Half-Chord-Local-Maximality).

## Exact reproduction

Checker SHA-256: `535447667c85c4f0413096c58b5aaced5587be44be1e200989c22edd997476ae`.

Node.js v24.24.0 author run, four charts:

| Chart | Nodes | Cuts | Local | Strict leaves | Highest strict upper |
|---:|---:|---:|---:|---:|---:|
| 0 | 87627 | 17536 | 176 | 26102 | 8.122233130633331 |
| 1 | 27435 | 12892 | 0 | 826 | 8.121985001680768 |
| 2 | 8279 | 4002 | 0 | 138 | 8.12070945053012 |
| 3 | 5679 | 2840 | 0 | 0 | n/a |
| Total | 129020 | 37270 | 176 | 27066 | |

All complete binary tree identities verified. The actual outward lower endpoint of the strict rational cap is (8.122235502136972), smaller than the certified reference area lower endpoint. For each chart:
```sh
node checker.js 0 100
node checker.js 1 100
node checker.js 2 100
node checker.js 3 100
```

The checker command-line parameter is an integer numerator in units (10^{-6}). The theorem and these results are for numerator 100 only. Runs at other values must not be represented as this certificate.

## Independent review

The independent mathematical review reconstructed the two canonical block configurations, radial orientation signs, the quaternion cover, and all convexity cuts. It also checked the thirteen-coordinate mean-value argument, the interval arithmetic, exact anisotropic local gate, strict cap and complete tree counts. Independent numerical replays are reported with their own counts below. The author counts above are not added to repeated independent replay counts.

Two separate nonauthor internal mathematical audits passed. One independent referee ran all four exact Node charts and reproduced the complete author counts. A second independent reviewer reconstructed the interval/geometry proof and ran charts 2 and 3, matching their counts. The coordinating reviewer also executed all four exact charts in Node.js v24.24.0 and verified the same SHA-256 and total 129020 nodes. These are independent internal checks, not external peer review.

## Scope and prior work

Classical Gram geometry, quaternion rotations, and Heron's formula are used, not claimed as inventions. The source problem is Hoehner–Ledford, [arXiv:2205.09096v4](https://arxiv.org/abs/2205.09096v4), Problem 7.3; [DOI](https://doi.org/10.1016/j.disc.2023.113595). The preceding research lane screened the canonical repository, recent versions, and older equivalent formulations. No independent external assessment of priority or correctness has been received. The present theorem is a conditional localization result, not a resolution of the unrestricted problem.
