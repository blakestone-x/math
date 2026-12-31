# Technical record

- Mathematical freeze: 9888 bytes, SHA256 bd3be209869153f6b8584f5f49f2787dd736955a52c2f9e1b748ebe35f3d833c.
- Independent analytical reconstructions by coordinating and prior reviewers checked the lift, CRT count, involution fixed-point weighting, exact tail and period. The finite-field checker separately implemented polynomial arithmetic and direct orbit enumeration.
- Checker: 4,677 admissible maps, 93,638 cumulative counts, 19 prime powers q=2..37, degree through min(q²−1,100). All comparisons passed. Histogram SHA256 e60c3150b07bd3a87cdb5ac1ed19a210fd202eb64a64c07056c9a0a358b7aae0.
- Source actual arXiv:2508.08621v3 (3 July 2026), p12 question and Section 4 assumption α^n=α. Published DOI 10.1016/j.indag.2026.09.004 (September 2026).
- Prior-art gate: global-period criterion was located in Machina Mathematica, Ideosphere September 3 2026, claims DE5, DE13 and DE16 (September 7 archive collection). It is explicitly credited. Qureshi–Panario's full Chebyshev graph and Lidl–Mullen's ±1 permutation cycles are antecedents. Current 90-day, historical, author/source-title and registry searches and own repository check located no matching joint tail/period census for α outside {0,±1}; exact scope is this census, not the global question or the quotient parametrization.
- Polynomial bit complexity applies to each cumulative count when q,m,n,h,j are supplied. No order computation, factorization, entire histogram, or general nonstationary α complexity assertion.
