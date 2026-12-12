# No solutions at dyadic exponent nine with exactly three odd primes

**Theorem.** If \(p<q<r\) are distinct odd primes and \(b,c,d\ge1\), then \(512p^bq^cr^d\) does not belong to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted proof. Neither a third-prime bound nor an odd-exponent cutoff is an input assumption.

Use \(A=10,\ t=1024,\ \alpha=9217/1024,\ \beta=1023/1024\) and the definitions of \(h_v,S_v,L_v\) in the [three-prime proof](three-odd-prime.md); the identity is
\[
  A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d).
\]
The ordered vertex sign test requires \(\alpha L_pL_qL_r>A\). For \(p\ge29\) the maximal value is at \(29,31,37\), where it is \(306585071/30965760<10\). Thus only \(p\in\{3,5,7,11,13,17,19,23\}\) need be considered.

## Exact startup domain

For \(p=3,5,7\), the one-factor lower bound gives \(\alpha h_p(b)<10\). At \((p,b)=(3,1),(5,2),(7,3)\), these values are \(64519/6144,\ 396331/38400,\ 7069439/702464\), all greater than 10. Monotonicity of \(h_p\) therefore leaves exactly three first-prime/exponent rows. Define
\[
\lambda=\alpha h_p(b),\quad \nu=\beta S_p(b),\quad
D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1).
\]
The necessary penultimate-prime test is \((\lambda+\nu/D_0)L_q^2>A\). Indeed the comparison with the two-large-prime limit first requires \((c+1)(d+1)>\nu/(A-\lambda)\), because \(h_q,h_r>1\) and in the normalized identity the positive \(h\)-factor increases by more than the sigma product loses, compared with taking \(q,r\to\infty\) at fixed exponents. More explicitly, \(h_v(e)\ge1+\frac{1}{2v}\), \(1-v^{-e-1}\ge1-v^{-2}\), and \(L_v(1-v^{-e-1})\ge1\), so both terms strictly exceed their respective limits. The upper bound then follows from \(h_v<L_v,\ S_v<L_v/(e+1)\) and \(r>q\). Exact enumeration gives:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd \(q\) | Number of admissible primes |
|---:|---:|---:|---:|---:|
| 5 | 1 | 7 | 1,503 | 236 |
| 7 | 1 | 4 | 93 | 20 |
| 7 | 2 | 5 | 6,489 | 837 |

For all remaining \(p\), \(\alpha L_p<A\) and the necessary \(\alpha L_pL_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), the original sign test also bounds \(r\), giving fully fixed supports. If \(\alpha L_pL_q>A\), then apart from the two pairs below, double \(E\) until \(\alpha h_p(E)h_q(E)>A\) and fix either \(p\) or \(q\) with its exponent below \(E\). Equality at \(\alpha L_pL_q=A\) is impossible by dyadic parity: clearing denominators gives \(9217pq=10240(p-1)(q-1)\), an odd-even contradiction.

The two distinctive near resonances are \((p,q)=(11,97),(11,101)\), where \(\alpha L_pL_q-A=4139/983040,\ 87/1024000\), respectively. The companion [two-tail lemma](v2-nine-heavy.md) excludes \(b\ge100,\ c\ge55\) for both pairs, without any prime sieve in that portion. Cover the complement by fixing \(b=1,\ldots,99\) at \(p=11\) or \(c=1,\ldots,54\) at \(q=97,101\). Some overlap is harmless. This makes precisely 306 near-resonant prefix rows. The two-tail lemma is the only mathematical change to the mixed-search infrastructure from the previous dyadic exponent certificates.

## Exact arithmetic

After the finite startup, apply the mixed, late and fixed-support branches of the [dyadic exponent five proof](v2-five-three-odd-prime.md). These give finite lower-exponent loops, then either an exact prime-ray exponent or the unique last-prime ceiling for a prescribed exponent. Verify any exceptional \(r\mid2U\) separately at fixed support. Use the [dyadic exponent two proof](v2-two-three-primes.md) for the frozen-ceiling error and both modular screens before constructing a large power. Every final equality is evaluated with exact integers. In the heavy proof, possible \(r\mid2U\) were handled analytically before invoking the logarithmic bound; they are not omitted in that portion either.

The [checker](verify_v2_nine_three_odd_primes.js) asserts the following literal counters:

| Stage | Count |
|---|---:|
| First-prime/exponent rows with a prescribed next prime | 1,093 |
| Near-resonant fixed-prefix rows from the two-tail lemma | 306 |
| Fully fixed supports, of which 57 excluded analytically | 2,896 |
| Exceptional mixed fixed supports | 26 |
| Fixed-support recursive nodes | 217,736 |
| Fixed-support modular pair-ray screens | 37,919,415 |
| Fixed-support exact ray recoveries / equality tests | 16,148 / 1,808 |
| Mixed exponent pairs, near / remaining | 8,129,640 / 4,584,563 |
| Mixed exponent pairs passing to exact equality, near / remaining | 995 / 1,044 |
| Late mixed pairs / exact recoveries | 12,972 / 10,320 |
| Exact equalities | 0 |

Run under Node.js 18 or higher. The default mode covers the complete theorem; the same checker can be executed separately as `--phase=near` and `--phase=other` for the disjoint support sets. The combined exact replay took 100.492 seconds before the expected-counter assertions were added. The observed mixed \(R\) maximum was 480,312, a derived internal bound, not a restriction on the possible last prime.
