# Verification summary

Independent AI-assisted analytic reviews passed the formal/scalar/colored classification and exceptional z=1 classification. The additional sharp degree-four result was also checked independently.

For the full result, the proofs use coefficient separation at formal weights, bilinear interpolation at nonzero nonunit scalars, pairwise track transitivity, finite noncommutative inverse-pair cancellation, binary subset sums and repeated negative bricks. The sharper test uses the exact pair coefficient table in all characteristics, and a three-label parity identity plus four-label betweenness argument in characteristic two. The sharp lower example works over every field.

Executable checks included:

- `checker-invariant-order.js`: new independent direct replay of the comparison-invariant counts, n=3,r=2 (720 orders, 12 invariant), n=4,r=2 (40,320 orders, 12 invariant), n=3,r=3 (362,880 orders, 108 invariant); also n=3,4 exceptional z=1 crossing counts (240 and 5,376 noncrossing, four preserving crossing orders each). This replay confirms the earlier recorded counts rather than adding them as disjoint tests.
- `checker-signed-word.js`: independent signed-brick exact coefficient enumeration, 61,968 coefficient slots through degree eight, 720 signed orders on three labels, pair signatures in characteristics 0,2,3,5 and 18 triple parity tests.
- `checker-degree-four.js`: second independent direct enumeration, all 24 two-label orders ×4 coefficients =96 entries, plus 36 triple configurations including both uniform signs. All table and parity checks passed.

The older independent author and second-review calculations separately reproduced the invariant counts and 244 and 5,380 preserving finite z=1 orders including the four crossing orders. Their standalone original scripts were not retained; the executable replay reproduces the order-count diagnostics.

Primary source verified as the sole v1, 28 December 2026. The recent-90-day and older prior searches, exact source and semantic canonical repository queries, and available problem registries found no matching full scoped classification. The source's two orders and the classical ordered-alphabet transformation/superization mechanisms are explicitly credited, and priority is provisional. No external peer review or formal verification claimed.
The sharp degree-four test also passed a second independent analytic review, including an independently replayed signed coefficient table, characteristic-two betweenness argument and the infinite mixed-sign sharpness example.

PDF SHA-256: 503f7b597142e09b25137dbd5207bd6c3a8278dec79f6b6cfafc3da6fb7e844f
TeX SHA-256: f7bd044ad16565e966b44559b7cb720726bd5802a6fcab08e13811577f2d1f44
