# No solutions at dyadic exponent eighteen with exactly three odd primes

**Theorem.** No integer \(262144p^bq^cr^d\) with \(p<q<r\) distinct odd primes and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted proof. Together with the preceding exponent exclusions, this forces divisibility by \(2^{19}=524288\) for members with exactly three distinct odd prime divisors. It does not exclude higher exponents or make a claim for more odd prime factors.

* [Nonresonant complement \(p\ne19\)](v2-eighteen-other.md): exact ordered support and mixed computations, with a [doubly frozen tail theorem](v2-eighteen-near.md) restricting the five heavy positive-limit supports to 508 thin prefixes.
* [Resonant adaptive reduction \(p=19\)](v2-eighteen-p19-adaptive.md): the linear-log theorem first bounds \(b\le782\). Branch-specific bounds and the fact that each relevant frozen integer is a multiple of 19 reduce the residual support list from 57,191 to 21,922, with \(b\le130\).
* [Exact resonant replay](v2-eighteen-p19.md): an exact affine interval and equal-ceiling run jump, followed by modular screening and the unique inverse candidate \(d\), close all residual supports.

Run the three checkers with Node.js 18+ as indicated below. All modes assert literal scope and replay totals.

| Scope | Source and selectors | Selected counts |
|---|---|---:|
| Nonresonant | [checker](verify_v2_eighteen_other.js): `lower`, `upper`, `near` | 1,374,831 ordinary mixed pairs, 768,722 late pairs, 2,065,492 bounded ceiling runs, 1,349 terminal checks |
| Resonant reduction | [adaptive checker](verify_v2_eighteen_p19_adaptive.js), no args | 628 whole rows and 20,814 individual supports excluded by the baseline; 35,269 more supports removed by the branch-specific refinement |
| Resonant replay | [checker](verify_v2_eighteen_p19.js): `1 30`, `31 60`, `61 90`, `91 115`, `116 175` | 21,922 supports, 7,299,774 ordinary mixed pairs, 16 late pairs, 9,167,328 bounded ceiling runs, 483 terminal checks |

All 1,832 terminal equality tests fail. The adaptive cut also verifies the entire exponent range above the final replay's last slice; no omitted row contributes any surviving support.
