# No solutions at dyadic exponent sixteen with exactly three odd primes

**Theorem.** No integer \(65536p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted proof. The dyadic factor is \(65536=2^{16}\), with \(t=2^{17}\) in the scaled identity.

We separate the resonant first prime \(p=A=17\) from the rest. The [nonresonant complement](v2-sixteen-other.md) uses the ordered vertex start and the established exact mixed procedures. The [retained-tail sign proof](v2-sixteen-near.md) cuts five nonresonant near pairs down to 790 thin prefixes, rather than applying the much wider doubled-exponent loop there. Its analytic proof and the exact checker are independently replayable without the resonant calculation.

At \(p=17\), the [adaptive resonant proof](v2-sixteen-p17-adaptive.md) uses the linear-log bound \(b\le727\), excludes 574 first-exponent rows all at once, and excludes 17,735 further \((b,q)\) supports. The only possible remaining exponent factors have \(b\le160\), and 51,851 supports reach the [exact ceiling-run proof and checker](v2-sixteen-p17.md). In the bounded branch, this proof groups the entire inclusive set of exponents with the same last-prime ceiling, then recovers the unique possible exponent in that run from an inverse ratio. It also retains and checks the algebraic zero-denominator case, instead of assuming it away.

## Asserted exact scopes

All checkers need Node.js 18 or higher.

| Scope | Checker and selectors | Selected counts |
|---|---|---:|
| Nonresonant core | [other checker](verify_v2_sixteen_other.js), `core` | 3,748 fixed supports, 4,459,659 mixed pairs, 196,415 late pairs, 1,509 fixed + 171 mixed terminal equality tests |
| Nonresonant near | same, `near` | 790 prefixes, 21,979,215 mixed pairs, 321 mixed terminal equality tests |
| Resonant adaptive | [adaptive checker](verify_v2_sixteen_p17_adaptive.js), no arguments | 574 whole rows and 17,735 further supports excluded |
| Resonant exact | [resonant checker](verify_v2_sixteen_p17.js), `1 40`, `41 80`, `81 120`, `121 160`, `161 165` | 51,851 support replays; 89,516,139 admissible bounded \(D\)'s compressed to 84,090,617 ceilings, then 23,360 divisibility survivors and 1,897 terminal inverse tests; also 16,232,219 ordinary mixed pairs and 69 late pairs |

The last resonant slice is a redundant control proving no support survives at the final row-wise residual exponent \(165\). The adaptive assertion covers every first exponent through the original analytic cutoff. Across all scopes there are 42,671,093 ordinary mixed exponent pairs and 3,898 terminal equality tests, all negative. The optional `--progress` switch changes no coverage.
