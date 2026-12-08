# No solutions at dyadic exponent seventeen with exactly three odd primes

**Theorem.** No integer \(131072p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted finite reduction. The dyadic factor is \(131072=2^{17}\); the normalization uses \(t=2^{18}\).

Use \(A=18,\alpha=4456449/262144,\beta=262143/262144\) in the [usual normalized notation](three-odd-prime.md). The ordered bound \(\alpha L_pL_qL_r>A\) leaves \(p\in\{3,5,7,11,13,17,19,23,29,31,37,41,43,47\}\); at the next support \((53,59,61)\) the product is \(283351425801/15812526080<18\). The one-factor test \(\alpha h_p(e)<18\) excludes \(p=3,5,7\) at \(e=1\), \(p=11,e\ge2\), \(p=13,e\ge3\), and \(p=17,e\ge18\). The exact six first-excluded values are \(10398381/524288,\ 49020939/2621440,\ 66846735/3670016,\ 286698219/15859712,\ 20771508789/1151860736,\ 630508744983998147946332728095/35022255500726996150409101312\), respectively, all greater than 18. There is no resonance \(p=A=18\).

## Startup and analytic reductions

For a prescribed first factor let \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The [penultimate-prime requirement](three-odd-prime.md) \((\lambda+\nu/D_0)L_q^2>A\) gives the following exact start:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 11 | 1 | 4 | 395 | 72 |
| 13 | 1 | 4 | 169 | 33 |
| 13 | 2 | 4 | 8,117 | 1,015 |
| 17 | 1 | 4 | 97 | 18 |
| 17 | 2 | 4 | 159 | 30 |
| 17 | 3 | 4 | 233 | 44 |
| 17 | 4 | 4 | 325 | 59 |
| 17 | 5 | 4 | 441 | 78 |
| 17 | 6 | 4 | 591 | 100 |
| 17 | 7 | 4 | 791 | 131 |
| 17 | 8 | 4 | 1,075 | 173 |
| 17 | 9 | 4 | 1,509 | 232 |
| 17 | 10 | 4 | 2,251 | 328 |
| 17 | 11 | 4 | 3,813 | 522 |
| 17 | 12 | 4 | 9,223 | 1,136 |
| 17 | 13 | 5 | 12,187 | 1,450 |
| 17 | 14 | 6 | 37,859 | 3,996 |
| 17 | 15 | 9 | 53,399 | 5,437 |
| 17 | 16 | 17 | 159,463 | 14,628 |
| 17 | 17 | 278 | 55,768,953 | split at 338,066 |

For \(p\ge19\), \(\alpha L_p<18\), so the condition \(\alpha L_pL_q^2>18\) bounds \(q\). If \(\alpha L_pL_q<18\), the original sign bounds \(r\); otherwise double \(E\) until \(\alpha h_p(E)h_q(E)>18\), and fix either first exponent below \(E\). Equality at that limit is impossible by odd-even parity after clearing denominators. The [heavy near-pair proof](v2-seventeen-near.md) uses a sharper bound at \((19,283),(19,293),(19,307),(19,311),(19,313),(19,317),(23,79),(31,41)\): it excludes \(b\ge110,\ c\ge85\), leaving 1,544 thin prefixes.

The sole top \(p=b=17\) row uses the [high-\(q\) fringe proof](v2-seventeen-high.md) for \(q\ge338{,}066\). It reduces the 55-million-wide raw cap to at most 129 consecutive integers per exponent factorization. For smaller \(q\), the [low-\(q\) proof](v2-seventeen-lower.md) analytically excludes all \(c\ge100\) in the late branch; only \(c\le99\) is considered there, with an exact affine interval in the remaining exponent.

## Exact asserted replay

Run the [combined source](verify_v2_seventeen_three_odd_primes.js) under Node.js 18+ with modes `core`, `near`, and each of `lower 19 84520`, `lower 84521 115000`, `lower 115001 145000`, `lower 145001 220000`, `lower 220001 285000`, `lower 285001 338065`. For the high scope use the [separate high checker](verify_v2_seventeen_high.js) with no arguments. The combined checker can also run each heavy pair as `near p,q` (for example `near 19,317\)) to parallelize its exact run; the no-selector `near` asserts the aggregate counters.

| Mode | Coverage or selected counts | Ordinary mixed pairs | Terminal equality tests |
|---|---|---:|---:|
| `core` | 29,482 prescribed prime/exponent rows, 10,128 fixed supports, 1,526,209 late pairs | 28,178,710 | 2,353 mixed + 4,659 fixed |
| `near` | 1,544 thin prefixes and 37 exceptional supports | 105,816,448 | 2,691 mixed |
| Combined `lower` slices | 29,033 top-row \((b,q)\) supports; 2,059,299 small-\(c\) late columns and 32,544,889 affine interval values | 14,461,956 | 0 |
| Separate high | 1,431 ordered factor patterns, 49,536 fringe integers, 3,663 prime tuples | • | 0 |

There are 148,457,114 ordinary mixed pairs and 9,703 terminal equality tests in all. No equality occurs. The raw core and eight-pair near passes took 199.727s and 446.203s respectively; the high asserted run took 23ms. All coverage comes from derived rational or arithmetic bounds, not from an assumed odd-exponent or largest-prime limit.
