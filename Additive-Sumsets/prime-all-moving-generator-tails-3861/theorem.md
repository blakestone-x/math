# Every growing sublinear generator threshold at prime degrees

December 19, 2026 UTC. Independently cold-audited. At prime degrees \(b\), for **every** real sequence \(N=N_b\) with \(N\to\infty\) and \(N/b\to0\), the four-mark generator count obeys
\[
      N\Pr(G_b>N)\ \longrightarrow\ 12/\pi^2 .
\]
At arbitrary integer degrees, put \(A_b=\prod_{p\mid b}p/(p+1)\). The same conclusion follows when \(N A_b\to\infty\) and \(\log(b/N)/\log\log b\to\infty\), lowering the sufficient bottom of [3860](../all-polynomial-scale-generator-tail-3860/theorem.md) to \(N/\log\log b\to\infty\) uniformly over degrees. More generally the limit in this range has an explicit order-distribution criterion given below. It agrees with [3859's Dickman attenuation along primorials](../universal-mesoscopic-generator-tail-3859/theorem.md), so one cannot omit arithmetic conditions near the degree scale. No assertion is made about a uniform asymptotic for all composite degree sequences at the slowly growing bottom \(N A_b=O(1)\).

## Removing the last logarithm from the lower restriction

Use the split \(G_b=B_b+R_b\) and the component-tree description of [3860](../all-polynomial-scale-generator-tail-3860/theorem.md). Set \(L_b=1+N A_b\) and \(s_0=\max(1,b/(N L_b))\). In this section assume \(N A_b\to\infty\) and \(N/b\to0\). Discard weight pairs whose smallest positive gap among \(p,q-p,b-q\) is less than \(s_0\). Each gap value accounts for at most \(3b\) sorted pairs, so after scaling by \(N\) the discarded probability is \(O(N/b+1/L_b)=o(1)\). Every remaining curve has \(s\ge s_0\) in each of the five companion-vector charts of [3850](../exact-finite-degree-mean-3850/theorem.md).

For each fixed \(\delta>0\), choose \(M=\lfloor\delta N/48\rfloor\). For \(m>M\) the chart upper bound is \(S\le Cb/m\) and hence \(S/s_0\le C_\delta L_b\). In the joint gcd sum of 3860, for each divisor \(d\) use the restricted harmonic estimate
\[
  \sum_{\substack{s_0\le s\le S\\d\mid s}}\frac1s
    \ \le\ \frac{1+\log_+(S/s_0)}{d}.
\]
If \(d\le s_0\), use the harmonic sum between \(\lceil s_0/d\rceil\) and \(\lfloor S/d\rfloor\); if \(d>s_0\), its upper index is at most \(S/s_0\) and the same inequality holds. Empty sums cause no issue. Thus the nonzero-\(B\) joint gcd bound is now at most \(U[1+\log_+(S/s_0)]/A_b\), using exactly the Euler product of 3860. The other terms of the witness bound are unchanged. On the retained curves the expected number of edges with \(m>M\) is bounded by
\[
   O_\delta\!\left(\frac{1+\log L_b}{A_b N}
                  +\frac{\tau(b)(1+\log b)}{\sqrt b}\right)=o(1).
\]
This is an unconditional expectation with the good-curve indicator inserted. Up to \(M\) there are at most \(12M+O(1)<\delta N/2\) complementary edges. Markov and the scaled discarded probability therefore give \(N\Pr(R_b>\delta N)=o(1)\). The entire strict-split tail comparison of 3860 now applies without the previous \(\log b\) loss.

## Factorization criterion and consequences

Let \(t=N/b\), \(Q_g(u)=uF_g(u)\) as in 3859, and let \(g\) be drawn from the explicit divisor probability \(W_b(g)\) in [3843](../finite-degree-logarithmic-generator-lower-bound-3843/theorem.md). If
\[
       \frac{\log g}{\log(b/N)}\ \Longrightarrow\ Y
         \quad\text{and}\quad \Pr(Y=1/2)=0,
\]
then, under the bottom condition \(N A_b\to\infty\) and \(N/b\to0\),
\[
       N\Pr(G_b>N)\ \longrightarrow\
              \frac{12}{\pi^2}\Pr(Y<1/2).
\]
In fact the real-level identity is \(tS_b(t)=2\,\mathbb E_{W_b}Q_g(g^2t)\). If the log ratio is at most \(1/2-\eta\), \(g^2t\le t^{2\eta}\to0\), so uniform convergence in 3859 gives \(Q_g\to1/\zeta(2)\). Above \(1/2+\eta\), \(g^2t\ge t^{-2\eta}>1\) so \(Q_g=0\). The intermediate region is negligible as \(\eta\downarrow0\) by the boundedness in 3859 and the no-atom assumption. This real-level argument also applies after perturbing \(N\) by \(O(1)\) or by a fixed factor \(1-\delta>0\), since the relative ratio in the logarithmic denominator tends to one. The \(B_b\) sandwich in 3860 and the remainder comparison just proved therefore give the formula (let \(\delta\downarrow0\)).

For a prime \(b\), \(A_b=b/(b+1)\) and \(W_b(1)=b/(b+1)\), so \(Y=0\) and the bottom condition holds for every \(N\to\infty\). For arbitrary degrees, the elementary weighted bound \(\mathbb E_{W_b}\log g=O(\log\log b)\) from 3859 gives \(Y=0\) when \(\log(b/N)/\log\log b\to\infty\). Mertens gives \(1/A_b=O(\log\log b)\), as in 3860. Along primorials \(N=b/(\log b)^K\) the limiting \(Y\) is the usual Dickman random variable divided by \(K\), giving the factor \(\Pr(\mathcal D<K/2)\) of 3859. This theorem uses the same coefficient as the fixed-count limiting law's sharp tail, but does not infer the moving result from fixed-count weak convergence.
