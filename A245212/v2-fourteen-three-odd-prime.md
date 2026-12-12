# No solutions at dyadic exponent fourteen with exactly three odd primes

**Theorem.** No integer \(16384p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted finite reduction, with no input upper limit on an odd exponent or the last prime.

In the [normalized notation](three-odd-prime.md), \(A=15,\alpha=458753/32768,\beta=32767/32768\), and the target equation is \(A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d)\). The ordered sign bound requires \(\alpha L_pL_qL_r>15\). At \((43,47,53)\) its value is \(49138410089/3292004352<15\), so the possible first prime is in \(\{3,5,7,11,13,17,19,23,29,31,37,41\}\). The individual lower bound \(\alpha h_p(b)<15\) excludes \(p=3,5,7\), limits \(p=11\) to \(b\le2\), and limits \(p=13\) to \(b\le6\). For these five comparisons at their first excluded exponents, the exact values are \(3211271/196608,\ 5046283/327680,\ 6881295/458752,\ 1309739815/87228416,\ 61720133625513/4112286810112\), respectively, each greater than 15. No prime \(p=A\) can occur since \(A=15\).

## Exact startup and the three analytic cuts

For the prescribed first factor define \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The required \((\lambda+\nu/D_0)L_q^2>A\) gives:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 11 | 1 | 4 | 131 | 27 |
| 11 | 2 | 4 | 1,405 | 217 |
| 13 | 1 | 4 | 91 | 18 |
| 13 | 2 | 4 | 181 | 36 |
| 13 | 3 | 4 | 367 | 67 |
| 13 | 4 | 4 | 939 | 153 |
| 13 | 5 | 5 | 3,825 | 525 |
| 13 | 6 | 12 | 31,255 | 3,363 |

For \(p\ge17,\ \alpha L_p<15\), so \(\alpha L_pL_q^2>15\) bounds the next prime. When \(\alpha L_pL_q<15\), the original ordered sign also bounds \(r\). When \(\alpha L_pL_q>15\), double \(E\) until \(\alpha h_p(E)h_q(E)>15\), then fix either of the first two exponents below \(E\). Exact equality at this mixed limit is impossible by parity after clearing denominators.

For the three near pairs \( (17,113), (19,67), (23,41)\), the [analytic heavy-range proof](v2-fourteen-near.md) replaces this doubled-exponent bound: it proves \(b<80\) or \(c<55\). This leaves 399 thin prefixes and avoids the broad naive doubled cutoffs \(256,1024,512\). The key heavy-range argument is that if the last factor is retained, both omitted lower inverse-tail coefficients are positive, so the truncated integer cannot be zero even without a parity condition on the retained factor.

## Exact replay

The [checker](verify_v2_fourteen_three_odd_primes.js) uses the established [mixed/late/fixed-support procedures](v2-five-three-odd-prime.md), including the earlier [exact branch ceilings and modular filters](v2-two-three-odd-prime.md). Each phase asserts its full coverage and result. Use Node.js 18 or higher, run `core` (the default) and `near`, with optional `--progress`.

| Phase | Scope | Ordinary mixed pairs | Terminal mixed tests | Terminal fixed tests |
|---|---|---:|---:|---:|
| `core` | 4,406 prescribed prime/exponent rows and all completely fixed or doubled-prefix supports outside the three near pairs | 8,856,505 | 305 | 974 |
| `near` | 399 thin prefixes on the three near pairs | 4,480,894 | 232 | 2 |
| Total | all scopes | 13,337,399 | 537 | 976 |

The core includes 2,330 fully fixed prime supports (62 analytic exclusions), 12 exceptional mixed supports, 23,046,465 fixed-support modular screens and 179,122 late mixed pairs. The near phase has 15 further exceptional supports. The two exact runs preceding literal counter assertions took 32.973 and 10.251 seconds, respectively. In total, all 1,513 terminal equality tests fail.
