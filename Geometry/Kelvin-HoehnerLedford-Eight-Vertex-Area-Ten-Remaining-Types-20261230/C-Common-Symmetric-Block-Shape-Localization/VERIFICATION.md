# Exact verification and dependencies

## Pinned geometric inputs

- Verified seven-vertex global theorem and edge-envelope chain, pinned at [`33d20ddb18898ab914c1ff5fadac45d2723dbeaa`](https://github.com/blakestone-x/math/tree/33d20ddb18898ab914c1ff5fadac45d2723dbeaa/Geometry/Kelvin-Freeman-T5-Reciprocal-Polygon-Reduction-20261230). The concave edge envelope, signed angles, and angular budgets are used from that chain.
- Single-point increment inequality, pinned at [`33d20ddb18898ab914c1ff5fadac45d2723dbeaa`](https://github.com/blakestone-x/math/tree/33d20ddb18898ab914c1ff5fadac45d2723dbeaa/Geometry/Kelvin-Freeman-T5-Reciprocal-Polygon-Reduction-20261230/Single-Point-Increment-Localization).
- Source question Hoehner–Ledford, [arXiv:2205.09096v4](https://arxiv.org/abs/2205.09096v4), Problem 7.3; [published DOI](https://doi.org/10.1016/j.disc.2023.113595).

The manuscript includes the exact bare-cap tangent calculation and aggregate deficit. It does not invoke the stronger chord/support bounds requiring unrestricted-global-max stationarity.

## Exact raw checker hashes

- `bare.js`: SHA-256 `790472fe2504b19b7de00be0ac659342648d07b86b8ad2caebd6d3272e7018a8`.
- `checker.js`: SHA-256 `875627e77346b1ec4a499bf9f7b5588a1647dc59da93f7d31b973d65d6ce33bd`.

Author actual Node.js v24.24.0:
```json
{"U":["1613160","731264","36954"],"totalUpper":"4096210770984000000","deficit":"35095770984000000"}
```
Bare cap denominators: U scale (10^8), aggregate and deficit scale (10^{18}).

Rectangle checker four bands:

| Band | Nodes | Terminal cuts |
|---|---:|---:|
| 0: x ≤ .24 | 66431 | 33216 |
| 1: x ≥ .47 | 429049 | 214525 |
| 2: y ≤ .57 | 838195 | 419098 |
| 3: y ≥ .98 | 153587 | 76794 |
| Total | 1487262 | 743633 |

Every full binary tree satisfies nodes = 2 cuts − 1. The full coverage contains no unresolved boxes.

## Independent internal checks

Two separate nonauthor reviews passed the exact bare-cap bound (analytic concavity tangent, signed-angle budgets, cap constants and BigInt replay). Two separate nonauthor reviews passed the rectangle theorem, including independent actual Node execution of all four bands, the block labeling and edge multiplicities, critical endpoint roots and boundary limits, the necessary pair-separation and area lower bounds, and the interval subdivision. The independent full replay counts match the author counts above. Repeated replays are not added to the unique certificate node count.

No external referee acceptance or first-priority claim is made. The exact source and older equivalent literature had been screened in the preceding eight-vertex research lane. The classical edge-angle, Heron, and trigonometric identities are not claimed as original. This theorem only localizes the common-symmetric-block subfamily at high area; it does not establish the unrestricted maximum.
