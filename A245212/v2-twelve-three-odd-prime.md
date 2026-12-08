# No solutions at dyadic exponent twelve with exactly three odd primes

**Theorem.** If \(p<q<r\) are distinct odd primes and \(b,c,d\ge1\), then \(4096p^bq^cr^d\) does not belong to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted finite reduction, without any input cutoff on the odd exponents or largest prime.

The [nonresonant complement](v2-twelve-other.md) covers every smallest prime \(p\ne13\) using the ordered vertex sign, mixed bounds and exact replay. At the resonant smallest prime \(p=13\), the [adaptive reduction](v2-twelve-p13-adaptive.md) first proves \(b\le614\) from the linear-log bound, excludes 459 of the 614 first-exponent rows by uniform freezes, then excludes another 16,499 \((b,q)\) supports. Only 39,755 supports remain with \(b\le157\).

The [resonant exact support proof](v2-twelve-p13.md) covers these remaining supports. Its negative-gap bounded branch is accelerated by determining the exact admissible interval of last exponents from two affine inequalities before recovering the last prime via the integer ceiling. For a fixed lower exponent, this avoids redoing the lower cofactor on every last exponent. The positive-gap and late branches use the existing mixed proof.

## Exact replay

Run the [nonresonant checker](verify_v2_twelve_three_odd_other.js) and [adaptive checker](verify_v2_twelve_p13_adaptive.js) with no arguments. Run [the exact resonant support checker](verify_v2_twelve_p13.js) with the slice arguments below. Node.js 18 or higher is sufficient. The `158 169` slice is a redundant support-free check of the last row left by the adaptive row cut.

| Resonant slice | Remaining supports | Bounded rectangular pairs | After affine interval | Bounded exact equality tests | Ordinary mixed pairs | Late pairs |
|---|---:|---:|---:|---:|---:|---:|
| `1 40` | 4,599 | 2,125,586 | 1,154,337 | 1,145 | 404,431 | 21 |
| `41 80` | 11,801 | 15,818,441 | 9,025,159 | 3,868 | 1,293,510 | 129 |
| `81 120` | 17,243 | 49,894,214 | 28,935,591 | 7,679 | 2,999,179 | 324 |
| `121 157` | 6,112 | 38,268,244 | 21,291,021 | 4,553 | 3,929,908 | 206 |
| `158 169` | 0 | 0 | 0 | 0 | 0 | 0 |
| Total | 39,755 | 106,106,485 | 60,406,108 | 17,245 | 8,627,028 | 680 |

The nonresonant phase additionally covers 1,309 fully fixed supports (28 analytic), 18 exceptional mixed supports, 1,680,276 ordinary mixed pairs and 75,673 late pairs. Its 503 fixed-support and 95 mixed terminal equality tests all fail. Across both parts 17,843 terminal exact equality tests yield zero solutions.
