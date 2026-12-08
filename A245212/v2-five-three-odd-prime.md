# No solutions at dyadic exponent five with exactly three odd primes

**Theorem.** No \(32p^bq^cr^d\), with \(p<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212). This exact computer-assisted proof does not assume an upper bound on an odd exponent or on the larger two prime bases.

Use \(A=6,\ t=64,\ \alpha=321/64,\ \beta=63/64\), and the normalized local factors \(h_v,S_v,L_v\) from the [three-prime proof](three-odd-prime.md). The equation is \(A=\alpha h_p h_q h_r+\beta S_p S_q S_r\). The ordered sign test requires \(\alpha L_pL_qL_r>A\). For \(p\ge17\), the upper bound \(\alpha L_{17}L_{19}L_{23}\) is below 6, so the only possible smallest primes are \(3,5,7,11,13\).

For \(p=3,5\), \(\alpha L_p>A\). The first local factor alone rules out \(b\ge2\) for \(p=3\) and \(b\ge5\) for \(p=5\), by monotonicity of \(h_p\) and exact comparison. The uniform penultimate-prime bound with \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\) requires \((\lambda+\nu/D_0)L_q^2>A\). The exact admissible ranges are:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime candidates |
|---:|---:|---:|---:|---:|
| 3 | 1 | 5 | 697 | 123 |
| 5 | 1 | 4 | 35 | 8 |
| 5 | 2 | 4 | 81 | 19 |
| 5 | 3 | 4 | 265 | 53 |
| 5 | 4 | 6 | 4,221 | 575 |

For \(p=7,11,13\), \(\alpha L_p<A\), so \(\alpha L_p L_q^2>A\) gives a finite \(q\) list. If \(\alpha L_p L_q<A\), the sign bound gives a finite \(r\) list, leaving fully fixed supports. If \(\alpha L_p L_q>A\), double \(E\) until \(\alpha h_p(E)h_q(E)>A\), and fix either lower prime with exponent \(e<E\). Equality at the two-prime limit is impossible by the full dyadic parity argument. Fixed supports are checked by the weighted and uniform exponent cutoffs of the [dyadic-exponent-four proof](v2-four-other.md), including its three-tail analytic exclusion.

## Uniform mixed branches

After the previous step, one smaller prime \(u\) has fixed exponent \(e\), and the other smaller prime \(v\) is known but has free exponent \(f\). Write \(m_0=32u^e\) with local values \(H_0,S_0,U_0\), \(M=H_0+S_0\), \(\gamma=\alpha h_u(e)L_v\), \(B_0=\beta S_u(e)\). The mixed nonresonance test gives \(\gamma\ne A\), as \(A\le2\min(u,v)\) holds for all allowed primes. The following procedures are the exact low-\(q\) recovery methods in the [smallest-prime-5 dyadic-exponent-four proof](v2-four-p5.md); they do not need to enumerate a large range of last prime bases.

* **If \(\gamma<A\):** put \(\delta=A-\gamma\), and \(R=1+\lfloor\gamma/\delta\rfloor\) if \(B_0v\le2\gamma\), otherwise \(R=1+\lfloor2\gamma/\delta\rfloor\). For \(r\le R\), the [uniform last-two-prime bound](uniform-last-two.md) gives a common bound on \(\min(f,d)\) across the entire interval, and mutual divisibilities bound the other exponent. Recover the single last-base candidate for each exponent pair by the exact ceiling, preceded by the frozen screen when valid. The \(r>R\) part is impossible in the first case, and otherwise has the [compressed late-ray recovery](v2-two-three-primes.md). The largest \(R\) used here is 512,089, not an input cap.
* **If \(\gamma>A\):** get \(f+1<\gamma L_v/[v(\gamma-A)]\) as a finite bound, and \(d\le f+1+\lceil\log_v(2M(f+1))\rceil\) by divisibility. Apply the paired cutoff from the dyadic-exponent-four proof: for sufficiently large \(f,d\), the positive frozen last-prime gap gives a uniform bound on \(r\), and then the two remaining prime-power tails force absolute value less than 1 for the nonzero cleared coefficient \(I\). This bounds one of the two exponents more tightly and gives the exact finite loops, without forming \(v^f\) for every candidate.

In both branches the handful of possible exceptional \(r\mid2U_0\) are checked separately as fixed supports. Since \(m_0=32u^e\) and \(r>u\), such primes divide \(A(e+1)\); they lie on a finite list before either remaining exponent is known. The exact replay checks 54 support occurrences of this type. All other uses of nonvanishing are within its hypothesis.

For last-base recovery, the prefix-tail error and exact ceiling alternatives, both modular screens, and the composite-candidate convention are precisely those proved in the dyadic-exponent-two certificate. Positive denominators and all necessary conditions are rechecked in exact arithmetic before evaluating any final equality. Finite Number-based modular recurrences are confined to safe integer envelopes; the larger integers and rational comparisons use BigInt.

## Exact replay

The [checker](verify_v2_five_three_odd_primes.js) asserts these observed full-domain counters.

| Stage | Count |
|---|---:|
| \((p,b,q)\) rows from the first table | 778 |
| Fully fixed prime supports | 665 |
| Fully fixed supports eliminated by the analytic three-tail test | 10 |
| Exceptional fixed-support checks from \(r\mid2U_0\) | 54 |
| Fixed-support recursion nodes | 56,312 |
| Fixed-support modular pair-ray screens | 15,139,281 |
| Fixed-support exact final-ray recoveries / equality tests | 7,292 / 777 |
| Uniform mixed exponent pairs | 3,005,277 |
| Frozen ceiling screens / exact larger-base recoveries in the uniform loops | 582,743 / 2,417,254 |
| Terminal exact equality tests in the uniform loops | 2,182 |
| Additional late \(\gamma<A\) exponent pairs / exact recoveries | 23,063 / 7,916 |
| Equalities in all branches | 0 |

The full replay took 27.430 seconds before adding coverage assertions. This settles \(v_2(n)=5\) for the exactly-three-odd-prime class only.
