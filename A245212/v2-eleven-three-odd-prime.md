# No solutions at dyadic exponent eleven with exactly three odd primes

**Theorem.** If \(p<q<r\) are distinct odd primes and \(b,c,d\ge1\), then \(2048p^bq^cr^d\) does not belong to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted result, with no assumed bound on the odd exponents or the largest odd prime.

Use the local notation of the [three-prime proof](three-odd-prime.md). The normalized target is
\[
 A=12=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d),\qquad
 \alpha=45057/4096,\quad\beta=4095/4096 .
\]
The ordered vertex sign requires \(\alpha L_pL_qL_r>12\), so \(p\in\{3,5,7,11,13,17,19,23,29\}\): the largest value for \(p\ge31\) is \(\alpha L_{31}L_{37}L_{41}=706298513/58982400<12\). Single factors at \((p,b)=(3,1),(5,1),(7,2),(11,12)\) are already too large, with exact \(\alpha h_p(b)\) values \(105133/8192,\ 495627/40960,\ 1216539/100352,\ 2006581894979138247/167115034203639808\). Monotonicity of \(h_p\) thus excludes \(p=3,5\); \(p=7\) requires \(b=1\) and \(p=11\) requires \(1\le b\le11\).

## Startup and split of the exact certificate

For the prescribed first factor let \(\lambda=\alpha h_p(b),\ \nu=\beta S_p(b)\) and \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The uniform penultimate-prime bound requires \((\lambda+\nu/D_0)L_q^2>A\). These rows are covered as follows.

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Number of admitted primes |
|---:|---:|---:|---:|---:|
| 7 | 1 | 4 | 335 | 63 |
| 11 | 1 | 4 | 65 | 13 |
| 11 | 2 | 4 | 113 | 25 |
| 11 | 3 | 4 | 179 | 36 |
| 11 | 4 | 4 | 275 | 53 |
| 11 | 5 | 4 | 431 | 78 |
| 11 | 6 | 4 | 719 | 123 |
| 11 | 7 | 4 | 1,443 | 223 |
| 11 | 8 | 4 | 6,609 | 849 |
| 11 | 9 | 6 | 9,977 | 1,224 |
| 11 | 10 | 11 | 37,197 | 3,935 |
| 11 | 11 | 162 | 18,304,881 | split at 84,652 |

For \(p\ge13\) the criterion \(\alpha L_pL_q^2>A\) bounds the next prime \(q\). When \(\alpha L_pL_q<A\) the original sign also bounds \(r\); when \(\alpha L_pL_q>A\), double \(E\) until \(\alpha h_p(E)h_q(E)>A\), then cover either first exponent below \(E\). Equality \(\alpha L_pL_q=A\) would give the impossible parity equality \(45057pq=49152(p-1)(q-1)\).

There are two deliberate shortcuts in place of direct searches:

* At \((p,q)=(13,127),(13,131),(13,137),(13,139)\), the [four near-resonance proofs](v2-eleven-near.md) exclude \(b\ge90,\ c\ge45\), leaving 532 fixed-prefix rows for the exact checker.
* At \(p=b=11,\ q\ge84{,}652\), the [high-q fringe proof](v2-eleven-high.md) bounds \((c+1)(d+1)\) between 162 and 323. Away from a 129-integer interval per factorization it proves \(r\le q^2/32\); a two-tail freeze with the 11-factor retained then excludes that whole region. The [high checker](verify_v2_eleven_high.js) sieves the short intervals, recovering one candidate \(r\) per fixed \(q,c,d\). Its 20-ms asserted replay covers 25,542 fringe integers, 2,099 prime tuples and 1,066 ordered odd last-prime candidates, none passing the final divisibility.

## Mixed and fixed-support replays

The [combined checker](verify_v2_eleven_three_odd_primes.js) uses the exact same mixed, late and fixed-support methods as the [dyadic exponent five proof](v2-five-three-odd-prime.md), including its reference to the [prefix ceiling and modular filters](v2-two-three-primes.md). It asserts every coverage mode and all reported literal totals.

| Mode | Scope | Mixed exponent pairs | Exact mixed equality tests | Additional late pairs |
|---|---|---:|---:|---:|
| `bulk` | Neither a near pair nor the top \(p=b=11\) row | 6,612,021 | 748 | 191,849 |
| `near` | 532 thin prefixes on the four near pairs | 11,450,995 | 1,134 | 0 |
| `lower` | The top \(p=b=11\) row at \(q<84{,}652\) | 10,466,228 | 0 | 42,109,012 |
| Total | All mixed and late modes | 28,529,244 | 1,882 | 42,300,861 |

The bulk phase also covers 3,637 fully fixed prime supports (87 excluded analytically), 70 exceptional mixed supports, 51,193,532 fixed-support modular screens, and 3,169 fixed-support terminal equality tests. No equality occurs in any phase.

Use Node.js 18 or higher. Run the combined checker once per mode, or split `lower` into the independent argument pairs `13 21000`, `21001 23000`, `23001 45000`, and `45001 84651` following the mode. Run the high checker separately. The optional `--progress` switch does not change the coverage.
