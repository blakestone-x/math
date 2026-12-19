# Seven deeper five-mark anchor certificates

December 19, 2026 UTC. Independently internally audited. The following exact fixed-body bounds, the [diagonal transfer](../five-mark-global-upper-sector-and-elimination-3949/theorem.md), and the [previous chain](../five-mark-rational-anchor-chain-3952/theorem.md) give Δ(s) ≥ 7/25 on the whole closed interval [347653/5734400000, 1/2], with strict inequality above its lower endpoint. This lower endpoint is about 0.000060626. The positive gap below it is not settled by these anchors.

| Anchor | Bound on critical determinant | Closed transfer interval | Proof and replay |
|--:|--:|--|--|
| 1/96 | >5617/20000 | [2353/537600, 7249/537600] | [proof](96.md) · [exact checker](check-96.cjs) |
| 1/192 | >5609/20000 | [2153/1075200, 7337/1075200] | [proof](192.md) · [exact checker](check-192.cjs) |
| 1/384 | ≥14011/50000 | [5563/5376000, 521/153600] | [proof](384.md) · [exact checker](check-384.cjs) |
| 1/768 | ≥140057/500000 | [10501/21504000, 183833/107520000] | [proof](768.md) · [exact checker](check-768.cjs) |
| 1/1536 | >280057/1000000 | [104953/430080000, 367609/430080000] | [proof](1536.md) · [exact checker](check-1536.cjs) |
| 1/3072 | ≥1400143/5000000 | [521551/4300800000, 262777/614400000] | [proof](3072.md) · [exact checker](check-3072.cjs) |
| 1/6144 | ≥2800143/10000000 | [347653/5734400000, 245249/1146880000] | [proof](6144.md) · [exact checker](check-6144.cjs) |

Each consecutive interval overlaps the previous one by positive length. The normalized cubic coefficients are compared with exact integer arithmetic. Each checker starts from the scaled body, uses the repeating complete Minkowski contact and guard census, and verifies every retained leaf. The later checks use exact crossed-edge clipping instead of enumerating all active subsets after each cut; no failed branch is accepted. No exact critical determinant at a positive anchor is claimed.
