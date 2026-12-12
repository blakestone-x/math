# No solutions at dyadic exponent thirteen with exactly three odd primes

**Theorem.** No integer \(8192p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted result. The dyadic factor here is \(8192=2^{13}\), whereas the normalization parameter is \(t=2^{14}=16384\).

In the [usual normalized notation](three-odd-prime.md), \(A=14,\alpha=212993/16384,\beta=16383/16384\); the identity is \(A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d)\). The ordered vertex test requires \(\alpha L_pL_qL_r>14\), which bounds \(p\) to \(\{3,5,7,11,13,17,19,23,29,31,37\}\): at the next support \((41,43,47)\) the upper value is \(17648812973/1266155520<14\). From \(\alpha h_p(b)<14\) and monotonicity, \(p=3,5\) are impossible, \(p=7\) needs \(b=1\), \(p=11\) needs \(b\le3\), and \(p=13\) needs \(b\le13\). The exact \(\alpha h_p(b)\) values at the first excluded exponents are \(1490951/98304,\ 2342923/163840,\ 5750811/401408,\ 305606229/21807104,\ 564670256662121422637/40318734189560719360\), respectively, all greater than 14.

## Exact starts outside the top \(p=b=13\) row

Apply the [penultimate-prime test](three-odd-prime.md), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\), \((\lambda+\nu/D_0)L_q^2>A\), with \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\). This gives the following exact start for the prescribed first exponents.

| \(p\) | \(b\) | \(D_0\) | Largest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 7 | 1 | 9 | 3,555 | 493 |
| 11 | 1 | 4 | 101 | 21 |
| 11 | 2 | 4 | 329 | 61 |
| 11 | 3 | 5 | 11,581 | 1,388 |
| 13 | 1 | 4 | 75 | 15 |
| 13 | 2 | 4 | 127 | 25 |
| 13 | 3 | 4 | 195 | 38 |
| 13 | 4 | 4 | 287 | 55 |
| 13 | 5 | 4 | 415 | 74 |
| 13 | 6 | 4 | 613 | 106 |
| 13 | 7 | 4 | 949 | 155 |
| 13 | 8 | 4 | 1,655 | 253 |
| 13 | 9 | 4 | 4,067 | 554 |
| 13 | 10 | 5 | 7,783 | 979 |
| 13 | 11 | 7 | 18,593 | 2,122 |
| 13 | 12 | 13 | 59,715 | 6,030 |
| 13 | 13 | 180 | 64,225,279 | separate split at 130,139 |

For \(p\ge17,\ \alpha L_p<14\), so \(\alpha L_pL_q^2>14\) bounds \(q\). For \(\alpha L_pL_q<14\), the original sign also bounds \(r\); for \(\alpha L_pL_q>14\), double \(E\) until \(\alpha h_p(E)h_q(E)>14\), then fix one of the first two exponents below \(E\). Equality at that limit is impossible by parity after clearing denominators. At \((p,q)=(17,71),(17,73)\) use instead the [analytic near-resonance cut](v2-thirteen-near.md) \(b<80\) or \(c<60\), leaving 276 thin-prefix rows. All these exact scopes use the [mixed, late and fixed-support procedure](v2-five-three-odd-prime.md) and the earlier [ceiling and modular screens](v2-two-three-odd-prime.md).

## Top row split and exact replay

At \(p=b=13\), the [high-\(q\) fringe proof](v2-thirteen-high.md) covers \(q\ge130{,}139\) in 25 ms, with no wide prime scan: the interval contains at most 129 integers per exponent factorization. The [low-\(q\) affine late-ray proof](v2-thirteen-lower.md) covers \(17\le q<130{,}139\). It clips the possible \(C=c+1\) at each prescribed \(D=d+1\) using integer affine conditions on \(g_0,N_0-Rg_0\), and uses the frozen exact ceiling plus two congruences without constructing a large power unless a modular survivor requires it.

The [combined exact checker](verify_v2_thirteen_three_odd_primes.js) asserts each of these replay scopes; use Node.js 18 or higher.

| Mode | Scope and selected exact counters |
|---|---|
| `core` | 12,369 prescribed \((p,b,q)\) rows, 1,121 fixed supports (28 analytic), 6 exceptional mixed supports, 8,676,090 fixed modular screens, 419 terminal fixed tests, 2,526,244 ordinary mixed pairs with 452 terminal tests, 438,458 late pairs |
| `near` | 276 thin prefixes plus 3 exceptional supports, 6,807,151 ordinary mixed pairs with 448 terminal tests |
| `lower` | 12,166 top-row prime supports: 19,038,479 ordinary mixed attempts (including the small-\(c\) late tests), then 25,377,246 large-\(c\) affine-interval trials with 380 passing the first congruence and none passing the second |
| [Separate high checker](verify_v2_thirteen_high.js) | 849 ordered factorizations, 29,412 fringe integers, 2,339 prime tuples, no terminal divisibility successes |

Run `core`, `near`, and the disjoint lower selectors `lower 17 32535`, `lower 32536 36000`, `lower 36001 65000`, `lower 65001 100000`, `lower 100001 130138`. Run the high checker without arguments. The exact local runtimes for the seven asserted combined-source modes were 23.830, 31.153, 7.270, 15.337, 27.002, 37.123, and 24.537 seconds, respectively (parallel replay); progress output is optional. The entire proof covers 28,371,874 ordinary mixed pairs and 1,319 terminal equality tests, all negative.
