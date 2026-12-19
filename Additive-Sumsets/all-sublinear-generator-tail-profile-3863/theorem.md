# An arithmetic formula for every growing sublinear generator threshold

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) be the minimal number of equations for a uniformly chosen primitive four-mark projective monomial curve of degree \(b\). For **every** sequence of integers \(b\to\infty\) and real thresholds \(N=N_b\to\infty\) with \(N/b\to0\),
\[
 \boxed{\displaystyle
    N\,\Pr(G_b>N)
       =\frac{12}{\pi^2}
          \sum_{\substack{g\mid b\\ g<\sqrt{b/N}}}
              \frac{\varphi(g)\varphi(b/g)}
                   {g b\prod_{p\mid b}(1-p^{-2})}
            +o(1).}
\]
All prime products here are over distinct prime divisors. The finite sum is the fraction of the explicit divisor probability \(W_b\) lying below the displayed cutoff. One can use \(\le\) instead of \(<\). This is an additive \(o(1)\) statement, not a relative equivalent on sequences where the divisor mass tends to zero. There is no hypothesis on convergence of the degree factorizations. It recovers the universal coefficient throughout the window of [3862](../composite-all-low-moving-generator-tails-3862/theorem.md), and the earlier [Dickman profile on primorials](../universal-mesoscopic-generator-tail-3859/theorem.md). It does not resolve flat values at degree-proportional thresholds, governed by [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md).

## Uniform anti-concentration of the divisor log away from zero

Let \(L=L_b\to\infty\) be any positive scale. Give \(g\mid b\) the probability \(W_b(g)\) from [3843](../finite-degree-logarithmic-generator-lower-bound-3843/theorem.md) and put \(X=\log g/L\). For each fixed \(\lambda>0\),
\[
 \lim_{\delta\downarrow0}\limsup_{b\to\infty}
        \Pr_{W_b}(|X-\lambda|\le\delta)=0. \tag{1}
\]
No tightness or weak convergence assumption is imposed. By the multiplicative formula for \(W_b\), exponents of \(p\mid g\) at distinct primes are independent; the local exponent \(J_p\) has \(\Pr(J_p\ge1)\ll1/p,\ \Pr(J_p\ge2)\ll p^{-2}\) and \(\mathbb EJ_p\ll1/p\), uniformly in the exponent of \(p\) in \(b\).

Fix \(0<\epsilon<\lambda/4\). For primes \(p\le e^{\epsilon L}\), the expected contribution to \(X\) is \(O(\epsilon)\) by \(\sum_{p\le x}(\log p)/p\le2\log\lfloor x\rfloor\), the factorial argument in 3859. Hence the event \(|X-\lambda|\le\delta<\lambda/2\) with no larger prime present has probability \(O_\lambda(\epsilon)\). At the larger primes replace \(J_p\) by the indicator \(I_p=\mathbf1_{\{J_p\ge1\}}\), without changing the variable except on an event of probability \(O(\sum_{p>e^{\epsilon L}}p^{-2})=o(1)\). Write \(Z\) for the resulting variable, \(q_p=\Pr(I_p=1)\), \(x_p=\log p/L\), and \(Z_{-p}=Z-x_p I_p\). The latter variable is independent of \(I_p\). With \(I=[\lambda-\delta,\lambda+\delta]\), a union bound controls the event that some larger prime is present and \(Z\in I\) by
\[
 \sum_{p>e^{\epsilon L}}q_p\Pr(Z_{-p}\in I-x_p)
       \le \sum_{p>e^{\epsilon L}}q_p\Pr(Z\in I-x_p)+\sum_{p>e^{\epsilon L}}q_p^2 .
\]
The difference is at most \(q_p\) termwise by coupling; the last sum is \(o(1)\). All sums here run over \(p\mid b\), so for the main sum we can enlarge to all primes with weights \(C/p\). Conditional on \(Z\), the relevant \(x_p\)'s lie in one interval of length at most \(2\delta\), above \(\epsilon\). Chebyshev's prime counting bound \(\pi(x)\ll x/\log x\) and partial summation give, uniformly for \(\epsilon\le a\le c\), \(c-a\le 2\delta\),
\[
  \sum_{e^{aL}<p\le e^{cL}}\frac1p
      \ll \frac1{\epsilon L}+\log(1+2\delta/\epsilon).
\]
Including endpoints only adds \(O(e^{-\epsilon L})\). The bound follows by integrating \(1/(x\log x)\) between the two endpoints and bounding the endpoint prime counting term. Hence the limsup in (1) is at most \(C_\lambda\epsilon+C\log(1+2\delta/\epsilon)\). Choosing \(\epsilon=\sqrt\delta\) for small \(\delta\) proves (1).

## The exact moving arithmetic comparison

Now take \(t=N/b,\ L=\log(1/t)\). In the notation of 3859, \(t S_b(t)=2\,\mathbb E_{W_b} Q_g(g^2t)\), with \(Q_g(u)=u F_g(u)\) uniformly bounded, uniformly tending to \(1/\zeta(2)\) as \(u\downarrow0\), and zero for \(u>1\). If \(X<1/2-\delta\) then \(g^2t<t^{2\delta}\to0\); if \(X>1/2+\delta\) then \(g^2t>1\). The intervening band has asymptotically negligible mass as \(\delta\downarrow0\) by (1). Therefore
\[
        t S_b(t)
         =\frac{2}{\zeta(2)}\Pr_{W_b}(g<t^{-1/2})+o(1).
\]
By (1), replacing \(N\) by \(N+O(1)\), or by \((1-\eta)N\) with fixed \(0<\eta<1\), changes the divisor probability by \(o(1)\): in units of \(L\) the boundary moves by \(o(1)\) about \(1/2\).

The capped strict-split sandwich of [3860](../all-polynomial-scale-generator-tail-3860/theorem.md) holds for the whole present range and compares \(N\Pr(B_b>N)\) to \(tS_b(t\pm 2/b)\) up to \(o(1)\) before any limiting arithmetic condition is imposed. Thus the boxed formula first follows for \(B_b\). By 3862, \(N\Pr(G_b-B_b>\eta N)=o(1)\) for any fixed \(\eta>0\). Sandwich \(G_b\) between the \(B_b\) events at \(N\) and \((1-\eta)N\), with the latter remainder probability. The arithmetic probability in the upper comparison is the same up to \(o(1)\), while the normalization changes by at most \(1/(1-\eta)\). Let \(\eta\downarrow0\) to prove the boxed result. In particular no extra assumption excluding boundary atoms is needed.

This combines the explicit divisor weight, primitive companion lemma and uniform real-level geometry in the preceding proofs. It is a theorem about the sublinear moving tail, different from the fixed-count probabilities and from the finite-degree mean in [Roberts's original problem](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf). No priority or external peer-review claim is asserted.
