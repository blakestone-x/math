# No solutions at dyadic exponent eight with exactly three odd primes

**Theorem.** No \(256p^bq^cr^d\), where \(p<q<r\) are distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212). The proof is an exact computer-assisted finite reduction and replay.

Take \(A=9,\alpha=4097/512,\beta=511/512\), and let \(h_v,S_v,L_v\) have the definitions of the [three-prime proof](three-odd-prime.md). The normalized equation is \(A=\alpha\prod h_v+\beta\prod S_v\). The ordered vertex sign argument requires \(\alpha L_pL_qL_r>A\). For \(p\ge23\), the upper bound \(\alpha L_{23}L_{29}L_{31}<9\), so only \(3,5,7,11,13,17,19\) need consideration.

The first \(h_p\)-factor already excludes \(p=3\) at exponent 1, \(p=5\) at exponent 2, and \(p=7\) at exponent 4, by exact inequalities \(\alpha h_p(e)>A\) and monotonicity. For the remaining four \((p,b)\) rows, use the uniform penultimate-prime test with \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The requirement \((\lambda+\nu/D_0)L_q^2>A\) gives:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime candidates |
|---:|---:|---:|---:|---:|
| 5 | 1 | 4 | 373 | 71 |
| 7 | 1 | 4 | 61 | 14 |
| 7 | 2 | 4 | 211 | 43 |
| 7 | 3 | 6 | 3,817 | 525 |

For \(p=11,13,17,19\), one has \(\alpha L_p<A\), so the necessary \(\alpha L_pL_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), also bound \(r\) by the ordered sign test, leaving a fixed support. If \(\alpha L_pL_q>A\), double \(E\) until \(\alpha h_p(E)h_q(E)>A\) and cover either orientation with one smaller exponent below \(E\). Full dyadic parity excludes equality at the two-prime limit.

Use the [exact procedure at dyadic exponent five](v2-five-three-odd-prime.md) unchanged on these finite starting branches. It provides the uniform two-exponent cutoff and prime-ray recovery, including separate checking of the exceptional \(r\mid2U(m)\), the mixed late-ray branch, the prefix-frozen ceiling with exact remainder bounds, necessary prime-modulus tests, and the analytic fixed-support minimum-exponent cutoff. All mixed nonresonance invocations satisfy \(A\le2\min(u,v)\) because \(p=3\) was excluded first. No candidate reaches equality, including any composites deliberately retained in the final exact sieve.

## Replay

The [checker](verify_v2_eight_three_odd_primes.js) asserts the following full-domain counters.

| Stage | Count |
|---|---:|
| Fixed \((p,b,q)\) rows from the first table | 653 |
| Fully fixed prime supports, 17 excluded analytically | 570 |
| Exceptional fixed supports from \(r\mid2U(m)\) | 56 |
| Fixed-support recursive nodes | 38,807 |
| Fixed-support modular pair-ray screens | 5,767,473 |
| Fixed-support exact ray recoveries / equality tests | 5,578 / 384 |
| Uniform mixed exponent pairs | 5,043,236 |
| Frozen ceiling screens / exact last-base recoveries in those loops | 1,688,567 / 3,345,760 |
| Exact mixed equality tests | 784 |
| Additional mixed late pairs / exact recoveries | 8,190 / 6,576 |
| Equalities | 0 |

The complete exact replay took 22.065 seconds before adding expected-counter assertions. No upper bound on an odd exponent or on either larger odd prime is an input assumption.
