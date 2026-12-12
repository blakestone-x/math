# No solutions at dyadic exponent ten with exactly three odd primes

**Theorem.** No integer \(1024p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to OEIS A245212. The proof is an exact computer-assisted finite reduction.

A number in [OEIS A245212](https://oeis.org/A245212) satisfies \(H(n)+\sigma(n)=2U(n)\), with \(H(n)=\sum_{d\mid n}d\,\tau(d)\), \(U(n)=n\tau(n)\). At \(n=1024p^bq^cr^d\), \(p<q<r\) odd primes and \(b,c,d\ge1\), the normalized identity is
\[
 11=(20481/2048)h_p(b)h_q(c)h_r(d)+(2047/2048)S_p(b)S_q(c)S_r(d).
\]
We use the local notation of the [three-prime proof](three-odd-prime.md). All the exact replays below are integer-only and do not assume a largest prime cutoff or upper odd exponent.

## Startup and the nonresonant complement

The ordered vertex bound requires \((20481/2048)L_pL_qL_r>11\). The first possible support at \(p=31\) gives \(321053329/29491200<11\), hence the only possible first primes are \(3,5,7,11,13,17,19,23,29\). The single-factor lower values \((20481/2048)h_p(e)\) at \((p,e)=(3,1),(5,1),(7,2)\) are \(47789/4096,\ 225291/20480,\ 552987/50176\), respectively, all greater than 11. Thus \(p=3,5\) are excluded, and \(p=7\) requires \(b=1\). The penultimate-prime bound gives \(D_0=4,\ q\le153\), with 32 possible primes \(q\).

For \(p\ge13\), \(\alpha L_p<11\), so the penultimate prime is bounded by \(\alpha L_pL_q^2>11\). If \(\alpha L_pL_q<11\), the original sign test bounds \(r\) too. If \(\alpha L_pL_q>11\), double \(E\) until \(\alpha h_p(E)h_q(E)>11\), and fix either \(p\) or \(q\) with its exponent below \(E\). There is no exact equality \(\alpha L_pL_q=11\), because \(20481pq=22528(p-1)(q-1)\) is an odd-even contradiction. The one exception to using a doubled prefix bound is \((17,29)\), where the [heavy near-resonance lemma](v2-ten-17-29-heavy.md) eliminates \(b\ge62,\ c\ge48\). Its complement has 108 thin prefixes \(b<62\) or \(c<48\).

Use the established [mixed, late and fixed-support methods](v2-five-three-odd-prime.md), with the same [prefix ceiling and exact modular tests](v2-two-three-primes.md). The asserted [nonresonant complement checker](verify_v2_ten_three_odd_other.js) covers \(p\ne11\) in 31.206 seconds. It replays 32 first-exponent rows with prescribed \(q\), 108 near-resonance thin prefixes, 1,392 fixed supports (31 analytic), 46 exceptional mixed fixed supports, 15,926,597 fixed-support modular screens, 617 fixed-support equality tests, 4,415,665 mixed exponent pairs with 449 final tests, and 124 additional late pairs. No equality occurs.

## Resonant first prime \(p=11\)

* The new [general resonant proof](resonant-linear-bound.md) gives \(p^b<2^{175p}\) for every odd prime \(p=a+1\ge5\); a [sharper direct specialization](v2-ten-p11-heavy.md) excludes \(b\ge385\) at \(p=11\).
* The [adaptive row proof](v2-ten-p11-adaptive.md) and [checker](verify_v2_ten_p11_adaptive.js) exclude another 225 first-exponent rows in 0.505 seconds. The only rows left by the two estimates are \(b=1,\ldots,154\), \(156\), and \(158,\ldots,161\).
* The [small-\(b\) checker](verify_v2_ten_p11_low.js) covers \(1\le b\le100\), using \(D_0=4\) from the [resonance lemma](resonant-p-a.md). The exact replay covers 21,873 fixed \(q\)-rows, 32,902,131 mixed exponent pairs with 17 terminal equality tests, and 979 late pairs; no equality occurs. The run before adding assertions took 391.777 seconds.
* The [middle checker](verify_v2_ten_p11_middle.js) applies the same adaptive proof with \(q_{\min}=q_{\max}=q\) for each admissible \(q\) on a \(101\le b\le161\) row. In the adaptive proof's positive-gap formula this makes \(q\) the only endpoint; in the uniform logarithmic bound and mutual exponent caps it also allows base \(q\) in place of 13. The same tables give the bit thresholds for the frozen identity. For support rows not excluded this way, the usual mixed branch gives exact recovery and tests. The five independent argument pairs for this checker are `101 110`, `111 120`, `121 130`, `131 140`, `141 161`; the default is `101 161`. Rows \(155,157\) are already excluded by the adaptive row proof and are skipped. The exact support totals for these five pieces are:

| \(b\) range | Supports excluded by adaptive freeze | Remaining supports tested by mixed procedure |
|---|---:|---:|
| 101–110 | 94 | 4,217 |
| 111–120 | 926 | 3,748 |
| 121–130 | 1,782 | 3,290 |
| 131–140 | 2,429 | 3,034 |
| 141–161 | 11,418 | 51 |
| Total | 16,649 | 14,340 |

All five middle runs returned zero equalities, with the following asserted mixed and late counts.

| Range | Mixed exponent pairs | Final mixed equality tests | Additional late pairs | Exact run seconds |
|---|---:|---:|---:|---:|
| 101–110 | 12,042,638 | 1 | 321 | 82.926 |
| 111–120 | 14,802,497 | 0 | 368 | 197.353 |
| 121–130 | 18,440,854 | 1 | 466 | 377.374 |
| 131–140 | 20,153,242 | 0 | 500 | 346.447 |
| 141–161 | 3,297,283 | 0 | 0 | 30.845 |
| Total | 68,736,514 | 2 | 1,655 | |

Taken together, the three exact searches cover 106,054,310 mixed exponent pairs, 617 fixed-support final tests, and 468 mixed final equality tests. None is a solution.

Use Node.js 18 or higher; the larger scripts accept `--progress`. A suggested independent replay is to run the five middle slices separately and the low and nonresonant checkers separately. The mathematical cutoffs are derived, not inputs.
