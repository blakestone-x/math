# No solutions at dyadic exponent fifteen with exactly three odd primes

**Theorem.** No integer \(32768p^b q^c r^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). The proof is exact and computer-assisted. The dyadic factor is \(32768=2^{15}\), while \(t=65536\) in its normalization.

With the [usual local notation](three-odd-prime.md), \(A=16,\alpha=983041/65536,\beta=65535/65536\). The normalized target is \(A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d)\). The ordered sign \(\alpha L_pL_qL_r>A\) leaves only \(p\in\{3,5,7,11,13,17,19,23,29,31,37,41\}\), because the next support \((43,47,53)\) gives \(105296470633/6584008704<16\). The individual inequality \(\alpha h_p(b)<16\) excludes \(p=3,5,7\), limits \(p=11\) to \(b\le2\), and \(p=13\) to \(b\le4\). The exact \(\alpha h_p\) values at the first excluded exponents are \(6881287/393216,\ 10813451/655360,\ 14745615/917504,\ 2806582055/174456832,\ 779841510095/48666116096\), respectively, all greater than 16. There is no possibility \(p=A=16\), which is not prime.

## Startup

For a prescribed first factor set \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The required \((\lambda+\nu/D_0)L_q^2>A\) gives:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 11 | 1 | 4 | 175 | 35 |
| 11 | 2 | 8 | 8,481 | 1,054 |
| 13 | 1 | 4 | 109 | 23 |
| 13 | 2 | 4 | 287 | 55 |
| 13 | 3 | 4 | 1,537 | 236 |
| 13 | 4 | 11 | 28,577 | 3,103 |

For \(p\ge17\), \(\alpha L_p<16\) and \(\alpha L_pL_q^2>16\) bounds the next prime \(q\). If \(\alpha L_pL_q<16\), the ordered sign bounds \(r\); if \(\alpha L_pL_q>16\), double \(E\) until \(\alpha h_p(E)h_q(E)>16\), then fix one of the first exponents below \(E\). Exact equality at that mixed limit is impossible by parity after clearing denominators. Two analytic exceptions to the general startup keep the cost bounded:

* For \(p=17,\ q\in\{223,227,229,233,239,241,251\}\), the [retained-tail sign proof](v2-fifteen-near.md) excludes \(b\ge100,\ c\ge70\). It checks the neighboring rational mixed gaps, including the particularly small frozen gap \(1/60397977600\) at \((17,241)\), and leaves 1,176 fixed-prefix rows. The exact thin replay handles rather than rounds away that small gap.
* For \(p=17,\ q=257\), the top mixed limit is below target. The [uniform negative-limit proof](v2-fifteen-q257.md) proves \(b<200\) or \(c<100\), leaving 298 fixed prefixes instead of a scan over the approximately 6,904 prime last bases allowed by the initial sign. The proof bounds all three exponents simultaneously at this support before freezing the lower two tails.

## Exact asserted replay

The [combined checker](verify_v2_fifteen_three_odd_primes.js) implements the established [mixed, late and fixed-support checks](v2-five-three-odd-prime.md), including the earlier [frozen ceiling and exact congruences](v2-two-three-odd-prime.md). Use Node.js 18 or higher, running `core` (default), `near\), and `q257`, optionally with `--progress`.

| Mode | Scope | Mixed exponent pairs | Terminal mixed tests | Terminal fixed tests |
|---|---|---:|---:|---:|
| `core` | 4,506 prescribed \((p,b,q)\) rows and regular completely fixed/doubled-prefix supports | 10,525,969 | 1,250 | 4,026 |
| `near` | 1,176 thin prefixes on the seven positive-limit pairs | 51,277,160 | 1,541 | 0 |
| `q257` | 298 thin prefixes on the negative-limit row | 11,294,087 | 803 | 0 |
| Total | entire three-odd-prime scope | 73,097,216 | 3,594 | 4,026 |

The core also covers 8,447 completely fixed supports (184 excluded analytically), 20 exceptional mixed supports, 121,673,545 fixed-support modular screens, and 234,314 late pairs. The largest recovered internal bound on \(r\) is \(966{,}367{,}641{,}600\) in the near phase, derived from a particular fixed thin prefix, not an input assumption. All 7,620 terminal equality tests fail. The raw exact runs before adding the literal assertions took 57.656s, 174.723s, and 59.243s, respectively.
