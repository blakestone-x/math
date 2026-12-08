# Dyadic exponent four: the remaining smallest prime bases

**Theorem.** No integer with exactly three distinct odd prime divisors and with \(v_2(n)=4\) belongs to [OEIS A245212](https://oeis.org/A245212). This certificate treats smallest odd prime \(p\ne5\); the [smallest-prime-5 certificate](v2-four-p5.md) completes the proof.

With the usual normalized factors \(h_w,S_w,L_w\), here \(A=5,\alpha=129/32,\beta=31/32\). The vertex sign argument requires \(\alpha L_pL_qL_r>5\). If \(p\ge13\), the product is at most \(\alpha L_{13}L_{17}L_{19}=541671/110592<5\); therefore the other smallest primes are exactly the candidates \(3,7,11\).

For \(p=3\) the inequality \(\alpha h_3(2)>5\) forces \(b=1\), and the uniform penultimate-prime calculation of the [three-prime proof](three-odd-prime.md) gives \(D_0=4,q\le73\), leaving 19 prime candidates. For \(p=7,11\), \(\alpha L_p<5\), so \(q\) is bounded by \(\alpha L_pL_q^2>5\). If \(\alpha L_pL_q<5\), the sign condition bounds \(r\) and leaves a fully fixed support. If \(\alpha L_p L_q>5\), one of \(b,c\) is bounded by the first doubling threshold \(E\) with \(\alpha h_p(E)h_q(E)>5\), and is fixed in either orientation. The limit equality is impossible by parity of the fully dyadic coefficient.

The remaining pair recovery is the exact procedure in the [dyadic-exponent-two](v2-two-three-primes.md) and [dyadic-exponent-three complementary](v2-three-except-5-23.md) proofs. In particular if the mixed \(\gamma>5\), the other lower exponent satisfies \(f+1<\gamma L_v/[v(\gamma-5)]\); if \(\gamma<5\), split at \(R=1+\lfloor 2\gamma/(5-\gamma)\rfloor\) and use the fixed-support cutoff up to \(R\) and the compressed late branch beyond it. All modular screens are necessary for an actual prime; any composite recovered integer need not be excluded if it does not pass the exact identity.

## Using the three-tail inequality as an exponent cutoff

For a fully fixed support, use the lower floors from the [dyadic-exponent-one proof](v2-one-three-primes.md). The [three-tail oddness calculation](v2-three-except-5-23.md), with \(t=32,A=5\), provides an **upper** bound on the smallest exponent, not merely a test on an already provided lower floor. In that notation let \(C_\infty=(H(16)/U(16))\prod L_w\), \(\Delta=C_\infty-2\), \(K_w=C_\infty/(w-1)\), and let \(L\) be a common denominator of \(\Delta\) and all \(K_w\). Put \(K=64AL\), \(K_2=\ell(8At r)+2+K+(1+K)\ell(r)\). Find an integer \(j\ge2\) such that
\[
 \begin{gathered}
 K_w/\Delta\notin\mathbb Z\quad\text{or}\quad K_w/\Delta\le j\quad\text{for all }w,\\
 p^{j+1}\ge2L\max_w K_w,\qquad
 p^j>16tA r^6KK_2(j+1)^3.
 \end{gathered}
\]
Then no solution has every exponent at least \(j\). Indeed all the hypotheses in the previous three-tail estimate hold for every \(B=\min(b,c,d)+1\ge j+1\), and its absolute upper bound is less than 1 by exponential monotonicity, contradicting the full frozen coefficient's oddness. A proof by that estimate is exact even when the rational top limit is very close to 2.

The checker chooses either the resulting three identical caps \(j\) or the three weighted box caps from the dyadic-exponent-one proof, whichever gives fewer candidates after the lower floors. It enumerates **all orientations of one chosen family** so the existential witness on which exponent is small cannot be lost. Five supports are excluded solely by these lower/upper comparisons. For the fixed two-exponent cutoff the code also uses this simple overestimate in fully fixed supports: if \(K'\) is the two-exponent constant of (1) in the [uniform cutoff](uniform-last-two.md), take \(Z=Mr^2(K'+2r+2)\), \(L_Z=\ell(Z)\), \(g=\ell(q)-1\), and \(k=\lceil(2L_Z+4)/g\rceil\). Then \(k+1\le2L_Z+5\), \(q^k\ge2^{2L_Z+4}>Z(k+1)\), and \(Z(k+1)\ge Mr^2[(K'+1)(k+1)+2r+1]\). Thus it is safe to use this \(k\) whenever the coefficient is known nonzero, still enlarging it by the earlier positivity condition if required in the exceptional case.

## Exact replay

The [complementary checker](verify_v2_four_other.js) asserts these observed counts. The run is exact arithmetic, with explicit safe-integer guards on its sieve and residue loops; all quantity sizes beyond those envelopes use BigInt.

| Stage | Count |
|---|---:|
| Fully fixed supports, of which five excluded analytically | 298 |
| Partially fixed supports | 1,189 |
| Recursive nodes | 23,255 |
| Modular pair-ray screens | 4,766,941 |
| Exact final-ray exponent recovery / equality tests | 3,302 / 278 |
| Fixed lower-prime-power pairs | 2,198 |
| Bounded last-prime candidates screened | 12,448,424 |
| Larger last-prime candidates recovered by ceiling | 3,432 |
| Terminal equality tests | 2,636 |
| Equalities | 0 |

The exact complementary replay took 11.825 seconds before counter assertions. With the smallest-prime-5 high/low certificates, every allowed smallest prime and all odd exponents are covered.
