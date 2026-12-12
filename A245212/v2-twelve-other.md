# Dyadic exponent twelve: exact nonresonant complement

**Theorem.** If \(p<q<r\) are distinct odd primes, \(p\ne13\), and \(b,c,d\ge1\), then \(4096p^bq^cr^d\) does not belong to [OEIS A245212](https://oeis.org/A245212). This exact computer-assisted statement is deliberately scoped to \(p\ne13\); the resonant branch is separate.

In the [usual normalized notation](three-odd-prime.md), \(A=13,\ \alpha=98305/8192,\ \beta=8191/8192\). The ordered sign requires \(\alpha L_pL_qL_r>13\), and at \((37,41,43)\) the upper value is \(1282506691/99090432<13\). Hence \(p\in\{3,5,7,11,13,17,19,23,29,31\}\). As \(h_p\) increases with its positive exponent, the single-factor lower bound \(\alpha h_p(b)<13\) excludes \(p=3,5\) (at \(b=1\)), \(p=7,b\ge2\), and \(p=11,b\ge6\). The four exact values at those first excluded exponents are \(688135/49152,\ 216271/16384,\ 2654235/200704,\ 330455894785/25397098496\), respectively.

For the six prescribed \((p,b)\), let \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The necessary \((\lambda+\nu/D_0)L_q^2>A\) bounds \(q\):

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 7 | 1 | 5 | 913 | 152 |
| 11 | 1 | 4 | 81 | 17 |
| 11 | 2 | 4 | 175 | 35 |
| 11 | 3 | 4 | 423 | 77 |
| 11 | 4 | 4 | 2,929 | 418 |
| 11 | 5 | 10 | 16,917 | 1,945 |

For \(p\ge17,\ \alpha L_p<13\), so \(\alpha L_pL_q^2>13\) bounds \(q\). When \(\alpha L_pL_q<13\) the ordered sign also bounds \(r\); when \(>13\), double \(E\) until \(\alpha h_p(E)h_q(E)>13\), and then fix one of the first two exponents below \(E\). Equality at the mixed limit is impossible by parity: \(98305pq=106496(p-1)(q-1)\) has an odd left side and an even right side.

Apply the previously established [mixed, late and fixed-support exact procedures](v2-five-three-odd-prime.md) and its [frozen ceiling and two modular screens](v2-two-three-odd-prime.md). The [Node.js checker](verify_v2_twelve_three_odd_other.js) asserts these complete replay totals:

| Stage | Count |
|---|---:|
| Prescribed \((p,b,q)\) rows | 2,644 |
| Fully fixed prime supports, including 28 analytic exclusions | 1,309 |
| Exceptional mixed supports tested separately | 18 |
| Fixed-support recursive nodes | 74,661 |
| Fixed-support modular pair-ray screens | 8,716,270 |
| Fixed-support exact ray recoveries / equality tests | 6,312 / 503 |
| Uniform mixed exponent pairs / final exact tests | 1,680,276 / 95 |
| Late mixed pairs / exact recoveries | 75,673 / 57,498 |
| Exact equalities | 0 |

There is no input cutoff on an odd exponent or last prime. The resonant case \(p=13\) is not part of this replay.
