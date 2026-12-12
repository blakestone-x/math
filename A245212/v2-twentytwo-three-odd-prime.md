# No solutions at dyadic exponent twenty-two with exactly three odd primes

**Theorem.** No integer \(4194304p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive exponents \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted proof for \(v_2(n)=22\); it does not extend to higher dyadic exponents or more than three odd prime factors. Combined with the preceding exclusions, \(2^{23}=8388608\) divides every member of the three-distinct-odd-prime class.

* [Nonresonant complement \(p\ne23\)](v2-twentytwo-other.md): exact ordered supports and mixed routines, with six positive near pairs and one negative pair reduced to 618 and 154 thin prefixes respectively.
* [Resonant adaptive proof at \(p=23\)](v2-twentytwo-p23-adaptive.md): the linear bound starts at \(b\le889\). Row and support freezes, the residue-scaled discrepancy, and a new lifted startup test leave \(b\le134\) and 17,300 supports.
* [Exact resonant replay](v2-twentytwo-p23.md): 9,842 positive supports and 7,458 bounded negative supports; exact surrogate weights and inverse ceiling tests, with no late negative branch.
* [Reusable lifted-ceiling theorem](resonant-lifted-ceiling.md): for every resonant prime \(p\ge23\), the normalized lift bounds \(r\) inside the old twice-gap endpoint. For every resonant \(p\ge29\), it also excludes the entire slope-high side and bounds \(q-1\le2H(2^{p-1}p^b)/\sigma(2^{p-1}p^b)\). These are reductions for other resonances, not classifications at those exponents.

## Exact replay

All certificates use Node.js 18+. The dyadic factor is \(4194304=2^{22}\), while the normalization uses \(t=8388608=2^{23}\).

| Scope | Certificate and selectors | Selected counts |
|---|---|---:|
| Nonresonant | [checker](verify_v2_twentytwo_other.js), `lower`, `upper`, `near`, `negative` | 2,637,383 ordinary mixed pairs, 108,176 late pairs, 3,792,341 bounded ceiling runs, 1,695 terminal tests |
| Resonant adaptive | [checker](verify_v2_twentytwo_p23_adaptive.js), no args | 735 first-exponent rows, 22,286 baseline support freezes; 42,738 residue-scaled and 10,350 further lifted exclusions |
| Resonant replay | [checker](verify_v2_twentytwo_p23.js), `1`, `2`, `3`, `4`, `5` | 6,206,613 positive mixed pairs, 13,199,450 bounded ceiling runs, 603 terminal tests |

Across the complete scope, all 2,298 terminal equality tests fail.
