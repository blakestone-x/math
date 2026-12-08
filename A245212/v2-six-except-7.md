# Dyadic exponent six: reduction to smallest odd prime 7

**Theorem.** If \(64p^bq^cr^d\) belongs to [OEIS A245212](https://oeis.org/A245212) with \(p<q<r\) distinct odd primes and positive \(b,c,d\), then \(p=7\). This computer-assisted certificate does not exclude \(p=7\).

Here \(A=7,\alpha=769/128,\beta=127/128\). The sign test in the [three-prime proof](three-odd-prime.md) requires \(\alpha L_pL_qL_r>A\). If \(p\ge19\), then this product is at most \(\alpha L_{19}L_{23}L_{29}<7\); hence \(p\in\{3,5,7,11,13,17\}\). For \(p=3\) the first local factor alone excludes all positive exponents, since \(\alpha h_3(1)>7\). For \(p=5\), \(\alpha h_5(3)>7\), so \(b=1,2\). The uniform penultimate-prime bound with \(\lambda=\alpha h_5(b)\), \(\nu=\beta S_5(b)\) and \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)=4\) requires \((\lambda+\nu/D_0)L_q^2>A\). The respective odd-integer caps are 57 and 1,643, giving 13 and 256 primes \(q>5\).

For \(p=11,13,17\), the inequality \(\alpha L_pL_q^2>A\) bounds \(q\). When \(\alpha L_pL_q<A\), the sign test also bounds \(r\) and leaves a fixed support. When \(\alpha L_pL_q>A\), the \(\alpha h_p(E)h_q(E)>A\) doubling threshold forces one smaller-prime exponent below \(E\). Handle both orientations and the finite fixed supports by the same exact methods as the [dyadic-exponent-five proof](v2-five-three-odd-prime.md): the uniform last-two exponent bounds, mixed-gap branch, prime-power modular and frozen ceiling screens, analytic fixed-support cutoff, and exact equality checks. The hypotheses match, including the mixed nonresonance \(A\le2\min(u,v)\) whenever its test is used.

The [checker](verify_v2_six_except_7.js) asserts these exact counters.

| Stage | Count |
|---|---:|
| \(p=5\) fixed \((b,q)\) rows | 269 |
| Fully fixed supports, of which two excluded analytically | 96 |
| Exceptional fixed-support checks from \(r\mid2U_0\) | 32 |
| Fixed-support recursive nodes | 5,817 |
| Fixed-support modular pair-ray screens | 576,883 |
| Fixed-support exact ray recoveries / equality tests | 1,394 / 45 |
| Uniform mixed exponent pairs | 795,256 |
| Frozen ceiling screens / exact larger-base recoveries | 303,146 / 490,389 |
| Terminal exact equality tests in the uniform loops | 92 |
| Additional late \(\gamma<A\) exponent pairs / exact recovery | 1,497 / 1,317 |
| Equalities | 0 |

The replay took 1.590 seconds before adding coverage assertions. The only excluded smallest-prime branch is \(p=7=A\), the dyadic resonance.
